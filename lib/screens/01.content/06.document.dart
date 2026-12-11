import 'dart:convert';

import 'package:archive/archive.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:syncfusion_flutter_pdfviewer/pdfviewer.dart';
import 'package:xml/xml.dart';

class _LearningDocument {
  const _LearningDocument(this.title, this.description, this.path, this.icon);

  final String title;
  final String description;
  final String path;
  final IconData icon;

  bool get isPdf => path.endsWith('.pdf');
}

const _documents = [
  _LearningDocument(
    'PDF document',
    'Open a sample PDF',
    'assets/documents/sample.pdf',
    Icons.picture_as_pdf_outlined,
  ),
  _LearningDocument(
    'Word document',
    'Open a sample DOCX file',
    'assets/documents/sample.docx',
    Icons.description_outlined,
  ),
  _LearningDocument(
    'Presentation',
    'Open a sample PowerPoint slide',
    'assets/documents/sample.pptx',
    Icons.slideshow_outlined,
  ),
  _LearningDocument(
    'Spreadsheet',
    'Open a sample Excel workbook',
    'assets/documents/sample.xlsx',
    Icons.table_chart_outlined,
  ),
];

class DocumentHome extends StatelessWidget {
  const DocumentHome({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Document Examples')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          const Text(
            'Choose a file to open it in the app.',
            style: TextStyle(fontSize: 16),
          ),
          const SizedBox(height: 12),
          for (final document in _documents)
            Card(
              child: ListTile(
                leading: Icon(document.icon, color: Colors.indigo),
                title: Text(document.title),
                subtitle: Text(document.description),
                trailing: const Icon(Icons.chevron_right),
                onTap: () => Navigator.push(
                  context,
                  MaterialPageRoute<void>(
                    builder: (_) => _DocumentPage(document: document),
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }
}

class _DocumentPage extends StatefulWidget {
  const _DocumentPage({required this.document});

  final _LearningDocument document;

  @override
  State<_DocumentPage> createState() => _DocumentPageState();
}

class _DocumentPageState extends State<_DocumentPage> {
  late final Future<Uint8List> _documentBytes = _loadDocument();

  Future<Uint8List> _loadDocument() async {
    final data = await rootBundle.load(widget.document.path);
    return data.buffer.asUint8List(data.offsetInBytes, data.lengthInBytes);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(widget.document.title)),
      body: FutureBuilder<Uint8List>(
        future: _documentBytes,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }
          if (snapshot.hasError || !snapshot.hasData) {
            return Center(
              child: Padding(
                padding: const EdgeInsets.all(24),
                child: Text(
                  'Could not open this document.\n${snapshot.error ?? ''}',
                ),
              ),
            );
          }

          if (widget.document.isPdf) {
            return SfPdfViewer.memory(snapshot.data!);
          }
          return _OfficeDocumentView(
            path: widget.document.path,
            bytes: snapshot.data!,
          );
        },
      ),
    );
  }
}

class _OfficeDocumentView extends StatelessWidget {
  const _OfficeDocumentView({required this.path, required this.bytes});

  final String path;
  final Uint8List bytes;

  String _readFile(Archive archive, String name) {
    final file = archive.findFile(name);
    if (file == null) throw FormatException('Missing $name');
    return utf8.decode(file.content as List<int>);
  }

  List<String> _readWord() {
    final archive = ZipDecoder().decodeBytes(bytes);
    final xml = XmlDocument.parse(_readFile(archive, 'word/document.xml'));
    return xml
        .findAllElements('w:p')
        .map(
          (paragraph) => paragraph
              .findAllElements('w:t')
              .map((word) => word.innerText)
              .join(),
        )
        .where((text) => text.isNotEmpty)
        .toList();
  }

