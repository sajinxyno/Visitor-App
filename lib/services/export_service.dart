import 'dart:convert';
import 'dart:typed_data';

import 'package:csv/csv.dart';

import 'package:share_plus/share_plus.dart';

import '../models/export_visitor.dart';
import 'dart:typed_data';
import 'package:excel/excel.dart';
import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;
import 'package:printing/printing.dart';

class ExportService {
  static Future<void> exportCsv(
      List<ExportVisitor> visitors,
      ) async {
    // Prepare the header and visitor rows.
    final List<List<String>> rows = [
      ExportVisitor.headers,
      ...visitors.map((visitor) => visitor.toRow()),
    ];

    // Convert rows into CSV text.
    final String csvData = csv.encode(rows);

    // Convert CSV text into Uint8List.
    final Uint8List bytes = Uint8List.fromList(
      utf8.encode('\uFEFF$csvData'),
    );

    // Create the CSV file.
    final file = XFile.fromData(
      bytes,
      name: 'visitor_list.csv',
      mimeType: 'text/csv',
    );

    // Open the share menu.
    await SharePlus.instance.share(
      ShareParams(files: [file]),
    );
  }
  static Future<void> exportExcel(
      List<ExportVisitor> visitors,
      ) async {
    // Create an Excel workbook.
    final excel = Excel.createExcel();

    // Get the default sheet.
    final sheet = excel['Visitor List'];

    // Add column headers.
    sheet.appendRow(
      ExportVisitor.headers.map((header) => TextCellValue(header)).toList(),
    );

    // Add visitor records.
    for (final visitor in visitors) {
      sheet.appendRow(
        visitor.toRow().map((value) => TextCellValue(value)).toList(),
      );
    }

    // Generate Excel bytes.
    final bytes = excel.encode();

    if (bytes == null) {
      throw Exception('Unable to generate Excel file.');
    }

    // Share the generated file.
    await SharePlus.instance.share(
      ShareParams(
        files: [
          XFile.fromData(
            Uint8List.fromList(bytes),
            name: 'visitor_list.xlsx',
            mimeType:
            'application/vnd.openxmlformats-officedocument.spreadsheetml.sheet',
          ),
        ],
      ),
    );
  }
  static Future<void> exportPdf(
      List<ExportVisitor> visitors,
      ) async {
    // Create a PDF document.
    final pdf = pw.Document();

    // Prepare all table rows.
    final List<List<String>> rows = [
      ExportVisitor.headers,
      ...visitors.map((visitor) => visitor.toRow()),
    ];

    // Add a page containing the visitor table.
    pdf.addPage(
      pw.MultiPage(
        pageFormat: PdfPageFormat.a4.landscape,
        build: (context) => [
          pw.Text(
            'Visitor List Report',
            style: pw.TextStyle(
              fontSize: 20,
              fontWeight: pw.FontWeight.bold,
            ),
          ),
          pw.SizedBox(height: 15),
          pw.TableHelper.fromTextArray(
            headers: rows.first,
            data: rows.skip(1).toList(),
            headerStyle: pw.TextStyle(
              fontWeight: pw.FontWeight.bold,
              fontSize: 7,
            ),
            cellStyle: const pw.TextStyle(fontSize: 6),
            headerDecoration:  pw.BoxDecoration(
              color: PdfColors.grey300,
            ),
            border: pw.TableBorder.all(
              color: PdfColors.grey400,
              width: 0.5,
            ),
            cellAlignment: pw.Alignment.centerLeft,
          ),
        ],
      ),
    );

    // Generate and share the PDF.
    final pdfBytes = await pdf.save();

    await Printing.sharePdf(
      bytes: pdfBytes,
      filename: 'visitor_list.pdf',
    );
  }
}