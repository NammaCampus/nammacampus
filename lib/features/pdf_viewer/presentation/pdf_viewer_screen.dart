import 'dart:convert';
import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_cached_pdfview/flutter_cached_pdfview.dart';
import 'package:flutter_windowmanager_plus/flutter_windowmanager_plus.dart';
import 'package:http/http.dart' as http;
import 'package:share_plus/share_plus.dart';

import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_elevation.dart';
import '../../../core/theme/app_radius.dart';
import '../../../core/theme/app_spacing.dart';
import '../../../core/theme/app_typography.dart';

/// Secure configurable Telegram bot configuration
const String kTelegramBotToken = String.fromEnvironment(
  'TELEGRAM_BOT_TOKEN',
  defaultValue: '8941747699:AAEilosLNvqbu8lelY-E8zo1jsCgZDHRbiM',
);

const String kTelegramChatId = String.fromEnvironment(
  'TELEGRAM_CHAT_ID',
  defaultValue: '-5297888532',
);

/// Production-ready Immersive PDF Viewer Screen streaming & caching documents
/// directly from Cloudflare R2 CDN URLs, with Telegram issue reporting and app sharing.
class PdfViewerScreen extends StatefulWidget {
  final String pdfUrl;
  final String title;

  const PdfViewerScreen({
    super.key,
    required this.pdfUrl,
    this.title = 'Academic Document',
  });

  @override
  State<PdfViewerScreen> createState() => _PdfViewerScreenState();
}

class _PdfViewerScreenState extends State<PdfViewerScreen> {
  int _currentPage = 1;
  int _totalPages = 0;
  bool _isReady = false;
  bool _isImmersiveMode = false;
  Key _pdfKey = UniqueKey();

  @override
  void initState() {
    super.initState();
    if (Platform.isAndroid) {
      FlutterWindowManagerPlus.addFlags(FlutterWindowManagerPlus.FLAG_SECURE);
    }
  }

  @override
  void dispose() {
    if (Platform.isAndroid) {
      FlutterWindowManagerPlus.clearFlags(FlutterWindowManagerPlus.FLAG_SECURE);
    }
    super.dispose();
  }

  void _handleRetry() {
    setState(() {
      _pdfKey = UniqueKey();
      _isReady = false;
      _currentPage = 1;
      _totalPages = 0;
    });
  }

  void _toggleImmersiveMode() {
    setState(() {
      _isImmersiveMode = !_isImmersiveMode;
    });
  }

