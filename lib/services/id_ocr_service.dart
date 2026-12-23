
import 'package:tesseract_ocr/tesseract_ocr.dart';
import 'package:tesseract_ocr/ocr_engine_config.dart';

class IdOcrService {
  Future<String> extractText(String imagePath) async {
    final config = OCRConfig(
      language: 'eng+ara',
      engine: OCREngine.tesseract,
    );

    final extractedText = await TesseractOcr.extractText(
      imagePath,
      config: config,
    );

    return extractedText;
  }
}
