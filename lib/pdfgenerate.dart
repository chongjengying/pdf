import 'package:flutter/material.dart';
import 'package:pdf/widgets.dart' as pw;
import 'package:pdf/pdf.dart';
import 'package:printing/printing.dart';

class PdfGeneratePage extends StatelessWidget {
  const PdfGeneratePage({super.key});

  Future<void> _generateAndPrintPdf(BuildContext context) async {
    final pdf = pw.Document();
    pdf.addPage(
      pw.Page(
        build: (pw.Context context) => pw.Center(child: pw.Text('Hello PDF!')),
      ),
    );
    await Printing.layoutPdf(
      onLayout: (PdfPageFormat format) async => pdf.save(),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('PDF Generator')),
      body: Center(
        child: ElevatedButton(
          onPressed: () => _generateAndPrintPdf(context),
          child: const Text('Generate PDF'),
        ),
      ),
    );
  }
}
