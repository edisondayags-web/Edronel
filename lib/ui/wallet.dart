import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'theme.dart';

const _grad = LinearGradient(colors: [Color(0xFFFF5CA8), Color(0xFF7B2FF7)]);
const _gold = Color(0xFFFFC857);
const _red = Color(0xFFFF4D6A);
const _green = Color(0xFF3DDC97);

class Wallet {
  static final ValueNotifier<int> diamonds = ValueNotifier<int>(0);
  static final ValueNotifier<int> beans = ValueNotifier<int>(1000);
  static const int beansPerDiamond = 100;

  static void addDiamonds(int n) => diamonds.value += n;

  static bool convert(int d) {
    if (d <= 0 || d > diamonds.value) return false;
    diamonds.value -= d;
    beans.value += d * beansPerDiamond;
    return true;
  }

  static bool spendBeans(int n) {
    if (n <= 0 || n > beans.value) return false;
    beans.value -= n;
    return true;
  }
}

class Gift {
  final String name, emoji;
  final int price;
  const Gift(this.name, this.emoji, this.price);
}

const kGifts = [
  Gift('Rose', '🌹', 100),
  Gift('Teddy Bear', '🧸', 300),
  Gift('Ring', '💍', 1000),
  Gift('Sports Car', '🏎️', 5000),
  Gift('Crown', '👑', 10000),
];

String fmtNum(int n) {
  final s = n.toString();
  final b = StringBuffer();
  for (int i = 0; i < s.length; i++) {
    if (i > 0 && (s.length - i) % 3 == 0) b.write(',');
    b.write(s[i]);
  }
  return b.toString();
}

AppBar _bar(String title, {List<Widget>? actions}) => AppBar(
      backgroundColor: Colors.transparent,
      elevation: 0,
      title: Text(title,
          style: const TextStyle(
              fontWeight: FontWeight.w700, color: AppColors.text)),
      actions: actions,
    );

void _toast(BuildContext c, String msg) {
  final m = ScaffoldMessenger.of(c);
  m.hideCurrentSnackBar();
  m.showSnackBar(SnackBar(content: Text(msg)));
}

Widget _gradButton(String label, VoidCallback? onTap,
        {double h = 50, double fs = 16}) =>
    Opacity(
      opacity: onTap == null ? 0.4 : 1,
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          borderRadius: BorderRadius.circular(h / 2),
          onTap: onTap,
          child: Ink(
            height: h,
            decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(h / 2), gradient: _grad),
            child: Center(
              child: Text(label,
                  style: TextStyle(
                      fontSize: fs,
                      fontWeight: FontWeight.w700,
                      color: Colors.white)),
            ),
          ),
        ),
      ),
    );

// ======================= BUY DIAMONDS =======================

class _Pack {
  final int diamonds, price;
  final String note;
  final bool best;
  const _Pack(this.diamonds, this.price, this.note, this.best);
}

const _packs = [
  _Pack(50, 49, '', false),
  _Pack(100, 99, '', false),
  _Pack(500, 449, 'Save 10% • Most Popular', true),
  _Pack(1000, 899, 'Save 10%', false),
];

class BuyDiamondsScreen extends StatefulWidget {
  const BuyDiamondsScreen({super.key});
  @override
  State<BuyDiamondsScreen> createState() => _BuyDiamondsScreenState();
}

class _BuyDiamondsScreenState extends State<BuyDiamondsScreen> {
  static const _names = ['GCash', 'Maya', 'Card'];
  static const _icons = [
    Icons.account_balance_wallet_rounded,
    Icons.payments_rounded,
    Icons.credit_card_rounded,
  ];
  int _pay = 0;

