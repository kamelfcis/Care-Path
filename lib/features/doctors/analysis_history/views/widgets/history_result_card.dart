import 'package:cached_network_image/cached_network_image.dart';
import 'package:intl/intl.dart';
import 'package:detect_ovarian_cancer/core/utilies/sizes/sized_config.dart';
import 'package:detect_ovarian_cancer/core/utilies/styles/app_text_styles.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:detect_ovarian_cancer/features/doctors/scan/models/scan_result_model.dart';

class HistoryResultCard extends StatelessWidget {
  const HistoryResultCard({
    super.key,
    required this.analysisResultModel,
    this.onDelete,
  });

  final AnalysisResultModel analysisResultModel;
  final VoidCallback? onDelete;

  /// Returns a color and icon based on the predicted label
  _LabelStyle get _labelStyle {
    final label = analysisResultModel.predicatedLable.toLowerCase();
    if (label.contains('malignant') || label.contains('high risk')) {
      return _LabelStyle(
        color: Colors.red.shade300,
        bgColor: Colors.red.withOpacity(0.12),
        icon: CupertinoIcons.exclamationmark_triangle_fill,
      );
    } else if (label.contains('suspicious') || label.contains('uncertain')) {
      return _LabelStyle(
        color: Colors.orange.shade300,
        bgColor: Colors.orange.withOpacity(0.12),
        icon: CupertinoIcons.question_circle_fill,
      );
    } else if (label.contains('benign') || label.contains('normal')) {
      return _LabelStyle(
        color: Colors.green.shade300,
        bgColor: Colors.green.withOpacity(0.12),
        icon: CupertinoIcons.checkmark_seal_fill,
      );
    }
    return _LabelStyle(
      color: Colors.cyan.shade200,
      bgColor: Colors.cyan.withOpacity(0.12),
      icon: CupertinoIcons.doc_text_search,
    );
  }

