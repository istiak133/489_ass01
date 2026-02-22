import 'package:flutter/material.dart';
import 'app_sizes.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'VangtiChai',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF00695C),
          brightness: Brightness.light,
        ),
        useMaterial3: true,
        appBarTheme: const AppBarTheme(
          backgroundColor: Color(0xFF00695C),
          foregroundColor: Colors.white,
          titleTextStyle: TextStyle(
            color: Colors.white,
            fontSize: 20,
            fontWeight: FontWeight.w500,
          ),
        ),
      ),
      home: const VangtiChaiPage(),
    );
  }
}

class VangtiChaiPage extends StatefulWidget {
  const VangtiChaiPage({super.key});

  @override
  State<VangtiChaiPage> createState() => _VangtiChaiPageState();
}

class _VangtiChaiPageState extends State<VangtiChaiPage> {
  int _amount = 0;

  static const List<int> _denominations = [500, 100, 50, 20, 10, 5, 2, 1];

  Map<int, int> _calculateChange(int amount) {
    final Map<int, int> change = {};
    int remaining = amount;
    for (final denom in _denominations) {
      if (remaining >= denom) {
        change[denom] = remaining ~/ denom;
        remaining = remaining % denom;
      } else {
        change[denom] = 0;
      }
    }
    return change;
  }

  void _onDigitPressed(int digit) {
    setState(() {
      if (_amount < 1000000000) {
        _amount = _amount * 10 + digit;
      }
    });
  }

  void _onClearPressed() {
    setState(() {
      _amount = 0;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('VangtiChai'),
      ),
      body: LayoutBuilder(
        builder: (context, constraints) {
          final bool isTablet = AppSizes.isTablet(constraints.maxWidth);
          final bool isLandscape =
              constraints.maxWidth > constraints.maxHeight;
          final change = _calculateChange(_amount);

          if (isLandscape) {
            return _buildLandscapeLayout(change, isTablet);
          } else {
            return _buildPortraitLayout(change, isTablet);
          }
        },
      ),
    );
  }