  void _help() {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        backgroundColor: AppColors.bar,
        title: const Text('Diamonds',
            style: TextStyle(color: AppColors.text)),
        content: const Text(
            'Pwede mong i-convert ang Diamonds sa Beans (1 Diamond = 100 Beans). Beans ang pambili ng gifts.',
            style: TextStyle(color: AppColors.muted)),
        actions: [
          TextButton(
              onPressed: () => Navigator.pop(ctx), child: const Text('OK')),
        ],
      ),
    );
  }

  Future<void> _buy(_Pack p) async {
    final ok = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        backgroundColor: AppColors.bar,
        title: const Text('Confirm purchase',
            style: TextStyle(color: AppColors.text)),
        content: Text(
            'Buy ${fmtNum(p.diamonds)} Diamonds for ₱${p.price} via ${_names[_pay]}?\n\nTest mode: walang totoong bayad.',
            style: const TextStyle(color: AppColors.muted)),
        actions: [
          TextButton(
              onPressed: () => Navigator.pop(ctx, false),
              child: const Text('Cancel')),
          TextButton(
              onPressed: () => Navigator.pop(ctx, true),
              child: const Text('Buy',
                  style: TextStyle(
                      color: AppColors.pink, fontWeight: FontWeight.w700))),
        ],
      ),
    );
    if (ok != true || !mounted) return;
    Wallet.addDiamonds(p.diamonds);
    _toast(context, '+${fmtNum(p.diamonds)} Diamonds added');
  }

  Widget _packTile(_Pack p) => Padding(
        padding: const EdgeInsets.only(bottom: 12),
        child: Stack(clipBehavior: Clip.none, children: [
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: Colors.white.withValues(alpha: 0.07),
              borderRadius: BorderRadius.circular(18),
              border: Border.all(
                  color: p.best ? AppColors.pink : const Color(0x558B5CC4)),
            ),
            child: Row(children: [
              Container(
                width: 46,
                height: 46,
                decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(14),
                    border: Border.all(color: AppColors.pink)),
                child: const Icon(Icons.diamond_outlined,
                    color: AppColors.pink),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('${fmtNum(p.diamonds)} Diamonds',
                          style: const TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.w600,
                              color: AppColors.text)),
                      const SizedBox(height: 2),
                      Text('₱${p.price}',
                          style: const TextStyle(
                              fontSize: 17,
                              fontWeight: FontWeight.w800,
                              color: AppColors.pink)),
                      if (p.note.isNotEmpty)
                        Text(p.note,
                            style: const TextStyle(
                                fontSize: 11, color: AppColors.muted)),
                    ]),
              ),
              Material(
                color: Colors.transparent,
                child: InkWell(
                  borderRadius: BorderRadius.circular(12),
                  onTap: () => _buy(p),
                  child: Ink(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 24, vertical: 11),
                    decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(12),
                        gradient: _grad),
                    child: const Text('Buy',
                        style: TextStyle(
                            fontSize: 15,
                            fontWeight: FontWeight.w700,
                            color: Colors.white)),
                  ),
                ),
              ),
            ]),
          ),
          if (p.best)
            Positioned(
              top: -9,
              right: 96,
              child: Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(8),
                    gradient: _grad),
                child: const Text('BEST VALUE ★',
                    style: TextStyle(
                        fontSize: 10,
                        fontWeight: FontWeight.w800,
                        color: Colors.white)),
              ),
            ),
        ]),
      );

  Widget _method(int i) {
    final on = i == _pay;
    return Stack(clipBehavior: Clip.none, children: [
      Material(
        color: Colors.transparent,
        child: InkWell(
          borderRadius: BorderRadius.circular(16),
          onTap: () => setState(() => _pay = i),
          child: Ink(
            height: 84,
            decoration: BoxDecoration(
              color: Colors.white.withValues(alpha: 0.07),
              borderRadius: BorderRadius.circular(16),
              border: Border.all(
                  color: on ? AppColors.pink : const Color(0x558B5CC4),
                  width: on ? 2 : 1),
            ),
            child: Center(
              child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(_icons[i], size: 30, color: AppColors.pink),
                    const SizedBox(height: 6),
                    Text(_names[i],
                        style: const TextStyle(
                            fontSize: 13, color: AppColors.text)),
                  ]),
            ),
          ),
        ),
      ),
      if (on)
        Positioned(
          top: -6,
          right: -6,
          child: Container(
            width: 22,
            height: 22,
            decoration:
                const BoxDecoration(shape: BoxShape.circle, gradient: _grad),
            child: const Icon(Icons.check_rounded,
                size: 15, color: Colors.white),
          ),
        ),
    ]);
  }

  @override
  Widget build(BuildContext context) {
    return AppBackdrop(
      child: Scaffold(
        backgroundColor: Colors.transparent,
        appBar: _bar('Buy Diamonds', actions: [
          IconButton(
              icon: const Icon(Icons.help_outline_rounded,
                  color: AppColors.muted),
              onPressed: _help),
        ]),
        body: ListView(
          padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
          children: [
            Container(
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(18),
                color: const Color(0x44B620E0),
                border: Border.all(color: const Color(0x888B5CC4)),
              ),
              child: Row(children: [
                Container(
                  width: 44,
                  height: 44,
                  decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(color: AppColors.pink)),
                  child: const Icon(Icons.diamond_outlined,
                      color: AppColors.pink),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text('Balance',
                            style: TextStyle(
                                fontSize: 12, color: AppColors.muted)),
                        ValueListenableBuilder<int>(
                          valueListenable: Wallet.diamonds,
                          builder: (context, v, _) => Text(
                              '${fmtNum(v)} Diamonds',
                              style: const TextStyle(
                                  fontSize: 20,
                                  fontWeight: FontWeight.w700,
                                  color: AppColors.text)),
                        ),
                      ]),
                ),
                const Icon(Icons.auto_awesome_rounded,
                    color: AppColors.pink),
              ]),
            ),
            const SizedBox(height: 20),
            const Text('Diamond Packages',
                style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w700,
                    color: AppColors.text)),
            const SizedBox(height: 2),
            const Text('Purchase diamonds to send gifts & unlock features',
                style: TextStyle(fontSize: 12.5, color: AppColors.muted)),
            const SizedBox(height: 14),
            for (final p in _packs) _packTile(p),
            const SizedBox(height: 8),
            const Text('Payment Method',
                style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w700,
                    color: AppColors.text)),
            const SizedBox(height: 12),
            Row(children: [
              for (int i = 0; i < 3; i++)
                Expanded(
                  child: Padding(
                    padding: EdgeInsets.only(right: i < 2 ? 10 : 0),
                    child: _method(i),
                  ),
                ),
            ]),
          ],
        ),
      ),
    );
  }
}

