import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../bloc/ai/ai_chat_cubit.dart';
import '../l10n/content_tr.dart';
import '../models/combo.dart';
import '../repositories/places_repository.dart';
import '../utils/constants.dart';
import '../utils/l10n.dart';
import '../utils/service_locator.dart';

/// Экран «AI-гид»: чат с Gemini, который советует места из каталога.
/// Под ответом — кнопки с местами, о которых говорил гид: нажал и открыл место.
class AiGuideScreen extends StatelessWidget {
  const AiGuideScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(create: (_) => sl<AiChatCubit>(), child: const _AiGuideView());
  }
}

class _AiGuideView extends StatefulWidget {
  const _AiGuideView();

  @override
  State<_AiGuideView> createState() => _AiGuideViewState();
}

class _AiGuideViewState extends State<_AiGuideView> {
  final _input = TextEditingController();
  final _scroll = ScrollController();

  void _send([String? text]) {
    final q = text ?? _input.text;
    if (q.trim().isEmpty) return;
    _input.clear();
    FocusScope.of(context).unfocus();
    context.read<AiChatCubit>().send(q, context.lang, context.l10n.aiError);
  }

  void _scrollDown() => WidgetsBinding.instance.addPostFrameCallback((_) {
        if (_scroll.hasClients) {
          _scroll.animateTo(_scroll.position.maxScrollExtent,
              duration: const Duration(milliseconds: 250), curve: Curves.easeOut);
        }
      });