  @override
  Widget build(BuildContext context) {
    final hasImage = analysisResultModel.scanImage != null &&
        analysisResultModel.scanImage!.isNotEmpty;
    final style = _labelStyle;
    final timeAgo = _getTimeAgo(analysisResultModel.createdAt);

    return Container(
      clipBehavior: Clip.hardEdge,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            Colors.white.withOpacity(0.1),
            Colors.white.withOpacity(0.04),
          ],
        ),
        border: Border.all(
          color: Colors.white.withOpacity(0.12),
          width: 1,
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.15),
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        children: [
          Padding(
            padding: EdgeInsets.all(SizeConfig.width * 0.04),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Scan image thumbnail
                _buildThumbnail(hasImage),
                SizedBox(width: SizeConfig.width * 0.035),
                // Info section
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Label badge + delete button
                      Row(
                        children: [
                          Expanded(
                            child: Container(
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 10, vertical: 5),
                              decoration: BoxDecoration(
                                color: style.bgColor,
                                borderRadius: BorderRadius.circular(10),
                              ),
                              child: Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  Icon(style.icon,
                                      color: style.color, size: 14),
                                  const SizedBox(width: 5),
                                  Flexible(
                                    child: Text(
                                      analysisResultModel.predicatedLable,
                                      style: TextStyle(
                                        color: style.color,
                                        fontSize: 12,
                                        fontWeight: FontWeight.w700,
                                      ),
                                      maxLines: 1,
                                      overflow: TextOverflow.ellipsis,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                          const SizedBox(width: 6),
                          // Delete button
                          if (onDelete != null)
                            GestureDetector(
                              onTap: () => _showDeleteDialog(context),
                              child: Container(
                                padding: const EdgeInsets.all(6),
                                decoration: BoxDecoration(
                                  color: Colors.red.withOpacity(0.08),
                                  borderRadius: BorderRadius.circular(10),
                                  border: Border.all(
                                    color: Colors.red.withOpacity(0.15),
                                  ),
                                ),
                                child: Icon(
                                  CupertinoIcons.trash,
                                  color: Colors.red.shade300,
                                  size: 16,
                                ),
                              ),
                            ),
                        ],
                      ),
                      const SizedBox(height: 10),
                      // Description preview
                      if (analysisResultModel.predicatedDescription != null &&
                          analysisResultModel
                              .predicatedDescription!.isNotEmpty) ...[
                        Text(
                          analysisResultModel.predicatedDescription!,
                          style: TextStyle(
                            color: Colors.white.withOpacity(0.55),
                            fontSize: 12,
                            height: 1.4,
                          ),
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                        ),
                        const SizedBox(height: 10),
                      ],
                      // Patient + Date row
                      Row(
                        children: [
                          _buildInfoChip(
                            icon: CupertinoIcons.person_fill,
                            text:
                                '#${analysisResultModel.patientId!.substring(0, 5)}',
                          ),
                          const SizedBox(width: 8),
                          _buildInfoChip(
                            icon: CupertinoIcons.clock_fill,
                            text: timeAgo,
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          // Bottom date strip
          Container(
            width: double.infinity,
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(0.03),
              border: Border(
                top: BorderSide(color: Colors.white.withOpacity(0.06)),
              ),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Row(
                  children: [
                    Icon(CupertinoIcons.calendar,
                        color: Colors.white.withOpacity(0.4), size: 13),
                    const SizedBox(width: 5),
                    Text(
                      DateFormat('MMM dd, yyyy – hh:mm a')
                          .format(analysisResultModel.createdAt!),
                      style: TextStyle(
                        color: Colors.white.withOpacity(0.4),
                        fontSize: 11,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ],
                ),
                Row(
                  children: [
                    Text(
                      'View Details',
                      style: TextStyle(
                        color: Colors.cyan.shade200.withOpacity(0.7),
                        fontSize: 11,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(width: 3),
                    Icon(
                      CupertinoIcons.chevron_right,
                      color: Colors.cyan.shade200.withOpacity(0.7),
                      size: 12,
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildThumbnail(bool hasImage) {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(14),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.2),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(14),
        child: hasImage
            ? CachedNetworkImage(
                imageUrl: analysisResultModel.scanImage!,
                width: SizeConfig.width * 0.22,
                height: SizeConfig.width * 0.22,
                fit: BoxFit.cover,
                placeholder: (context, url) => _placeholderBox(),
                errorWidget: (context, url, error) => _placeholderBox(),
              )
            : _placeholderBox(),
      ),
    );
  }

  Widget _placeholderBox() {
    return Container(
      width: SizeConfig.width * 0.22,
      height: SizeConfig.width * 0.22,
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            Colors.white.withOpacity(0.08),
            Colors.white.withOpacity(0.03),
          ],
        ),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(CupertinoIcons.photo,
              color: Colors.white.withOpacity(0.25), size: 28),
          const SizedBox(height: 4),
          Text(
            'No image',
            style: TextStyle(
              color: Colors.white.withOpacity(0.2),
              fontSize: 9,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildInfoChip({required IconData icon, required String text}) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.06),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, color: Colors.white.withOpacity(0.45), size: 12),
          const SizedBox(width: 4),
          Text(
            text,
            style: TextStyle(
              color: Colors.white.withOpacity(0.55),
              fontSize: 11,
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }

  String _getTimeAgo(DateTime? date) {
    if (date == null) return 'Unknown';
    final diff = DateTime.now().difference(date);
    if (diff.inMinutes < 60) return '${diff.inMinutes}m ago';
    if (diff.inHours < 24) return '${diff.inHours}h ago';
    if (diff.inDays < 7) return '${diff.inDays}d ago';
    if (diff.inDays < 30) return '${(diff.inDays / 7).floor()}w ago';
    return DateFormat.yMMMd().format(date);
  }

  void _showDeleteDialog(BuildContext context) {
    showGeneralDialog(
      context: context,
      barrierDismissible: true,
      barrierLabel: 'Dismiss',
      barrierColor: Colors.black54,
      transitionDuration: const Duration(milliseconds: 300),
      pageBuilder: (ctx, a1, a2) => const SizedBox.shrink(),
      transitionBuilder: (ctx, a1, a2, child) {
        final curve = CurvedAnimation(parent: a1, curve: Curves.easeOutBack);
        return ScaleTransition(
          scale: curve,
          child: FadeTransition(
            opacity: a1,
            child: AlertDialog(
              backgroundColor: const Color(0xFF0F2557),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(20),
                side: BorderSide(color: Colors.white.withOpacity(0.1)),
              ),
              title: Row(
                children: [
                  Container(
                    padding: const EdgeInsets.all(8),
                    decoration: BoxDecoration(
                      color: Colors.red.withOpacity(0.12),
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Icon(CupertinoIcons.trash,
                        color: Colors.red.shade300, size: 20),
                  ),
                  const SizedBox(width: 12),
                  const Expanded(
                    child: Text(
                      'Delete Scan',
                      style: TextStyle(
                          color: Colors.white,
                          fontSize: 18,
                          fontWeight: FontWeight.w700),
                    ),
                  ),
                ],
              ),
              content: Text(
                'Are you sure you want to delete this scan record? This action cannot be undone.',
                style: TextStyle(
                  color: Colors.white.withOpacity(0.7),
                  fontSize: 14,
                  height: 1.5,
                ),
              ),
              actions: [
                TextButton(
                  onPressed: () => Navigator.pop(ctx),
                  child: Text(
                    'Cancel',
                    style: TextStyle(
                      color: Colors.white.withOpacity(0.6),
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
                ElevatedButton(
                  onPressed: () {
                    Navigator.pop(ctx);
                    onDelete?.call();
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.red.shade400,
                    foregroundColor: Colors.white,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    padding:
                        const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                  ),
                  child: const Text(
                    'Delete',
                    style: TextStyle(fontWeight: FontWeight.w700),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}

class _LabelStyle {
  final Color color;
  final Color bgColor;
  final IconData icon;

  _LabelStyle({
    required this.color,
    required this.bgColor,
    required this.icon,
  });
}