  // ==================== PORTRAIT ====================
  Widget _buildPortraitLayout(Map<int, int> change, bool isTablet) {
    return Column(
      children: [
        _buildAmountDisplay(isTablet),
        Expanded(
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Expanded(
                flex: 4,
                child: _buildChangeTable(change, isTablet),
              ),
              Expanded(
                flex: 6,
                child: _buildKeypad(isTablet),
              ),
            ],
          ),
        ),
      ],
    );
  }

  // ==================== LANDSCAPE ====================
  Widget _buildLandscapeLayout(Map<int, int> change, bool isTablet) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Expanded(
          flex: 4,
          child: _buildChangeTable(change, isTablet),
        ),
        Expanded(
          flex: 6,
          child: Column(
            children: [
              _buildAmountDisplay(isTablet),
              Expanded(child: _buildKeypad(isTablet)),
            ],
          ),
        ),
      ],
    );
  }

  // ==================== AMOUNT DISPLAY ====================
  Widget _buildAmountDisplay(bool isTablet) {
    final fontSize = isTablet
        ? AppSizes.amountFontSizeTablet
        : AppSizes.amountFontSizePhone;
    final padding = isTablet
        ? AppSizes.amountPaddingTablet
        : AppSizes.amountPaddingPhone;

    return Container(
      width: double.infinity,
      padding: EdgeInsets.symmetric(vertical: padding * 0.6, horizontal: padding),
      decoration: BoxDecoration(
        color: Colors.grey.shade100,
        border: Border(
          bottom: BorderSide(color: Colors.grey.shade300, width: 1),
        ),
      ),
      child: FittedBox(
        fit: BoxFit.scaleDown,
        alignment: Alignment.center,
        child: Text(
          'Taka: $_amount',
          key: const Key('amount_display'),
          style: TextStyle(
            fontSize: fontSize,
            fontWeight: FontWeight.w400,
            color: Colors.black87,
          ),
        ),
      ),
    );
  }

  // ==================== CHANGE TABLE ====================
  Widget _buildChangeTable(Map<int, int> change, bool isTablet) {
    final cellFont = isTablet
        ? AppSizes.tableFontSizeTablet
        : AppSizes.tableFontSizePhone;
    final cellPad = isTablet
        ? AppSizes.tableCellPaddingTablet
        : AppSizes.tableCellPaddingPhone;
    final tablePad = isTablet
        ? AppSizes.tablePaddingTablet
        : AppSizes.tablePaddingPhone;

    return Container(
      decoration: BoxDecoration(
        border: Border(
          right: BorderSide(color: Colors.grey.shade300, width: 1),
        ),
      ),
      child: ListView.separated(
        padding: EdgeInsets.symmetric(vertical: cellPad, horizontal: tablePad),
        shrinkWrap: false,
        itemCount: _denominations.length,
        separatorBuilder: (context, index) => Divider(
          height: 1,
          color: Colors.grey.shade200,
        ),
        itemBuilder: (context, index) {
          final denom = _denominations[index];
          final count = change[denom] ?? 0;
          final hasValue = count > 0;

          return Padding(
            padding: EdgeInsets.symmetric(vertical: cellPad),
            child: Row(
              children: [
                Expanded(
                  child: Text(
                    '$denom:',
                    style: TextStyle(
                      fontSize: cellFont,
                      fontWeight: hasValue ? FontWeight.w600 : FontWeight.w400,
                      color: hasValue
                          ? const Color(0xFF00695C)
                          : Colors.black54,
                    ),
                  ),
                ),
                Text(
                  '$count',
                  style: TextStyle(
                    fontSize: cellFont,
                    fontWeight: hasValue ? FontWeight.w700 : FontWeight.w400,
                    color: hasValue
                        ? const Color(0xFF00695C)
                        : Colors.black54,
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }

  // ==================== NUMERIC KEYPAD ====================
  Widget _buildKeypad(bool isTablet) {
    final spacing = isTablet
        ? AppSizes.keypadSpacingTablet
        : AppSizes.keypadSpacingPhone;
    final btnFont = isTablet
        ? AppSizes.keypadButtonFontSizeTablet
        : AppSizes.keypadButtonFontSizePhone;
    final keypadPadding = isTablet
        ? AppSizes.keypadPaddingTablet
        : AppSizes.keypadPaddingPhone;

    // 4 rows × 3 cols
    final List<List<String>> keys = [
      ['1', '2', '3'],
      ['4', '5', '6'],
      ['7', '8', '9'],
      ['', '0', 'C'],
    ];

    return Padding(
      padding: EdgeInsets.all(keypadPadding),
      child: Column(
        children: keys.map((row) {
          return Expanded(
            child: Padding(
              padding: EdgeInsets.only(bottom: spacing),
              child: Row(
                children: row.asMap().entries.map((entry) {
                  final key = entry.value;
                  final colIndex = entry.key;
                  final leftPad = colIndex == 0 ? 0.0 : spacing;

                  if (key.isEmpty) {
                    return Expanded(
                      child: Padding(
                        padding: EdgeInsets.only(left: leftPad),
                        child: const SizedBox(),
                      ),
                    );
                  }

                  final bool isClear = key == 'C';

                  return Expanded(
                    child: Padding(
                      padding: EdgeInsets.only(left: leftPad),
                      child: SizedBox.expand(
                        child: ElevatedButton(
                          key: isClear
                              ? const Key('btn_clear')
                              : Key('btn_$key'),
                          onPressed: isClear
                              ? _onClearPressed
                              : () => _onDigitPressed(int.parse(key)),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: isClear
                                ? Colors.red.shade50
                                : Colors.white,
                            foregroundColor: isClear
                                ? Colors.red.shade700
                                : Colors.black87,
                            elevation: 1,
                            shadowColor: Colors.black26,
                            padding: EdgeInsets.zero,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(8),
                              side: BorderSide(
                                color: isClear
                                    ? Colors.red.shade200
                                    : Colors.grey.shade300,
                                width: 1,
                              ),
                            ),
                          ),
                          child: Center(
                            child: FittedBox(
                              fit: BoxFit.scaleDown,
                              child: Padding(
                                padding: const EdgeInsets.symmetric(
                                    horizontal: 4, vertical: 2),
                                child: Text(
                                  isClear ? 'CLEAR' : key,
                                  style: TextStyle(
                                    fontSize: isClear
                                        ? btnFont * 0.65
                                        : btnFont,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                  );
                }).toList(),
              ),
            ),
          );
        }).toList(),
      ),
    );
  }
}