  List<List<String>> _readSpreadsheet() {
    final archive = ZipDecoder().decodeBytes(bytes);
    final stringsXml = XmlDocument.parse(
      _readFile(archive, 'xl/sharedStrings.xml'),
    );
    final strings = stringsXml
        .findAllElements('si')
        .map(
          (item) =>
              item.findAllElements('t').map((text) => text.innerText).join(),
        )
        .toList();
    final sheet = XmlDocument.parse(
      _readFile(archive, 'xl/worksheets/sheet1.xml'),
    );

    return sheet.findAllElements('row').map((row) {
      return row.findAllElements('c').map((cell) {
        final value = cell.getElement('v')?.innerText ?? '';
        if (cell.getAttribute('t') == 's') {
          return strings[int.parse(value)];
        }
        return value;
      }).toList();
    }).toList();
  }

  List<List<String>> _readSlides() {
    final archive = ZipDecoder().decodeBytes(bytes);
    final files =
        archive.files
            .where(
              (file) =>
                  RegExp(r'^ppt/slides/slide\d+\.xml$').hasMatch(file.name),
            )
            .toList()
          ..sort((a, b) => a.name.compareTo(b.name));

    return files.map((file) {
      final xml = XmlDocument.parse(utf8.decode(file.content as List<int>));
      return xml.findAllElements('a:t').map((text) => text.innerText).toList();
    }).toList();
  }

  @override
  Widget build(BuildContext context) {
    try {
      if (path.endsWith('.docx')) {
        final paragraphs = _readWord();
        return paragraphs.isEmpty
            ? _message('No text was found in this Word document.')
            : _wordView(paragraphs);
      }
      if (path.endsWith('.pptx')) {
        final slides = _readSlides();
        return slides.isEmpty
            ? _message('No slides were found in this presentation.')
            : _presentationView(slides);
      }
      final rows = _readSpreadsheet();
      return rows.isEmpty
          ? _message('No worksheet data was found in this spreadsheet.')
          : _spreadsheetView(rows);
    } catch (_) {
      return _message('This sample file could not be displayed.');
    }
  }

  Widget _message(String message) => Center(child: Text(message));

  Widget _wordView(List<String> paragraphs) {
    return ListView(
      padding: const EdgeInsets.all(24),
      children: [
        for (var i = 0; i < paragraphs.length; i++) ...[
          Text(
            paragraphs[i],
            style: i == 0
                ? const TextStyle(fontSize: 24, fontWeight: FontWeight.bold)
                : const TextStyle(fontSize: 16, height: 1.5),
          ),
          const SizedBox(height: 12),
        ],
      ],
    );
  }

  Widget _presentationView(List<List<String>> slides) {
    return PageView(
      children: [
        for (var i = 0; i < slides.length; i++)
          Padding(
            padding: const EdgeInsets.all(20),
            child: Card(
              color: Colors.indigo.shade50,
              child: Center(
                child: Padding(
                  padding: const EdgeInsets.all(24),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      for (var j = 0; j < slides[i].length; j++)
                        Padding(
                          padding: const EdgeInsets.all(8),
                          child: Text(
                            slides[i][j],
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              fontSize: j == 0 ? 28 : 18,
                              fontWeight: j == 0 ? FontWeight.bold : null,
                            ),
                          ),
                        ),
                      const SizedBox(height: 16),
                      Text('Slide ${i + 1} of ${slides.length}'),
                    ],
                  ),
                ),
              ),
            ),
          ),
      ],
    );
  }

  Widget _spreadsheetView(List<List<String>> rows) {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        for (final row in rows)
          Row(
            children: [
              for (final cell in row)
                Expanded(
                  child: Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      border: Border.all(color: Colors.grey.shade300),
                      color: rows.first == row ? Colors.indigo.shade50 : null,
                    ),
                    child: Text(
                      cell,
                      style: TextStyle(
                        fontWeight: rows.first == row ? FontWeight.bold : null,
                      ),
                    ),
                  ),
                ),
            ],
          ),
      ],
    );
  }
}