// ======================= CONVERT =======================

class ConvertScreen extends StatefulWidget {
  const ConvertScreen({super.key});
  @override
  State<ConvertScreen> createState() => _ConvertScreenState();
}

class _ConvertScreenState extends State<ConvertScreen> {
  int _amt = 0;
  final _ctrl = TextEditingController(text: '0');

  @override
  void dispose() {
    _ctrl.dispose();
    super.dispose();
  }

  void _setAmt(int v) {
    final c = v.clamp(0, Wallet.diamonds.value).toInt();
    setState(() => _amt = c);
    _ctrl.text = '$c';
  }

  void _onText(String t) {
    final v = int.tryParse(t) ?? 0;
    final c = v.clamp(0, Wallet.diamonds.value).toInt();
    if (t.isNotEmpty && t != '$c') {
      _ctrl.value = TextEditingValue(
          text: '$c', selection: TextSelection.collapsed(offset: '$c'.length));
    }
    setState(() => _amt = c);
  }

  void _convert() {
    final amt = _amt;
    if (!Wallet.convert(amt)) return;
    _toast(context,
        'Converted! +${fmtNum(amt * Wallet.beansPerDiamond)} Beans');
    _setAmt(0);
  }

  Widget _mini(String title, int v, Color bg, Color fg, IconData icon) =>
      Expanded(
        child: Container(
          padding: const EdgeInsets.all(14),
          decoration:
              BoxDecoration(color: bg, borderRadius: BorderRadius.circular(18)),
          child: Row(children: [
            Expanded(
              child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(title,
                        style: TextStyle(
                            fontSize: 13,
                            fontWeight: FontWeight.w600,
                            color: fg)),
                    const SizedBox(height: 4),
                    Text(fmtNum(v),
                        style: const TextStyle(
                            fontSize: 22,
                            fontWeight: FontWeight.w700,
                            color: AppColors.text)),
                    Text('Available',
                        style: TextStyle(fontSize: 11, color: fg)),
                  ]),
            ),
            Icon(icon, color: fg, size: 28),
          ]),
        ),
      );

  OutlineInputBorder _border(Color c) => OutlineInputBorder(
      borderRadius: BorderRadius.circular(16),
      borderSide: BorderSide(color: c, width: 1.3));

  @override
  Widget build(BuildContext context) {
    return AppBackdrop(
      child: Scaffold(
        backgroundColor: Colors.transparent,
        appBar: _bar('Convert Diamonds to Beans'),
        body: ListenableBuilder(
          listenable: Listenable.merge([Wallet.diamonds, Wallet.beans]),
          builder: (context, _) {
            final max = Wallet.diamonds.value;
            final amt = _amt > max ? max : _amt;
            return ListView(
              padding: const EdgeInsets.fromLTRB(16, 4, 16, 24),
              children: [
                const Center(
                  child: Text('Exchange your Diamonds for Beans',
                      style: TextStyle(fontSize: 13, color: AppColors.muted)),
                ),
                const SizedBox(height: 14),
                Row(children: [
                  _mini('My Diamonds', max, const Color(0x44B620E0),
                      const Color(0xFFD9A6FF), Icons.diamond_outlined),
                  const SizedBox(width: 12),
                  _mini('My Beans', Wallet.beans.value,
                      const Color(0x44FFB020), _gold, Icons.circle_outlined),
                ]),
                const SizedBox(height: 18),
                Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(22),
                    border: Border.all(color: const Color(0x888B5CC4)),
                    color: Colors.white.withValues(alpha: 0.04),
                  ),
                  child: Column(children: [
                    const Text('1 Diamond = 100 Beans',
                        style: TextStyle(
                            fontSize: 15,
                            fontWeight: FontWeight.w700,
                            color: AppColors.text)),
                    const SizedBox(height: 16),
                    const Align(
                      alignment: Alignment.centerLeft,
                      child: Text('Convert Amount',
                          style: TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight.w600,
                              color: AppColors.text)),
                    ),
                    const SizedBox(height: 10),
                    TextField(
                      controller: _ctrl,
                      enabled: max > 0,
                      keyboardType: TextInputType.number,
                      inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                      onChanged: _onText,
                      cursorColor: AppColors.pink,
                      style: const TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.w700,
                          color: AppColors.text),
                      decoration: InputDecoration(
                        prefixIcon: const Icon(Icons.diamond_outlined,
                            color: AppColors.pink),
                        suffixText: 'Diamonds',
                        suffixStyle: const TextStyle(
                            fontSize: 14, color: AppColors.muted),
                        filled: true,
                        fillColor: Colors.white.withValues(alpha: 0.06),
                        border: _border(const Color(0xFF9B4DDB)),
                        enabledBorder: _border(const Color(0xFF9B4DDB)),
                        disabledBorder: _border(const Color(0x449B4DDB)),
                        focusedBorder: _border(AppColors.pink),
                      ),
                    ),
                    const SizedBox(height: 6),
                    Slider(
                      value: amt.toDouble(),
                      min: 0,
                      max: max > 0 ? max.toDouble() : 1,
                      divisions: max > 1 ? max : null,
                      activeColor: AppColors.pink,
                      inactiveColor: const Color(0x44FFFFFF),
                      onChanged: max > 0 ? (v) => _setAmt(v.round()) : null,
                    ),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 8),
                      child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            const Text('0',
                                style: TextStyle(
                                    fontSize: 12, color: AppColors.muted)),
                            Text(fmtNum(max ~/ 2),
                                style: const TextStyle(
                                    fontSize: 12, color: AppColors.muted)),
                            Text(fmtNum(max),
                                style: const TextStyle(
                                    fontSize: 12, color: AppColors.muted)),
                          ]),
                    ),
                    const SizedBox(height: 14),
                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.symmetric(vertical: 14),
                      decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(16),
                          color: const Color(0x558B5CC4)),
                      child: Column(children: [
                        const Text('You will receive',
                            style: TextStyle(
                                fontSize: 12, color: AppColors.text)),
                        const SizedBox(height: 4),
                        Text(
                            '${fmtNum(amt * Wallet.beansPerDiamond)} Beans',
                            style: const TextStyle(
                                fontSize: 24,
                                fontWeight: FontWeight.w800,
                                color: _gold)),
                      ]),
                    ),
                    const SizedBox(height: 8),
                    Text(
                        '~ ${fmtNum(amt)} Diamonds will be deducted from your balance',
                        textAlign: TextAlign.center,
                        style: const TextStyle(
                            fontSize: 11, color: AppColors.muted)),
                    const SizedBox(height: 14),
                    if (max == 0) ...[
                      const Text('Wala ka pang Diamonds. Bumili muna.',
                          style: TextStyle(fontSize: 13, color: _red)),
                      const SizedBox(height: 10),
                      SizedBox(
                        width: double.infinity,
                        child: _gradButton(
                            'Buy Diamonds',
                            () => Navigator.of(context).push(MaterialPageRoute(
                                builder: (_) => const BuyDiamondsScreen()))),
                      ),
                    ] else
                      SizedBox(
                        width: double.infinity,
                        child: _gradButton(
                            'Convert Now', amt > 0 ? _convert : null),
                      ),
                    const SizedBox(height: 10),
                    const Text(
                        'Conversion is instant. Rate: 1 Diamond = 100 Beans',
                        style:
                            TextStyle(fontSize: 11, color: AppColors.muted)),
                  ]),
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}

