import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../l10n/generated/app_localizations.dart';
import '../../../../core/providers/locale_provider.dart';
import '../../../decoder/presentation/providers/decoder_provider.dart';
import '../../../anagram/presentation/providers/anagram_provider.dart';
import '../widgets/decoder_tab.dart';
import '../widgets/anagram_tab.dart';
import '../widgets/history_dialog.dart';

class HomePage extends ConsumerStatefulWidget {
  const HomePage({super.key});

  @override
  ConsumerState<HomePage> createState() => _HomePageState();
}

class _HomePageState extends ConsumerState<HomePage>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;
  final TextEditingController _caseNumberController = TextEditingController();

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    _caseNumberController.dispose();
    super.dispose();
  }

  void _clearCurrentCase() {
    if (_tabController.index == 0) {
      ref.read(decoderProvider.notifier).clear();
    } else {
      ref.read(anagramProvider.notifier).clear();
    }
  }

  void _showHistory() {
    showHistoryDialog(context, ref);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(AppLocalizations.of(context)!.appTitle),
        actions: [
          IconButton(
            icon: const Icon(Icons.history),
            tooltip: AppLocalizations.of(context)!.historyTab,
            onPressed: _showHistory,
          ),
          IconButton(
            icon: const Icon(Icons.delete_outline),
            tooltip: AppLocalizations.of(context)!.clearEvidence,
            onPressed: _clearCurrentCase,
          ),
          PopupMenuButton<Locale>(
            icon: const Icon(Icons.language),
            tooltip: AppLocalizations.of(context)!.language,
            onSelected: (Locale locale) {
              ref.read(localeProvider.notifier).setLocale(locale);
            },
            itemBuilder: (BuildContext context) => <PopupMenuEntry<Locale>>[
              const PopupMenuItem<Locale>(
                value: Locale('en'),
                child: Text('English'),
              ),
              const PopupMenuItem<Locale>(
                value: Locale('th'),
                child: Text('ไทย'),
              ),
              const PopupMenuItem<Locale>(
                value: Locale('lo'),
                child: Text('ລາວ'),
              ),
            ],
          ),
          const SizedBox(width: 8),
        ],
        bottom: TabBar(
          controller: _tabController,
          indicatorColor: Colors.red.shade900,
          labelColor: Colors.white,
          unselectedLabelColor: Colors.white60,
          tabs: [
            Tab(
              icon: const Icon(Icons.lock_open),
              text: AppLocalizations.of(context)!.decoderTab,
            ),
            Tab(
              icon: const Icon(Icons.shuffle),
              text: AppLocalizations.of(context)!.anagramTab,
            ),
          ],
        ),
      ),
      body: GestureDetector(
        onTap: () => FocusScope.of(context).unfocus(),
        child: Container(
          color: const Color(0xFFFDFBF7),
          child: Stack(
            children: [
              // Watermark
              Positioned.fill(
                child: IgnorePointer(
                  child: Center(
                    child: Transform.rotate(
                      angle: -0.3,
                      child: FittedBox(
                        child: Padding(
                          padding: const EdgeInsets.all(24.0),
                          child: Text(
                            "CONFIDENTIAL",
                            style: TextStyle(
                              fontSize: 100,
                              fontWeight: FontWeight.w900,
                              color: Colors.black.withOpacity(0.04),
                              fontFamily: 'Courier',
                              letterSpacing: 10,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              ),
              // Content
              TabBarView(
                controller: _tabController,
                children: [
                  DecoderTab(caseNumberController: _caseNumberController),
                  AnagramTab(caseNumberController: _caseNumberController),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