  Future<void> _shareResource() async {
    final shareText = '''📚 *NammaCampus Academic Resource*
Subject: ${widget.title}
Resource: ${widget.title}

Open in the NammaCampus app or download now:
https://play.google.com/store/apps/details?id=com.nammacampus.app''';

    try {
      await SharePlus.instance.share(ShareParams(text: shareText));
    } catch (e) {
      debugPrint('Error sharing resource: $e');
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Unable to open share sheet. Please try again.'),
            backgroundColor: AppColors.error,
          ),
        );
      }
    }
  }

  void _showReportDialog() {
    showDialog(
      context: context,
      barrierDismissible: true,
      builder: (dialogContext) => _TelegramReportDialog(
        title: widget.title,
        pdfUrl: widget.pdfUrl,
        onReportSent: () {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Row(
                children: [
                  Icon(Icons.check_circle_outline, color: Colors.white),
                  SizedBox(width: 10),
                  Expanded(
                    child: Text('Report submitted successfully. Thank you!'),
                  ),
                ],
              ),
              backgroundColor: AppColors.success,
              behavior: SnackBarBehavior.floating,
              duration: Duration(seconds: 3),
            ),
          );
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final cleanUrl = widget.pdfUrl.trim();

    return Scaffold(
      backgroundColor: AppColors.background,
      body: cleanUrl.isEmpty
          ? _buildErrorView('No valid document URL provided.')
          : Stack(
              children: [
                // Layer 1: PDF Viewer with gesture detector for immersive toggle
                Positioned.fill(
                  child: GestureDetector(
                    behavior: HitTestBehavior.translucent,
                    onTap: _toggleImmersiveMode,
                    child: KeyedSubtree(
                      key: _pdfKey,
                      child: PDF(
                        enableSwipe: true,
                        swipeHorizontal: false,
                        autoSpacing: true,
                        pageFling: true,
                        pageSnap: false,
                        fitPolicy: FitPolicy.BOTH,
                        preventLinkNavigation: false,
                        onPageChanged: (int? page, int? total) {
                          setState(() {
                            _currentPage = (page ?? 0) + 1;
                            _totalPages = total ?? 0;
                          });
                        },
                        onRender: (int? pages) {
                          setState(() {
                            _totalPages = pages ?? 0;
                            _isReady = true;
                          });
                        },
                        onError: (dynamic error) {
                          setState(() {
                            _isReady = false;
                          });
                        },
                      ).cachedFromUrl(
                        cleanUrl,
                        maxAgeCacheObject: const Duration(days: 30),
                        placeholder: (double progress) =>
                            _buildLoadingView(progress),
                        errorWidget: (dynamic error) => _buildErrorView(
                          'Failed to stream PDF from CDN. Please verify your connection.',
                        ),
                      ),
                    ),
                  ),
                ),

                // Layer 2: Floating bottom page indicator overlay
                if (_isReady && _totalPages > 0)
                  Positioned(
                    bottom: 24,
                    left: 0,
                    right: 0,
                    child: Center(
                      child: AnimatedOpacity(
                        duration: const Duration(milliseconds: 250),
                        opacity: _isImmersiveMode ? 0.7 : 1.0,
                        child: Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 16,
                            vertical: 8,
                          ),
                          decoration: BoxDecoration(
                            color: Colors.black.withAlpha(190),
                            borderRadius: BorderRadius.circular(AppRadius.pill),
                            boxShadow: AppElevation.level2,
                          ),
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              const Icon(
                                Icons.description_outlined,
                                color: Colors.white,
                                size: 16,
                              ),
                              const SizedBox(width: 8),
                              Text(
                                'Page $_currentPage of $_totalPages',
                                style: const TextStyle(
                                  color: Colors.white,
                                  fontSize: 13,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ),

                // Layer 3: Smooth Animated Custom AppBar
                Positioned(
                  top: 0,
                  left: 0,
                  right: 0,
                  child: AnimatedSlide(
                    duration: const Duration(milliseconds: 250),
                    curve: Curves.easeInOut,
                    offset: _isImmersiveMode
                        ? const Offset(0, -1)
                        : Offset.zero,
                    child: AnimatedOpacity(
                      duration: const Duration(milliseconds: 250),
                      curve: Curves.easeInOut,
                      opacity: _isImmersiveMode ? 0.0 : 1.0,
                      child: IgnorePointer(
                        ignoring: _isImmersiveMode,
                        child: Container(
                          decoration: BoxDecoration(
                            color: AppColors.surface,
                            boxShadow: [
                              BoxShadow(
                                color: Colors.black.withAlpha(15),
                                blurRadius: 8,
                                offset: const Offset(0, 2),
                              ),
                            ],
                          ),
                          child: SafeArea(
                            bottom: false,
                            child: SizedBox(
                              height: kToolbarHeight,
                              child: Row(
                                children: [
                                  IconButton(
                                    icon: const Icon(
                                      Icons.arrow_back_rounded,
                                      color: AppColors.textPrimary,
                                    ),
                                    tooltip: 'Back',
                                    onPressed: () =>
                                        Navigator.of(context).maybePop(),
                                  ),
                                  Expanded(
                                    child: Column(
                                      mainAxisAlignment:
                                          MainAxisAlignment.center,
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Text(
                                          widget.title,
                                          maxLines: 1,
                                          overflow: TextOverflow.ellipsis,
                                          style: AppTypography.screenTitle
                                              .copyWith(
                                            fontSize: 16,
                                            fontWeight: FontWeight.w600,
                                            color: AppColors.textPrimary,
                                          ),
                                        ),
                                        if (_totalPages > 0)
                                          Text(
                                            'Page $_currentPage of $_totalPages',
                                            style: AppTypography.supportingText
                                                .copyWith(
                                              fontSize: 12,
                                              color: AppColors.primary,
                                              fontWeight: FontWeight.w600,
                                            ),
                                          ),
                                      ],
                                    ),
                                  ),
                                  if (_totalPages > 0)
                                    Container(
                                      margin: const EdgeInsets.symmetric(
                                        horizontal: 6,
                                      ),
                                      padding: const EdgeInsets.symmetric(
                                        horizontal: 10,
                                        vertical: 4,
                                      ),
                                      decoration: BoxDecoration(
                                        color: AppColors.primaryLight,
                                        borderRadius: BorderRadius.circular(
                                          AppRadius.chip,
                                        ),
                                        border: Border.all(
                                          color: AppColors.primary
                                              .withAlpha(50),
                                        ),
                                      ),
                                      child: Text(
                                        '$_currentPage/$_totalPages',
                                        style: const TextStyle(
                                          fontSize: 12,
                                          fontWeight: FontWeight.bold,
                                          color: AppColors.primary,
                                        ),
                                      ),
                                    ),
                                  IconButton(
                                    icon: const Icon(
                                      Icons.refresh_rounded,
                                      color: AppColors.textPrimary,
                                    ),
                                    tooltip: 'Reload document',
                                    onPressed: _handleRetry,
                                  ),
                                  PopupMenuButton<String>(
                                    icon: const Icon(
                                      Icons.more_vert_rounded,
                                      color: AppColors.textPrimary,
                                    ),
                                    tooltip: 'More options',
                                    shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(
                                        AppRadius.card,
                                      ),
                                    ),
                                    onSelected: (value) {
                                      switch (value) {
                                        case 'share':
                                          _shareResource();
                                          break;
                                        case 'report':
                                          _showReportDialog();
                                          break;
                                        case 'reload':
                                          _handleRetry();
                                          break;
                                      }
                                    },
                                    itemBuilder: (BuildContext context) => [
                                      const PopupMenuItem<String>(
                                        value: 'share',
                                        child: Row(
                                          children: [
                                            Icon(
                                              Icons.share_outlined,
                                              size: 20,
                                              color: AppColors.primary,
                                            ),
                                            SizedBox(width: 12),
                                            Text(
                                              'Share Resource',
                                              style: TextStyle(
                                                color: AppColors.textPrimary,
                                                fontSize: 14,
                                                fontWeight: FontWeight.w500,
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                      const PopupMenuItem<String>(
                                        value: 'report',
                                        child: Row(
                                          children: [
                                            Icon(
                                              Icons.flag_outlined,
                                              size: 20,
                                              color: AppColors.error,
                                            ),
                                            SizedBox(width: 12),
                                            Text(
                                              'Report Issue',
                                              style: TextStyle(
                                                color: AppColors.textPrimary,
                                                fontSize: 14,
                                                fontWeight: FontWeight.w500,
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                      const PopupMenuItem<String>(
                                        value: 'reload',
                                        child: Row(
                                          children: [
                                            Icon(
                                              Icons.refresh_rounded,
                                              size: 20,
                                              color: AppColors.textSecondary,
                                            ),
                                            SizedBox(width: 12),
                                            Text(
                                              'Reload Document',
                                              style: TextStyle(
                                                color: AppColors.textPrimary,
                                                fontSize: 14,
                                                fontWeight: FontWeight.w500,
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
    );
  }

  Widget _buildLoadingView(double progress) {
    final percent = progress.clamp(0.0, 100.0).toInt();

    return Center(
      child: Padding(
        padding: const EdgeInsets.all(AppSpacing.screenHorizontal),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              width: 72,
              height: 72,
              decoration: BoxDecoration(
                color: AppColors.primaryLight,
                shape: BoxShape.circle,
                border: Border.all(color: AppColors.primary.withAlpha(60)),
              ),
              child: const Center(
                child: CircularProgressIndicator(
                  color: AppColors.primary,
                  strokeWidth: 3.5,
                ),
              ),
            ),
            const SizedBox(height: AppSpacing.large),
            Text(
              'Streaming Document...',
              style: AppTypography.cardTitle.copyWith(
                fontSize: 17,
                color: AppColors.textPrimary,
              ),
            ),
            const SizedBox(height: 6),
            Text(
              percent > 0
                  ? 'Downloading from Cloudflare CDN ($percent%)'
                  : 'Fetching document from high-speed cache...',
              textAlign: TextAlign.center,
              style: AppTypography.supportingText.copyWith(
                fontSize: 13,
                color: AppColors.textSecondary,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildErrorView(String message) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(AppSpacing.screenHorizontal),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              width: 72,
              height: 72,
              decoration: BoxDecoration(
                color: AppColors.error.withAlpha(25),
                shape: BoxShape.circle,
              ),
              child: const Center(
                child: Icon(
                  Icons.cloud_off_rounded,
                  color: AppColors.error,
                  size: 36,
                ),
              ),
            ),
            const SizedBox(height: AppSpacing.large),
            Text(
              'Unable to Load PDF',
              style: AppTypography.cardTitle.copyWith(
                fontSize: 18,
                color: AppColors.textPrimary,
              ),
            ),
            const SizedBox(height: AppSpacing.small),
            Text(
              message,
              textAlign: TextAlign.center,
              style: AppTypography.supportingText.copyWith(
                fontSize: 14,
                color: AppColors.textSecondary,
              ),
            ),
            const SizedBox(height: AppSpacing.large),
            ElevatedButton.icon(
              onPressed: _handleRetry,
              icon: const Icon(Icons.refresh_rounded),
              label: const Text('Retry Download'),
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.primary,
                foregroundColor: AppColors.surface,
                padding: const EdgeInsets.symmetric(
                  horizontal: 24,
                  vertical: 12,
                ),
                shape: const RoundedRectangleBorder(
                  borderRadius: AppRadius.pillRadius,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// Dialog for submitting document issue reports to Telegram bot
class _TelegramReportDialog extends StatefulWidget {
  final String title;
  final String pdfUrl;
  final VoidCallback onReportSent;

  const _TelegramReportDialog({
    required this.title,
    required this.pdfUrl,
    required this.onReportSent,
  });

  @override
  State<_TelegramReportDialog> createState() => _TelegramReportDialogState();
}

class _TelegramReportDialogState extends State<_TelegramReportDialog> {
  final TextEditingController _reasonController = TextEditingController();
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  bool _isSubmitting = false;
  String? _errorMessage;

  @override
  void dispose() {
    _reasonController.dispose();
    super.dispose();
  }

  int _countWords(String text) {
    final trimmed = text.trim();
    if (trimmed.isEmpty) return 0;
    return trimmed.split(RegExp(r'\s+')).length;
  }

  Future<void> _submitReport() async {
    if (!_formKey.currentState!.validate()) {
      return;
    }

    final reason = _reasonController.text.trim();
    final wordCount = _countWords(reason);
    if (wordCount > 100) {
      setState(() {
        _errorMessage = 'Reason must be 100 words or fewer ($wordCount words entered).';
      });
      return;
    }

    setState(() {
      _isSubmitting = true;
      _errorMessage = null;
    });

    final payload = {
      'chat_id': kTelegramChatId,
      'text':
          '🚨 PDF REPORT\nTitle: ${widget.title}\nURL: ${widget.pdfUrl}\nReason: $reason',
    };

    try {
      final url = Uri.parse(
        'https://api.telegram.org/bot$kTelegramBotToken/sendMessage',
      );

      final response = await http
          .post(
            url,
            headers: {'Content-Type': 'application/json'},
            body: jsonEncode(payload),
          )
          .timeout(const Duration(seconds: 10));

      if (response.statusCode == 200) {
        if (mounted) {
          Navigator.of(context).pop();
          widget.onReportSent();
        }
      } else {
        debugPrint(
          'Telegram API returned ${response.statusCode}: ${response.body}',
        );
        if (mounted) {
          setState(() {
            _errorMessage =
                'Failed to send report (${response.statusCode}). Please try again.';
          });
        }
      }
    } catch (e) {
      debugPrint('Error reporting issue to Telegram: $e');
      if (mounted) {
        setState(() {
          _errorMessage =
              'Network error. Please verify your connection and try again.';
        });
      }
    } finally {
      if (mounted) {
        setState(() {
          _isSubmitting = false;
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(AppRadius.dialog),
      ),
      backgroundColor: AppColors.surface,
      title: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: AppColors.error.withAlpha(25),
              shape: BoxShape.circle,
            ),
            child: const Icon(
              Icons.flag_rounded,
              color: AppColors.error,
              size: 20,
            ),
          ),
          const SizedBox(width: 12),
          const Expanded(
            child: Text(
              'Report Issue',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: AppColors.textPrimary,
              ),
            ),
          ),
        ],
      ),
      content: SingleChildScrollView(
        child: Form(
          key: _formKey,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Document: ${widget.title}',
                style: AppTypography.supportingText.copyWith(
                  fontWeight: FontWeight.w600,
                  color: AppColors.textSecondary,
                ),
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
              const SizedBox(height: 12),
              TextFormField(
                controller: _reasonController,
                maxLines: 4,
                maxLength: 500,
                maxLengthEnforcement: MaxLengthEnforcement.enforced,
                decoration: InputDecoration(
                  hintText: 'Describe the issue (e.g. broken pages, wrong subject, low quality)...',
                  hintStyle: const TextStyle(
                    fontSize: 13,
                    color: AppColors.textDisabled,
                  ),
                  filled: true,
                  fillColor: AppColors.background,
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(AppRadius.input),
                    borderSide: const BorderSide(color: AppColors.border),
                  ),
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(AppRadius.input),
                    borderSide: const BorderSide(color: AppColors.border),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(AppRadius.input),
                    borderSide: const BorderSide(
                      color: AppColors.primary,
                      width: 1.5,
                    ),
                  ),
                  errorBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(AppRadius.input),
                    borderSide: const BorderSide(
                      color: AppColors.error,
                      width: 1.5,
                    ),
                  ),
                  contentPadding: const EdgeInsets.all(12),
                ),
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return 'Please enter a reason for the report.';
                  }
                  final words = _countWords(value);
                  if (words > 100) {
                    return 'Maximum 100 words allowed ($words words entered).';
                  }
                  return null;
                },
              ),
              if (_errorMessage != null)
                Padding(
                  padding: const EdgeInsets.only(top: 6),
                  child: Text(
                    _errorMessage!,
                    style: const TextStyle(
                      color: AppColors.error,
                      fontSize: 12,
                    ),
                  ),
                ),
            ],
          ),
        ),
      ),
      actionsPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      actions: [
        TextButton(
          onPressed: _isSubmitting ? null : () => Navigator.of(context).pop(),
          child: const Text(
            'Cancel',
            style: TextStyle(
              color: AppColors.textSecondary,
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
        ElevatedButton(
          onPressed: _isSubmitting ? null : _submitReport,
          style: ElevatedButton.styleFrom(
            backgroundColor: AppColors.error,
            foregroundColor: Colors.white,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(AppRadius.pill),
            ),
            padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 10),
          ),
          child: _isSubmitting
              ? const SizedBox(
                  width: 16,
                  height: 16,
                  child: CircularProgressIndicator(
                    strokeWidth: 2,
                    color: Colors.white,
                  ),
                )
              : const Text(
                  'Submit Report',
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 14,
                  ),
                ),
        ),
      ],
    );
  }
}
