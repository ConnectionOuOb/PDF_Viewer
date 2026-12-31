import 'package:flutter/material.dart';
import 'package:syncfusion_flutter_pdfviewer/pdfviewer.dart';
import 'package:url_launcher/url_launcher.dart';

void main() {
  runApp(const PdfViewerApp());
}

class PdfViewerApp extends StatelessWidget {
  const PdfViewerApp({super.key});

  static const Color _seed = Color(0xFF0D9488);

  @override
  Widget build(BuildContext context) {
    final ColorScheme lightScheme = ColorScheme.fromSeed(
      seedColor: _seed,
      brightness: Brightness.light,
    );
    final ColorScheme darkScheme = ColorScheme.fromSeed(
      seedColor: _seed,
      brightness: Brightness.dark,
    );

    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'PDF Viewer',
      theme: ThemeData(
        colorScheme: lightScheme,
        useMaterial3: true,
        visualDensity: VisualDensity.standard,
      ),
      darkTheme: ThemeData(
        colorScheme: darkScheme,
        useMaterial3: true,
        visualDensity: VisualDensity.standard,
      ),
      home: const PdfViewerScreen(),
    );
  }
}

class PdfViewerScreen extends StatefulWidget {
  const PdfViewerScreen({super.key});

  @override
  State<PdfViewerScreen> createState() => _PdfViewerScreenState();
}

class _PdfViewerScreenState extends State<PdfViewerScreen> {
  int _selectedIndex = 0;
  final List<PdfInfo> _pdfTitles = [
    PdfInfo(path: '1.pdf', title: '1. 華光三部曲', pdfViewerController: PdfViewerController()),
    PdfInfo(path: '2.pdf', title: '2. 孔孟老莊通覽圖', pdfViewerController: PdfViewerController()),
    PdfInfo(path: '3.pdf', title: '3. 孫子兵法幫你贏', pdfViewerController: PdfViewerController()),
    PdfInfo(path: '4.pdf', title: '4. 孔孟老莊一本通 + 演講連結', pdfViewerController: PdfViewerController()),
    PdfInfo(path: '5.pdf', title: '5. 哈佛學法案例', pdfViewerController: PdfViewerController()),
    PdfInfo(path: '6.pdf', title: '6. 決策一條龍', pdfViewerController: PdfViewerController()),
    PdfInfo(path: '7.pdf', title: '7. 心知力解64卦', pdfViewerController: PdfViewerController()),
    PdfInfo(path: '8.pdf', title: '8. 歌唱易經', pdfViewerController: PdfViewerController()),
  ];
  final List<LinkInfo> links = const [
    LinkInfo(title: 'HBR Ball', url: 'http://140.113.72.120/caseball/examples/caseball.html'),
    LinkInfo(title: '管理學家', url: 'http://140.113.72.120/ManagstBall/examples/gbball.html'),
    LinkInfo(title: '西洋藝術球', url: 'http://140.113.72.120/Artball/Art_ball/gookon/examples/index.html'),
    LinkInfo(title: '電影球', url: 'http://140.113.72.120/MovieBall/examples/movieball.html'),
    LinkInfo(title: '易孔孟老莊', url: 'http://140.113.72.119/gbball/examples/I_Ching.html'),
    LinkInfo(title: '莊子通覽圖網站', url: 'https://connectionouob.github.io/zhuangzi/'),
    LinkInfo(title: '易方陣網站', url: 'https://connectionouob.github.io/YiFangJhen/'),
  ];

  @override
  void dispose() {
    for (final PdfInfo pdf in _pdfTitles) {
      pdf.pdfViewerController.dispose();
    }
    super.dispose();
  }

  PdfInfo? get _currentPdf {
    if (_selectedIndex < 2) {
      return null;
    }
    return _pdfTitles[_selectedIndex - 2];
  }

  String get _title {
    if (_selectedIndex == 0) {
      return '易經 今解';
    }
    if (_selectedIndex == 1) {
      return '連結';
    }
    return _currentPdf!.title;
  }

  void _selectIndex(int index) {
    setState(() {
      _selectedIndex = index;
    });
    Navigator.pop(context);
  }

