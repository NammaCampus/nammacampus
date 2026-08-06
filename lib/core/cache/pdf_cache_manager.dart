import 'package:flutter_cache_manager/flutter_cache_manager.dart';

const int maxPdfCacheCount = 10;

class PdfCacheManager extends CacheManager {
  static const String key = 'pdfCache';

  static final PdfCacheManager _instance = PdfCacheManager._();

  static PdfCacheManager get instance => _instance;

  factory PdfCacheManager() {
    return _instance;
  }

  PdfCacheManager._()
      : super(
          Config(
            key,
            maxNrOfCacheObjects: maxPdfCacheCount,
          ),
        );
}
