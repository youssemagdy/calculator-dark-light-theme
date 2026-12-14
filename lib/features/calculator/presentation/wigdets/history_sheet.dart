import 'package:flutter/material.dart';
import '../../../../core/theme/app_palette.dart';
import '../../domine/entities/history_record.dart';

class HistoryBottomSheet extends StatefulWidget {
  final AppPalette palette;
  final List<HistoryRecord> history;
  final VoidCallback onClearAll;
  final ValueChanged<String> onSelectResult;

  const HistoryBottomSheet({
    super.key,
    required this.palette,
    required this.history,
    required this.onClearAll,
    required this.onSelectResult,
  });

  @override
  State<HistoryBottomSheet> createState() => _HistoryBottomSheetState();
}

class _HistoryBottomSheetState extends State<HistoryBottomSheet> {
  Future<void> _confirmClear() async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        backgroundColor: widget.palette.surface,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        title: Text(
          'Clear History?',
          style: TextStyle(
            color: widget.palette.deepText,
            fontWeight: FontWeight.w600,
          ),
        ),
        content: Text(
          'This will permanently remove all saved calculations.',
          style: TextStyle(color: widget.palette.mutedText),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx, false),
            child: Text(
              'Cancel',
              style: TextStyle(color: widget.palette.mutedText),
            ),
          ),
          FilledButton(
            style: FilledButton.styleFrom(
              backgroundColor: widget.palette.errorColor,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
            ),
            onPressed: () => Navigator.pop(ctx, true),
            child: const Text('Clear All'),
          ),
        ],
      ),
    );

    if (confirmed == true) {
      widget.onClearAll();
      setState(() {});
    }
  }

  @override
  Widget build(BuildContext context) {
    final palette = widget.palette;

    return SafeArea(
      child: SizedBox(
        height: MediaQuery.of(context).size.height * 0.68,
        child: Column(
          children: [
            const SizedBox(height: 12),
            Container(
              width: 40,
              height: 4,
              decoration: BoxDecoration(
                color: palette.subtleBorder,
                borderRadius: BorderRadius.circular(2),
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 14, 12, 8),
              child: Row(
                children: [
                  Text(
                    'History',
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.w600,
                      color: palette.deepText,
                    ),
                  ),
                  const Spacer(),
                  if (widget.history.isNotEmpty)
                    TextButton.icon(
                      onPressed: _confirmClear,
                      icon: Icon(
                        Icons.delete_outline_rounded,
                        size: 19,
                        color: palette.errorColor,
                      ),
                      label: Text(
                        'Clear',
                        style: TextStyle(
                          color: palette.errorColor,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  IconButton(
                    onPressed: () => Navigator.pop(context),
                    icon: Icon(
                      Icons.close_rounded,
                      color: palette.mutedText,
                    ),
                    tooltip: 'Close',
                  ),
                ],
              ),
            ),
            Divider(height: 1, color: palette.subtleBorder),
            Expanded(
              child: widget.history.isEmpty
                  ? _EmptyHistoryState(palette: palette)
                  : ListView.separated(
                padding: const EdgeInsets.symmetric(
                  horizontal: 20,
                  vertical: 12,
                ),
                itemCount: widget.history.length,
                separatorBuilder: (_, __) => Divider(
                  height: 20,
                  color: palette.subtleBorder,
                ),
                itemBuilder: (_, index) {
                  final item = widget.history[index];
                  return InkWell(
                    borderRadius: BorderRadius.circular(12),
                    onTap: () {
                      widget.onSelectResult(item.result);
                      Navigator.pop(context);
                    },
                    child: Padding(
                      padding: const EdgeInsets.symmetric(
                        vertical: 6,
                        horizontal: 4,
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.end,
                        children: [
                          Text(
                            item.expression,
                            style: TextStyle(
                              fontSize: 15,
                              color: palette.mutedText,
                              fontFeatures: const [
                                FontFeature.tabularFigures()
                              ],
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            '= ${item.result}',
                            style: TextStyle(
                              fontSize: 22,
                              fontWeight: FontWeight.w600,
                              color: palette.deepText,
                              fontFeatures: const [
                                FontFeature.tabularFigures()
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _EmptyHistoryState extends StatelessWidget {
  final AppPalette palette;

  const _EmptyHistoryState({required this.palette});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(32),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: palette.softSageSurface,
                shape: BoxShape.circle,
              ),
              child: Icon(
                Icons.history_rounded,
                size: 32,
                color: palette.primarySage,
              ),
            ),
            const SizedBox(height: 16),
            Text(
              'No calculations yet',
              style: TextStyle(
                fontSize: 17,
                fontWeight: FontWeight.w600,
                color: palette.deepText,
              ),
            ),
            const SizedBox(height: 6),
            Text(
              'Your completed calculations will appear here automatically.',
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 14,
                color: palette.mutedText,
              ),
            ),
          ],
        ),
      ),
    );
  }
}