import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

import 'define.dart';
import 'object.dart';
import 'page20.dart';
import 'viewer.dart';

const String page20Title = '19. 喫茶易';

class PdfViewerScreen extends StatefulWidget {
  const PdfViewerScreen({super.key});

  @override
  State<PdfViewerScreen> createState() => _PdfViewerScreenState();
}

class _PdfViewerScreenState extends State<PdfViewerScreen> {
  int _selectedIndex = 0;
  late final List<PageController?> _pageControllers;

  @override
  void initState() {
    super.initState();
    _pageControllers = books
        .map(
          (BookInfo b) => b.pageCount > 0
              ? PageController(initialPage: (b.currentPage - 1).clamp(0, b.pageCount - 1))
              : null,
        )
        .toList();
  }

  @override
  void dispose() {
    for (final PageController? controller in _pageControllers) {
      controller?.dispose();
    }
    super.dispose();
  }

  String get _title {
    if (_selectedIndex == 0) {
      return '知識通覽法（Hippocampus maps）';
    }
    if (_selectedIndex == 1) {
      return '連結';
    }
    if (_selectedIndex == 20) {
      return page20Title;
    }
    return books[_selectedIndex - 2].title;
  }

  void _selectIndex(int index) {
    setState(() => _selectedIndex = index);
    Navigator.pop(context);
  }

  Future<void> _openLink(String url) async {
    final bool launched = await launchUrl(
      Uri.parse(url),
      mode: LaunchMode.externalApplication,
    );
    if (!launched && mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('無法開啟連結：$url。請檢查網路後再試一次。'),
          action: SnackBarAction(
            label: '重試',
            onPressed: () => _openLink(url),
          ),
        ),
      );
    }
  }

  void _jumpToPage(int bookIndex, int pageNumber) {
    final BookInfo book = books[bookIndex];
    if (book.pageCount <= 0) {
      return;
    }
    final int page = pageNumber.clamp(1, book.pageCount);
    _pageControllers[bookIndex]?.jumpToPage(page - 1);
  }

  @override
  Widget build(BuildContext context) {
    final int bookIndex = _selectedIndex - 2;
    final bool isBookView = _selectedIndex > 1 && _selectedIndex < 20;
    final int numPages = isBookView ? books[bookIndex].pageCount : 0;
    final bool bookHasPages = isBookView && numPages > 0;
    final bool notSinglePageBook = numPages != 1;
    final ColorScheme colors = Theme.of(context).colorScheme;

    return Scaffold(
      appBar: AppBar(
        title: Text(_title),
        actions: bookHasPages && notSinglePageBook
            ? <Widget>[
                Padding(
                  padding: const EdgeInsets.only(right: 8),
                  child: DropdownButtonHideUnderline(
                    child: DropdownButton<int>(
                      value: books[bookIndex].currentPage.clamp(1, numPages),
                      borderRadius: BorderRadius.circular(12),
                      items: List<DropdownMenuItem<int>>.generate(
                        numPages,
                        (int index) => DropdownMenuItem<int>(
                          value: index + 1,
                          child: Text('第 ${index + 1} 頁'),
                        ),
                      ),
                      onChanged: (int? value) {
                        if (value != null) {
                          _jumpToPage(bookIndex, value);
                        }
                      },
                    ),
                  ),
                ),
              ]
            : const <Widget>[],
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
                title: const Text('知識通覽法'),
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
                books.length,
                (int index) => ListTile(
                  selected: _selectedIndex == index + 2,
                  leading: const Icon(Icons.menu_book_outlined),
                  title: Text(books[index].title),
                  onTap: () => _selectIndex(index + 2),
                ),
              ),
              ListTile(
                selected: _selectedIndex == 20,
                leading: const Icon(Icons.emoji_food_beverage_outlined),
                title: const Text(page20Title),
                onTap: () => _selectIndex(20),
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
          label: '知識通覽法封面',
          image: true,
          child: Image.asset(
            'assets/images/professor.jpg',
            fit: BoxFit.contain,
            errorBuilder: (BuildContext context, Object error, StackTrace? stackTrace) {
              return Padding(
                padding: const EdgeInsets.all(24),
                child: Text(
                  '無法載入封面圖片。請重新整理頁面後再試。',
                  textAlign: TextAlign.center,
                  style: Theme.of(context).textTheme.titleMedium,
                ),
              );
            },
          ),
        ),
      );
    }
    if (_selectedIndex == 1) {
      return _LinksView(onOpen: _openLink);
    }
    if (_selectedIndex == 20) {
      return const Page20();
    }

    final int bookIndex = _selectedIndex - 2;
    final BookInfo book = books[bookIndex];
    if (book.pageCount == 0) {
      return const Center(child: Text('此書籍尚未轉換，敬請期待'));
    }

    return BookPageViewer(
      key: ValueKey<int>(book.id),
      book: book,
      pageController: _pageControllers[bookIndex]!,
      onPageChanged: (int page) {
        setState(() => book.currentPage = page.clamp(1, book.pageCount));
      },
    );
  }
}

class _LinksView extends StatelessWidget {
  const _LinksView({required this.onOpen});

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
                    subtitle: Text(link.url, overflow: TextOverflow.ellipsis),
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