  Future<void> _openLink(String url) async {
    final Uri uri = Uri.parse(url);
    final bool launched = await launchUrl(uri, mode: LaunchMode.externalApplication);
    if (!launched && mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('無法開啟連結：$url')),
      );
    }
  }

  void _zoomBy(double delta) {
    final PdfViewerController? controller = _currentPdf?.pdfViewerController;
    if (controller == null) {
      return;
    }
    final double next = (controller.zoomLevel + delta).clamp(1.0, 5.0);
    controller.zoomLevel = next;
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    final PdfInfo? pdf = _currentPdf;
    final int pageCount = pdf?.pdfViewerController.pageCount ?? 0;
    final int pageNumber = pdf?.pdfViewerController.pageNumber ?? 0;
    final bool canJump = pdf != null && pageCount > 0 && pageNumber >= 1 && pageNumber <= pageCount;
    final double zoom = pdf?.pdfViewerController.zoomLevel ?? 1;
    final ColorScheme colors = Theme.of(context).colorScheme;

    return Scaffold(
      appBar: AppBar(
        title: Text(_title),
        actions: pdf == null
            ? const <Widget>[]
            : <Widget>[
                IconButton(
                  tooltip: '放大',
                  onPressed: zoom >= 5 ? null : () => _zoomBy(1),
                  icon: const Icon(Icons.zoom_in),
                ),
                IconButton(
                  tooltip: '縮小',
                  onPressed: zoom <= 1 ? null : () => _zoomBy(-1),
                  icon: const Icon(Icons.zoom_out),
                ),
                if (canJump)
                  Padding(
                    padding: const EdgeInsets.only(right: 8),
                    child: DropdownButtonHideUnderline(
                      child: DropdownButton<int>(
                        value: pageNumber,
                        borderRadius: BorderRadius.circular(12),
                        items: List<DropdownMenuItem<int>>.generate(
                          pageCount,
                          (int index) => DropdownMenuItem<int>(
                            value: index + 1,
                            child: Text('第 ${index + 1} 頁'),
                          ),
                        ),
                        onChanged: (int? value) {
                          if (value != null) {
                            pdf.pdfViewerController.jumpToPage(value);
                          }
                        },
                      ),
                    ),
                  ),
              ],
      ),
      drawer: Drawer(
        child: SafeArea(
          child: ListView(
            children: [
              DrawerHeader(
                decoration: BoxDecoration(color: colors.primaryContainer),
                child: Align(
                  alignment: Alignment.bottomLeft,
                  child: Text(
                    'PDF Viewer',
                    style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                          color: colors.onPrimaryContainer,
                        ),
                  ),
                ),
              ),
              ListTile(
                selected: _selectedIndex == 0,
                leading: const Icon(Icons.home_outlined),
                title: const Text('易經 今解'),
                onTap: () => _selectIndex(0),
              ),
              ListTile(
                selected: _selectedIndex == 1,
                leading: const Icon(Icons.link),
                title: const Text('連結'),
                onTap: () => _selectIndex(1),
              ),
              const Divider(),
              ...List<Widget>.generate(
                _pdfTitles.length,
                (int index) => ListTile(
                  selected: _selectedIndex == index + 2,
                  leading: const Icon(Icons.picture_as_pdf_outlined),
                  title: Text(_pdfTitles[index].title),
                  onTap: () => _selectIndex(index + 2),
                ),
              ),
            ],
          ),
        ),
      ),
      body: SafeArea(child: _buildBody()),
    );
  }

  Widget _buildBody() {
    if (_selectedIndex == 0) {
      return Center(
        child: Semantics(
          label: '易經今解封面',
          image: true,
          child: Image.asset(
            'assets/images/professor.jpg',
            fit: BoxFit.contain,
          ),
        ),
      );
    }
    if (_selectedIndex == 1) {
      return _LinksView(links: links, onOpen: _openLink);
    }

    final PdfInfo pdf = _pdfTitles[_selectedIndex - 2];
    return SfPdfViewer.asset(
      'assets/pdfs/${pdf.path}',
      key: ValueKey<String>(pdf.path),
      controller: pdf.pdfViewerController,
      maxZoomLevel: 5,
      enableDoubleTapZooming: true,
      pageLayoutMode: PdfPageLayoutMode.single,
      interactionMode: PdfInteractionMode.pan,
      onDocumentLoaded: (PdfDocumentLoadedDetails details) {
        setState(() {});
      },
      onPageChanged: (PdfPageChangedDetails details) {
        setState(() {});
      },
      onDocumentLoadFailed: (PdfDocumentLoadFailedDetails details) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('無法載入 PDF：${details.description}')),
        );
      },
    );
  }
}

class _LinksView extends StatelessWidget {
  const _LinksView({required this.links, required this.onOpen});

  final List<LinkInfo> links;
  final Future<void> Function(String url) onOpen;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (BuildContext context, BoxConstraints constraints) {
        final bool wide = constraints.maxWidth >= 768;
        return Align(
          alignment: Alignment.topCenter,
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 960),
            child: ListView.separated(
              padding: EdgeInsets.symmetric(
                horizontal: wide ? 32 : 16,
                vertical: 16,
              ),
              itemCount: links.length,
              separatorBuilder: (_, __) => const SizedBox(height: 8),
              itemBuilder: (BuildContext context, int index) {
                final LinkInfo link = links[index];
                return Card(
                  child: ListTile(
                    minVerticalPadding: 12,
                    title: Text(link.title),
                    subtitle: Text(
                      link.url,
                      overflow: TextOverflow.ellipsis,
                    ),
                    trailing: const Icon(Icons.open_in_new),
                    onTap: () => onOpen(link.url),
                  ),
                );
              },
            ),
          ),
        );
      },
    );
  }
}

class PdfInfo {
  PdfInfo({
    required this.title,
    required this.path,
    required this.pdfViewerController,
  });

  final String title;
  final String path;
  final PdfViewerController pdfViewerController;
}

class LinkInfo {
  const LinkInfo({required this.title, required this.url});

  final String title;
  final String url;
}
