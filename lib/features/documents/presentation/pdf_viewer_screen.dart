import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter_cached_pdfview/flutter_cached_pdfview.dart';
import 'package:flutter_windowmanager_plus/flutter_windowmanager_plus.dart';

import '../../../core/cache/pdf_cache_manager.dart';

class PdfViewerScreen extends StatefulWidget {
  final String pdfUrl;
  final String documentTitle;

  const PdfViewerScreen({
    super.key,
    required this.pdfUrl,
    this.documentTitle = 'Document Viewer',
  });

  @override
  State<PdfViewerScreen> createState() => _PdfViewerScreenState();
}

class _PdfViewerScreenState extends State<PdfViewerScreen> {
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

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.documentTitle),
      ),
      body: widget.pdfUrl.isEmpty
          ? const Center(
              child: Text(
                'No valid PDF URL provided.',
                style: TextStyle(fontSize: 16, color: Colors.grey),
              ),
            )
          : const PDF(
              enableSwipe: true,
              swipeHorizontal: false,
              autoSpacing: true,
              pageFling: true,
            ).cachedFromUrl(
              widget.pdfUrl,
              maxNrOfCacheObjects: maxPdfCacheCount,
              placeholder: (double progress) => Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    CircularProgressIndicator(
                      value: progress > 0 ? progress / 100 : null,
                    ),
                    const SizedBox(height: 16),
                    Text(
                      progress > 0
                          ? 'Downloading PDF: ${progress.toInt()}%'
                          : 'Loading PDF...',
                      style: const TextStyle(fontSize: 14, color: Colors.grey),
                    ),
                  ],
                ),
              ),
              errorWidget: (dynamic error) => Center(
                child: Padding(
                  padding: const EdgeInsets.all(24.0),
                  child: Text(
                    'Failed to load PDF from CDN:\n$error',
                    textAlign: TextAlign.center,
                    style: const TextStyle(color: Colors.red),
                  ),
                ),
              ),
            ),
    );
  }
}
