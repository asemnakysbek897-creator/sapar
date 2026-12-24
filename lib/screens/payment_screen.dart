import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../bloc/payment/payment_cubit.dart';
import '../bloc/payment/payment_state.dart';
import '../models/booking.dart';
import '../utils/app_theme.dart';
import '../utils/card_validators.dart';
import '../utils/constants.dart';
import '../utils/formatters.dart';
import '../utils/service_locator.dart';
import '../widgets/empty_state.dart';
import '../utils/l10n.dart';

/// Демо-оплата: карта рисуется сразу, пока вводишь данные.
/// После оплаты — экран «Оплата подтверждена» с кодом брони.
class PaymentScreen extends StatelessWidget {
  final Booking? draft;

  const PaymentScreen({super.key, required this.draft});

  @override
  Widget build(BuildContext context) {
    final draft = this.draft;
    if (draft == null) {
      return Scaffold(
        appBar: AppBar(),
        body: EmptyState(icon: Icons.error_outline, title: context.l10n.bookingLost, message: context.l10n.bookingLostText),
      );
    }
    return BlocProvider(
      create: (_) => sl<PaymentCubit>(),
      child: BlocConsumer<PaymentCubit, PaymentState>(
        listenWhen: (prev, next) => next.status == PaymentStatus.failure,
        listener: (context, state) => ScaffoldMessenger.of(context)
            .showSnackBar(SnackBar(content: Text(state.error ?? context.l10n.paymentFailed))),
        builder: (context, state) => AnimatedSwitcher(
          duration: const Duration(milliseconds: 500),
          child: state.status == PaymentStatus.success
              ? _PaymentSuccess(key: const ValueKey('ok'), booking: state.booking!)
              : _PaymentForm(key: const ValueKey('form'), draft: draft, processing: state.status == PaymentStatus.processing),
        ),
      ),
    );
  }
}

class _PaymentForm extends StatefulWidget {
  final Booking draft;
  final bool processing;

  const _PaymentForm({super.key, required this.draft, required this.processing});

  @override
  State<_PaymentForm> createState() => _PaymentFormState();
}

class _PaymentFormState extends State<_PaymentForm> {
  final _formKey = GlobalKey<FormState>();
  final _number = TextEditingController();
  final _holder = TextEditingController();
  final _expiry = TextEditingController();
  final _cvv = TextEditingController();

  @override
  void initState() {
    super.initState();
    // Карта-превью перерисовывается при каждом изменении текста
    for (final c in [_number, _holder, _expiry]) {
      c.addListener(() => setState(() {}));
    }
  }

  @override
  void dispose() {
    for (final c in [_number, _holder, _expiry, _cvv]) {
      c.dispose();
    }
    super.dispose();
  }

  void _pay() {
    FocusScope.of(context).unfocus();
    if (_formKey.currentState!.validate()) {
      context.read<PaymentCubit>().pay(widget.draft, _number.text);
    }
  }

  @override
  Widget build(BuildContext context) {
    final b = widget.draft;
    final scheme = Theme.of(context).colorScheme;
    return Scaffold(
      appBar: AppBar(title: Text(context.l10n.payment)),
      body: Form(
        key: _formKey,
        child: ListView(
          padding: const EdgeInsets.fromLTRB(20, 8, 20, 24),
          children: [
            _CardPreview(number: _number.text, holder: _holder.text, expiry: _expiry.text),
            const SizedBox(height: 14),
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(color: scheme.tertiaryContainer, borderRadius: BorderRadius.circular(14)),
              child: Text(
                context.l10n.demoPaymentNote,
                style: TextStyle(color: scheme.onTertiaryContainer),
              ),
            ),
            const SizedBox(height: 18),
            TextFormField(
              controller: _number,
              keyboardType: TextInputType.number,
              inputFormatters: [CardNumberFormatter()],
              decoration: InputDecoration(labelText: context.l10n.cardNumber, prefixIcon: const Icon(Icons.credit_card)),
              validator: CardValidators.number,
            ),
            const SizedBox(height: 12),
            TextFormField(
              controller: _holder,
              textCapitalization: TextCapitalization.characters,
              decoration: InputDecoration(labelText: context.l10n.cardHolder, prefixIcon: const Icon(Icons.person)),
              validator: CardValidators.holder,
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                Expanded(
                  child: TextFormField(
                    controller: _expiry,
                    keyboardType: TextInputType.number,
                    inputFormatters: [ExpiryFormatter()],
                    decoration: InputDecoration(labelText: context.l10n.expiryHint),
                    validator: CardValidators.expiry,
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: TextFormField(
                    controller: _cvv,
                    keyboardType: TextInputType.number,
                    obscureText: true,
                    inputFormatters: [FilteringTextInputFormatter.digitsOnly, LengthLimitingTextInputFormatter(3)],
                    decoration: const InputDecoration(labelText: 'CVV'),
                    validator: CardValidators.cvv,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 20),
            Text('${b.placeName} · ${b.tour.title}', style: const TextStyle(fontWeight: FontWeight.w700)),
            Text(context.l10n.tripDateLine(localDate(context, b.date), b.time, context.l10n.people(b.people))),
          ],
        ),
      ),
      bottomNavigationBar: SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(20, 8, 20, 12),
          child: FilledButton(
            onPressed: widget.processing ? null : _pay,
            style: FilledButton.styleFrom(minimumSize: const Size.fromHeight(56)),
            child: widget.processing
                ? Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const SizedBox(width: 22, height: 22, child: CircularProgressIndicator(strokeWidth: 2.5)),
                      const SizedBox(width: 12),
                      Text(context.l10n.bankChecking),
                    ],
                  )
                : Text(context.l10n.payAmount(money(b.total))),
          ),
        ),
      ),
    );
  }
}