  @override
  void dispose() {
    _input.dispose();
    _scroll.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    return Scaffold(
      appBar: AppBar(
        title: Text(l.aiTitle),
        actions: [
          IconButton(
            tooltip: l.aiClear,
            icon: const Icon(Icons.delete_sweep_outlined),
            onPressed: () => context.read<AiChatCubit>().clear(),
          ),
        ],
      ),
      body: Column(
        children: [
          Expanded(
            child: BlocConsumer<AiChatCubit, AiChatState>(
              listener: (_, __) => _scrollDown(),
              builder: (context, state) {
                if (state.messages.isEmpty) return _Welcome(onAsk: _send);
                return ListView.builder(
                  controller: _scroll,
                  padding: const EdgeInsets.all(16),
                  itemCount: state.messages.length,
                  itemBuilder: (context, i) {
                    final m = state.messages[i];
                    final typing = !m.fromUser && m.text.isEmpty && state.sending;
                    return _Bubble(message: m, typing: typing);
                  },
                );
              },
            ),
          ),
          SafeArea(
            top: false,
            child: Padding(
              padding: const EdgeInsets.fromLTRB(12, 6, 12, 10),
              child: Row(
                children: [
                  Expanded(
                    child: TextField(
                      controller: _input,
                      minLines: 1,
                      maxLines: 4,
                      textInputAction: TextInputAction.send,
                      onSubmitted: (_) => _send(),
                      decoration: InputDecoration(
                        hintText: l.aiHint,
                        filled: true,
                        border: OutlineInputBorder(borderRadius: BorderRadius.circular(24), borderSide: BorderSide.none),
                        contentPadding: const EdgeInsets.symmetric(horizontal: 18, vertical: 12),
                      ),
                    ),
                  ),
                  const SizedBox(width: 8),
                  BlocBuilder<AiChatCubit, AiChatState>(
                    buildWhen: (a, b) => a.sending != b.sending,
                    builder: (context, state) => IconButton.filled(
                      onPressed: state.sending ? null : _send,
                      icon: state.sending
                          ? const SizedBox(width: 20, height: 20, child: CircularProgressIndicator(strokeWidth: 2))
                          : const Icon(Icons.send_rounded),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

/// Пустой чат: приветствие и готовые вопросы.
class _Welcome extends StatelessWidget {
  final void Function(String) onAsk;

  const _Welcome({required this.onAsk});

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final ideas = [l.aiIdea1, l.aiIdea2, l.aiIdea3, l.aiIdea4];
    final theme = Theme.of(context);
    return ListView(
      padding: const EdgeInsets.all(24),
      children: [
        const SizedBox(height: 24),
        TweenAnimationBuilder<double>(
          tween: Tween(begin: 0.6, end: 1),
          duration: const Duration(milliseconds: 600),
          curve: Curves.elasticOut,
          builder: (_, v, child) => Transform.scale(scale: v, child: child),
          child: const Center(child: Text('🧭', style: TextStyle(fontSize: 72))),
        ),
        const SizedBox(height: 16),
        Text(l.aiWelcome, textAlign: TextAlign.center, style: theme.textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w800)),
        const SizedBox(height: 8),
        Text(l.aiWelcomeText, textAlign: TextAlign.center, style: TextStyle(color: theme.colorScheme.outline)),
        const SizedBox(height: 24),
        for (final idea in ideas)
          Padding(
            padding: const EdgeInsets.only(bottom: 10),
            child: OutlinedButton(
              onPressed: () => onAsk(idea),
              style: OutlinedButton.styleFrom(
                alignment: Alignment.centerLeft,
                padding: const EdgeInsets.all(14),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
              ),
              child: Text('💬 $idea'),
            ),
          ),
        const SizedBox(height: 8),
        Text(l.aiDisclaimer, textAlign: TextAlign.center, style: theme.textTheme.bodySmall?.copyWith(color: theme.colorScheme.outline)),
      ],
    );
  }
}

/// Пузырь сообщения. Метки [[id]] из ответа гида превращаются в кнопки мест.
class _Bubble extends StatelessWidget {
  final ChatMessage message;
  final bool typing;

  const _Bubble({required this.message, required this.typing});

  static final _tag = RegExp(r'\[\[([a-z0-9_:]+)\]\]');

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final me = message.fromUser;
    final ids = <String>{for (final m in _tag.allMatches(message.text)) m.group(1)!};
    // Убираем метки и недописанную метку в конце (пока ответ ещё печатается)
    final text = message.text.replaceAll(_tag, '').replaceAll(RegExp(r'\[\[[^\]]*$'), '').replaceAll('  ', ' ').trim();
    return Align(
      alignment: me ? Alignment.centerRight : Alignment.centerLeft,
      child: Container(
        margin: const EdgeInsets.only(bottom: 10),
        padding: const EdgeInsets.all(14),
        constraints: BoxConstraints(maxWidth: MediaQuery.sizeOf(context).width * 0.82),
        decoration: BoxDecoration(
          color: me ? scheme.primary : scheme.surfaceContainerHighest,
          borderRadius: BorderRadius.only(
            topLeft: const Radius.circular(18),
            topRight: const Radius.circular(18),
            bottomLeft: Radius.circular(me ? 18 : 4),
            bottomRight: Radius.circular(me ? 4 : 18),
          ),
        ),
        child: typing
            ? const _TypingDots()
            : Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  if (!me) const Text('🧭 Sapar AI', style: TextStyle(fontWeight: FontWeight.w800, fontSize: 12)),
                  if (!me) const SizedBox(height: 4),
                  SelectableText(text, style: TextStyle(color: me ? scheme.onPrimary : null, height: 1.4)),
                  if (ids.isNotEmpty) ...[
                    const SizedBox(height: 10),
                    Wrap(spacing: 6, runSpacing: 6, children: _chips(context, ids)),
                  ],
                ],
              ),
      ),
    );
  }
}

/// Кнопки мест и комбо-туров, которые упомянул гид.
List<Widget> _chips(BuildContext context, Set<String> ids) {
  final places = sl<PlacesRepository>();
  final chips = <Widget>[];
  for (final id in ids) {
    if (id.startsWith('combo:')) {
      final c = Combo.byId(id.substring(6));
      if (c == null) continue;
      chips.add(ActionChip(
        avatar: Text(c.emoji),
        label: Text(tr(context, c.title)),
        onPressed: () => context.push('${AppRoutes.places}/combo/${c.id}'),
      ));
    } else {
      final p = places.byId(id);
      if (p == null) continue;
      chips.add(ActionChip(
        avatar: Text(p.category.emoji),
        label: Text(p.title),
        onPressed: () => context.push('${AppRoutes.places}/place/${p.id}', extra: p),
      ));
    }
  }
  return chips;
}

/// Три прыгающие точки, пока гид «думает».
class _TypingDots extends StatefulWidget {
  const _TypingDots();

  @override
  State<_TypingDots> createState() => _TypingDotsState();
}

class _TypingDotsState extends State<_TypingDots> with SingleTickerProviderStateMixin {
  late final _c = AnimationController(vsync: this, duration: const Duration(milliseconds: 900))..repeat();

  @override
  void dispose() {
    _c.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => AnimatedBuilder(
        animation: _c,
        builder: (context, _) => Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            for (var i = 0; i < 3; i++)
              Transform.translate(
                offset: Offset(0, -4 * (1 - ((_c.value * 3 - i) % 3 - 0.5).abs() * 2).clamp(0.0, 1.0)),
                child: Container(
                  width: 8,
                  height: 8,
                  margin: const EdgeInsets.symmetric(horizontal: 3),
                  decoration: BoxDecoration(color: Theme.of(context).colorScheme.outline, shape: BoxShape.circle),
                ),
              ),
          ],
        ),
      );
}