// ======================= GIFT SHOP =======================

class GiftShopScreen extends StatefulWidget {
  final String toName;
  final bool online;
  const GiftShopScreen({super.key, required this.toName, this.online = true});
  @override
  State<GiftShopScreen> createState() => _GiftShopScreenState();
}

class _GiftShopScreenState extends State<GiftShopScreen> {
  int _sel = 0;

  void _send(Gift g) {
    if (!Wallet.spendBeans(g.price)) return;
    Navigator.of(context).pop(g);
  }

  Widget _tile(int i) {
    final g = kGifts[i];
    final on = i == _sel;
    return Stack(clipBehavior: Clip.none, children: [
      Positioned.fill(
        child: Material(
          color: Colors.transparent,
          child: InkWell(
            borderRadius: BorderRadius.circular(18),
            onTap: () => setState(() => _sel = i),
            child: Ink(
              decoration: BoxDecoration(
                color: Colors.white.withValues(alpha: 0.07),
                borderRadius: BorderRadius.circular(18),
                border: Border.all(
                    color: on ? AppColors.pink : Colors.transparent,
                    width: 2),
              ),
              child: Center(
                child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(g.emoji, style: const TextStyle(fontSize: 42)),
                      const SizedBox(height: 6),
                      Text(g.name,
                          style: const TextStyle(
                              fontSize: 15,
                              fontWeight: FontWeight.w600,
                              color: AppColors.text)),
                      const SizedBox(height: 2),
                      Text('${fmtNum(g.price)} Beans',
                          style: const TextStyle(
                              fontSize: 12,
                              fontWeight: FontWeight.w600,
                              color: _gold)),
                    ]),
              ),
            ),
          ),
        ),
      ),
      if (on)
        Positioned(
          top: -6,
          right: -6,
          child: Container(
            width: 24,
            height: 24,
            decoration:
                const BoxDecoration(shape: BoxShape.circle, gradient: _grad),
            child: const Icon(Icons.check_rounded,
                size: 16, color: Colors.white),
          ),
        ),
    ]);
  }

  @override
  Widget build(BuildContext context) {
    final g = kGifts[_sel];
    return AppBackdrop(
      child: Scaffold(
        backgroundColor: Colors.transparent,
        appBar: _bar('Gift Shop'),
        body: ValueListenableBuilder<int>(
          valueListenable: Wallet.beans,
          builder: (context, beans, _) {
            final enough = beans >= g.price;
            return Column(children: [
              Expanded(
                child: ListView(
                  padding: const EdgeInsets.fromLTRB(16, 4, 16, 12),
                  children: [
                    Container(
                      padding: const EdgeInsets.all(14),
                      decoration: BoxDecoration(
                        color: Colors.white.withValues(alpha: 0.07),
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Column(children: [
                        Row(children: [
                          Container(
                            width: 60,
                            height: 60,
                            decoration: const BoxDecoration(
                                shape: BoxShape.circle, gradient: _grad),
                            child: Center(
                              child: Text(
                                  widget.toName.isEmpty
                                      ? '?'
                                      : widget.toName[0].toUpperCase(),
                                  style: const TextStyle(
                                      fontSize: 26,
                                      fontWeight: FontWeight.w700,
                                      color: Colors.white)),
                            ),
                          ),
                          const SizedBox(width: 14),
                          Expanded(
                            child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(widget.toName,
                                      style: const TextStyle(
                                          fontSize: 20,
                                          fontWeight: FontWeight.w700,
                                          color: AppColors.text)),
                                  if (widget.online)
                                    const Text('• Online now',
                                        style: TextStyle(
                                            fontSize: 13, color: _green)),
                                  Text('Now chatting with ${widget.toName}',
                                      style: const TextStyle(
                                          fontSize: 12,
                                          color: AppColors.muted)),
                                ]),
                          ),
                        ]),
                        const SizedBox(height: 12),
                        Container(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 14, vertical: 12),
                          decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(14),
                              color: const Color(0x44FFB020)),
                          child: Row(children: [
                            const Icon(Icons.circle_outlined,
                                color: _gold, size: 22),
                            const SizedBox(width: 8),
                            const Text('Your Balance:',
                                style: TextStyle(
                                    fontSize: 14, color: _gold)),
                            const Spacer(),
                            Text('${fmtNum(beans)} Beans',
                                style: const TextStyle(
                                    fontSize: 17,
                                    fontWeight: FontWeight.w800,
                                    color: _gold)),
                          ]),
                        ),
                        const SizedBox(height: 8),
                        const Text('Send a gift to show your interest',
                            style: TextStyle(
                                fontSize: 12, color: AppColors.muted)),
                      ]),
                    ),
                    const SizedBox(height: 18),
                    const Text('Choose a Gift',
                        style: TextStyle(
                            fontSize: 17,
                            fontWeight: FontWeight.w700,
                            color: AppColors.text)),
                    const SizedBox(height: 12),
                    GridView.count(
                      crossAxisCount: 2,
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      mainAxisSpacing: 12,
                      crossAxisSpacing: 12,
                      childAspectRatio: 1.2,
                      children: [for (int i = 0; i < kGifts.length; i++) _tile(i)],
                    ),
                  ],
                ),
              ),
              SafeArea(
                top: false,
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(16, 4, 16, 12),
                  child: Column(mainAxisSize: MainAxisSize.min, children: [
                    SizedBox(
                      width: double.infinity,
                      child: _gradButton(
                          'Send ${g.emoji} ${g.name} to ${widget.toName}',
                          enough ? () => _send(g) : null),
                    ),
                    const SizedBox(height: 6),
                    if (enough)
                      const Text('You have enough Beans to send this gift',
                          style: TextStyle(
                              fontSize: 12, color: AppColors.muted))
                    else
                      Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            const Text('Kulang ang Beans.',
                                style:
                                    TextStyle(fontSize: 12, color: _red)),
                            TextButton(
                              onPressed: () => Navigator.of(context).push(
                                  MaterialPageRoute(
                                      builder: (_) => const ConvertScreen())),
                              child: const Text('Convert Diamonds',
                                  style: TextStyle(
                                      fontSize: 12, color: AppColors.pink)),
                            ),
                          ]),
                  ]),
                ),
              ),
            ]);
          },
        ),
      ),
    );
  }
}