/// Карта, которая заполняется вживую, пока вводишь данные.
class _CardPreview extends StatelessWidget {
  final String number;
  final String holder;
  final String expiry;

  const _CardPreview({required this.number, required this.holder, required this.expiry});

  @override
  Widget build(BuildContext context) {
    return AspectRatio(
      aspectRatio: 1.7,
      child: Container(
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(22),
          gradient: const LinearGradient(colors: [AppColors.skyDark, AppColors.sky]),
          boxShadow: const [BoxShadow(blurRadius: 18, color: Colors.black26, offset: Offset(0, 8))],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Row(
              children: [
                Text('САПАР PAY', style: TextStyle(color: Colors.white, fontWeight: FontWeight.w900, letterSpacing: 2)),
                Spacer(),
                Icon(Icons.contactless, color: Colors.white),
              ],
            ),
            const Spacer(),
            Text(number.isEmpty ? '•••• •••• •••• ••••' : number,
                style: const TextStyle(color: Colors.white, fontSize: 22, letterSpacing: 2, fontWeight: FontWeight.w700)),
            const SizedBox(height: 12),
            Row(
              children: [
                Expanded(
                  child: Text(holder.isEmpty ? context.l10n.cardHolderPlaceholder : holder.toUpperCase(),
                      style: const TextStyle(color: Colors.white70), overflow: TextOverflow.ellipsis),
                ),
                Text(expiry.isEmpty ? context.l10n.expiryHint : expiry, style: const TextStyle(color: Colors.white70)),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

/// «Оплата подтверждена»: галочка пружинисто появляется, ниже код брони.
class _PaymentSuccess extends StatelessWidget {
  final Booking booking;

  const _PaymentSuccess({super.key, required this.booking});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            children: [
              const Spacer(),
              TweenAnimationBuilder<double>(
                tween: Tween(begin: 0, end: 1),
                duration: const Duration(milliseconds: 900),
                curve: Curves.elasticOut,
                builder: (context, v, child) => Transform.scale(scale: v, child: child),
                child: Container(
                  width: 120,
                  height: 120,
                  decoration: const BoxDecoration(color: Color(0xFF2EAD5B), shape: BoxShape.circle),
                  child: const Icon(Icons.check_rounded, color: Colors.white, size: 80),
                ),
              ),
              const SizedBox(height: 24),
              Text(context.l10n.paymentConfirmed,
                  style: theme.textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.w900)),
              const SizedBox(height: 8),
              Text(context.l10n.savedToTrips, style: theme.textTheme.bodyLarge),
              const SizedBox(height: 24),
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(18),
                  child: Column(
                    children: [
                      Text(context.l10n.bookingCode, style: TextStyle(color: theme.colorScheme.outline)),
                      Text(booking.code,
                          style: theme.textTheme.headlineSmall
                              ?.copyWith(fontWeight: FontWeight.w900, letterSpacing: 2)),
                      const Divider(height: 24),
                      Text('${booking.placeName} · ${booking.tour.title}', textAlign: TextAlign.center),
                      Text(context.l10n.tripDateLine(localDate(context, booking.date), booking.time, context.l10n.people(booking.people))),
                      Text(context.l10n.paidWithCard(money(booking.total), booking.cardLast4 ?? '••••')),
                      const SizedBox(height: 8),
                      Text(context.l10n.meetingPoint('${cityName(context, booking.branch)}, ${booking.branch.meetingPoint}'), textAlign: TextAlign.center),
                      Text('${booking.language.flag} ${context.l10n.guideName(booking.guideName)}'),
                    ],
                  ),
                ),
              ),
              const Spacer(),
              FilledButton.icon(
                onPressed: () => context.go(AppRoutes.trips),
                icon: const Icon(Icons.luggage),
                label: Text(context.l10n.myTrips),
                style: FilledButton.styleFrom(minimumSize: const Size.fromHeight(54)),
              ),
              const SizedBox(height: 8),
              TextButton(onPressed: () => context.go(AppRoutes.places), child: Text(context.l10n.toPlaces)),
            ],
          ),
        ),
      ),
    );
  }
}
