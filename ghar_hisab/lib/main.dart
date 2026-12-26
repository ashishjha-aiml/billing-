import 'package:flutter/material.dart';

void main() => runApp(const GharHisabApp());

const _primary = Color(0xFF24354B);
const _surface = Color(0xFFF8F9FA);
const _outline = Color(0xFFE5E7EB);
const _success = Color(0xFF24845A);
class GharHisabApp extends StatelessWidget {
  const GharHisabApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'घर हिसाब',
      theme: ThemeData(
        useMaterial3: true,
        scaffoldBackgroundColor: _surface,
        colorScheme: ColorScheme.fromSeed(seedColor: _primary, primary: _primary, surface: _surface),
        appBarTheme: const AppBarTheme(
          backgroundColor: _surface,
          foregroundColor: Color(0xFF191C1D),
          elevation: 0,
          surfaceTintColor: Colors.transparent,
        ),
      ),
      home: const MainShell(),
    );
  }
}

class MainShell extends StatefulWidget {
  const MainShell({super.key});

  @override
  State<MainShell> createState() => _MainShellState();
}

class _MainShellState extends State<MainShell> {
  int _index = 0;

  @override
  Widget build(BuildContext context) {
    final pages = const [DashboardPage(), BillsPage(), PaymentsPage(), SettingsPage()];
    return Scaffold(
      body: SafeArea(top: false, child: pages[_index]),
      bottomNavigationBar: NavigationBar(
        selectedIndex: _index,
        onDestinationSelected: (value) => setState(() => _index = value),
        backgroundColor: Colors.white,
        indicatorColor: const Color(0xFFEAF1FF),
        destinations: const [
          NavigationDestination(icon: Icon(Icons.home_outlined), selectedIcon: Icon(Icons.home), label: 'गृहपृष्ठ'),
          NavigationDestination(icon: Icon(Icons.receipt_long_outlined), selectedIcon: Icon(Icons.receipt_long), label: 'बिलहरू'),
          NavigationDestination(icon: Icon(Icons.payments_outlined), selectedIcon: Icon(Icons.payments), label: 'भुक्तानी'),
          NavigationDestination(icon: Icon(Icons.settings_outlined), selectedIcon: Icon(Icons.settings), label: 'सेटिङ'),
        ],
      ),
    );
  }
}

class AppHeader extends StatelessWidget {
  final IconData icon;
  final String title;
  final String subtitle;
  final Widget? trailing;

  const AppHeader({super.key, required this.icon, required this.title, required this.subtitle, this.trailing});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.only(
        left: 16,
        right: 16,
        top: MediaQuery.paddingOf(context).top + 12,
        bottom: 12,
      ),
      decoration: const BoxDecoration(
        color: _surface,
        border: Border(bottom: BorderSide(color: _outline)),
      ),
      child: Row(children: [
        Container(
          width: 36,
          height: 36,
          decoration: BoxDecoration(color: _primary, borderRadius: BorderRadius.circular(10)),
          child: Icon(icon, color: Colors.white, size: 20),
        ),
        const SizedBox(width: 8),
        Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text(title, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w700)),
          Text(subtitle, style: const TextStyle(fontSize: 12, color: Color(0xFF475569))),
        ])),
        if (trailing != null) trailing!,
      ]),
    );
  }
}

class DashboardPage extends StatelessWidget {
  const DashboardPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(children: [
      AppHeader(
        icon: Icons.home,
        title: 'घर हिसाब',
        subtitle: 'मंसिर २०८३ • कोठा नं. १०२',
        trailing: Container(
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
          decoration: BoxDecoration(color: const Color(0xFFE6F4ED), borderRadius: BorderRadius.circular(999)),
          child: const Row(mainAxisSize: MainAxisSize.min, children: [
            Icon(Icons.circle, size: 8, color: _success),
            SizedBox(width: 5),
            Text('अफलाइन', style: TextStyle(fontSize: 12, color: Color(0xFF134D34), fontWeight: FontWeight.w600)),
          ]),
        ),
      ),
      Expanded(
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: _primary,
                borderRadius: BorderRadius.circular(16),
                boxShadow: const [BoxShadow(color: Color(0x14000000), blurRadius: 2, offset: Offset(0, 1))],
              ),
              child: const Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
                  Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                    Text('कुल तिर्न बाँकी रकम', style: TextStyle(fontSize: 12, color: Color(0xFFEAF1FF))),
                    SizedBox(height: 4),
                    Text('NPR १,४००', style: TextStyle(fontSize: 28, fontWeight: FontWeight.w700, color: Colors.white)),
                  ]),
                  StatusBadge(text: 'आंशिक भुक्तानी', warning: true),
                ]),
                SizedBox(height: 12),
                Divider(color: Color(0x33FFFFFF)),
                SizedBox(height: 8),
                Text('मंसिर २०८३ को बिल स्थिति', style: TextStyle(fontSize: 12, color: Color(0xFFEAF1FF))),
                Text('कुल NPR ६,४०० मध्ये ५,००० प्राप्त', style: TextStyle(fontSize: 13, color: Colors.white)),
              ]),
            ),
            const SizedBox(height: 16),
            FilledButton.icon(
              onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const CreateBillPage())),
              icon: const Icon(Icons.note_add),
              label: const Text('नयाँ बिल बनाउनुहोस्'),
              style: FilledButton.styleFrom(
                minimumSize: const Size.fromHeight(48),
                backgroundColor: _primary,
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
              ),
            ),
            const SizedBox(height: 20),
            const Text('मंसिर २०८३ को विवरण', style: TextStyle(fontSize: 15, fontWeight: FontWeight.w700)),
            const SizedBox(height: 8),
            GridView.count(
              crossAxisCount: 2,
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              crossAxisSpacing: 12,
              mainAxisSpacing: 12,
              childAspectRatio: 1.45,
              children: const [
                SummaryTile(icon: Icons.bed, label: 'कोठा भाडा', value: 'NPR ४,५००'),
                SummaryTile(icon: Icons.water_drop, label: 'पानी शुल्क', value: 'NPR २००'),
                SummaryTile(icon: Icons.bolt, label: 'बिजुली शुल्क', value: 'NPR १,२००', caption: '८० युनिट × NPR १५'),
                SummaryTile(icon: Icons.account_balance_wallet, label: 'कुल बाँकी रकम', value: 'NPR १,४००', caption: 'अघिल्लो ५०० समेत'),
              ],
            ),
            const SizedBox(height: 20),
            const Text('हालैका गतिविधिहरू', style: TextStyle(fontSize: 15, fontWeight: FontWeight.w700)),
            const SizedBox(height: 8),
            Container(
              decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(12), border: Border.all(color: _outline)),
              child: const Column(children: [
                ActivityRow(icon: Icons.receipt, title: 'मंसिर २०८३ को बिल तयार', subtitle: 'आज, ०५ मंसिर'),
                Divider(height: 1),
                ActivityRow(icon: Icons.payments, title: 'NPR ३,००० भुक्तानी प्राप्त', subtitle: '३० कार्तिक २०८३'),
              ]),
            ),
          ],
        ),
      ),
    ]);
  }
}

class StatusBadge extends StatelessWidget {
  final String text;
  final bool warning;
  const StatusBadge({super.key, required this.text, this.warning = false});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 5),
      decoration: BoxDecoration(
        color: warning ? const Color(0xFFFEF3DC) : const Color(0xFFE6F4ED),
        borderRadius: BorderRadius.circular(999),
      ),
      child: Text(
        text,
        style: TextStyle(fontSize: 12, color: warning ? const Color(0xFF584320) : const Color(0xFF134D34), fontWeight: FontWeight.w600),
      ),
    );
  }
}

class SummaryTile extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;
  final String? caption;
  const SummaryTile({super.key, required this.icon, required this.label, required this.value, this.caption});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(12), border: Border.all(color: _outline)),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
        Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
          Text(label, style: const TextStyle(fontSize: 12, color: Color(0xFF475569))),
          Icon(icon, size: 17, color: const Color(0xFF64748B)),
        ]),
        Text(value, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w700)),
        if (caption != null) Text(caption!, style: const TextStyle(fontSize: 11, color: Color(0xFF64748B))),
      ]),
    );
  }
}

class ActivityRow extends StatelessWidget {
  final IconData icon;
  final String title;
  final String subtitle;
  const ActivityRow({super.key, required this.icon, required this.title, required this.subtitle});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(12),
      child: Row(children: [
        Container(
          width: 40,
          height: 40,
          decoration: BoxDecoration(color: const Color(0xFFEAF1FF), borderRadius: BorderRadius.circular(999)),
          child: Icon(icon, size: 19, color: _primary),
        ),
        const SizedBox(width: 12),
        Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text(title, style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w600)),
          Text(subtitle, style: const TextStyle(fontSize: 12, color: Color(0xFF64748B))),
        ])),
        const Icon(Icons.chevron_right, size: 18, color: Color(0xFF64748B)),
      ]),
    );
  }
}

class BillsPage extends StatefulWidget {
  const BillsPage({super.key});

  @override
  State<BillsPage> createState() => _BillsPageState();
}

class _BillsPageState extends State<BillsPage> {
  String query = '';
  String filter = 'all';

  @override
  Widget build(BuildContext context) {
    final bills = [
      {'month': 'मंसिर २०८३', 'status': 'unpaid', 'total': 'NPR ६,४००', 'paid': 'NPR ५,०००', 'due': 'NPR १,४००', 'meter': '२,३८० → २,४६०'},
      {'month': 'कार्तिक २०८३', 'status': 'paid', 'total': 'NPR ६,३००', 'paid': 'NPR ६,३००', 'due': 'NPR ०', 'meter': '२,२९० → २,३८०'},
      {'month': 'असोज २०८३', 'status': 'paid', 'total': 'NPR ६,१००', 'paid': 'NPR ६,१००', 'due': 'NPR ०', 'meter': '२,१९० → २,२९०'},
    ].where((bill) =>
        bill['month']!.contains(query) &&
        (filter == 'all' || bill['status'] == filter)).toList();

    return Column(children: [
      AppHeader(
        icon: Icons.receipt_long,
        title: 'बिलहरू',
        subtitle: 'मासिक भाडा र मिटर इतिहास',
        trailing: FilledButton.icon(
          onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const CreateBillPage())),
          icon: const Icon(Icons.add, size: 16),
          label: const Text('नयाँ बिल'),
          style: FilledButton.styleFrom(backgroundColor: _primary, padding: const EdgeInsets.symmetric(horizontal: 10)),
        ),
      ),
      Expanded(
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            TextField(
              onChanged: (value) => setState(() => query = value),
              decoration: InputDecoration(
                hintText: 'महिना वा वर्ष खोज्नुहोस्',
                prefixIcon: const Icon(Icons.search, size: 20),
                filled: true,
                fillColor: Colors.white,
                border: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: const BorderSide(color: _outline)),
                enabledBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: const BorderSide(color: _outline)),
              ),
            ),
            const SizedBox(height: 10),
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(children: [
                FilterChip(label: const Text('सबै'), selected: filter == 'all', onSelected: (_) => setState(() => filter = 'all')),
                const SizedBox(width: 8),
                FilterChip(label: const Text('बाँकी / आंशिक'), selected: filter == 'unpaid', onSelected: (_) => setState(() => filter = 'unpaid')),
                const SizedBox(width: 8),
                FilterChip(label: const Text('भुक्तानी भयो'), selected: filter == 'paid', onSelected: (_) => setState(() => filter = 'paid')),
              ]),
            ),
            const SizedBox(height: 12),
            ...bills.map((bill) => Padding(
                  padding: const EdgeInsets.only(bottom: 12),
                  child: BillCard(
                    month: bill['month']!,
                    status: bill['status']!,
                    total: bill['total']!,
                    paid: bill['paid']!,
                    due: bill['due']!,
                    meter: bill['meter']!,
                  ),
                )),
          ],
        ),
      ),
    ]);
  }
}

class BillCard extends StatelessWidget {
  final String month, status, total, paid, due, meter;
  const BillCard({
    super.key,
    required this.month,
    required this.status,
    required this.total,
    required this.paid,
    required this.due,
    required this.meter,
  });

  @override
  Widget build(BuildContext context) {
    final partial = status == 'unpaid';
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(12), border: Border.all(color: _outline)),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
          Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text(month, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w700)),
            Text('मिटर: $meter', style: const TextStyle(fontSize: 12, color: Color(0xFF64748B))),
          ])),
          StatusBadge(text: partial ? 'आंशिक भुक्तानी' : 'भुक्तानी भयो', warning: partial),
        ]),
        const SizedBox(height: 12),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 12),
          decoration: BoxDecoration(color: _surface, borderRadius: BorderRadius.circular(8), border: Border.all(color: _outline)),
          child: Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
            BillAmount(label: 'कुल जम्मा', value: total),
            BillAmount(label: 'प्राप्त', value: paid),
            BillAmount(label: 'बाँकी', value: due, alignRight: true),
          ]),
        ),
        const SizedBox(height: 10),
        SizedBox(
          width: double.infinity,
          child: OutlinedButton(
            onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (_) => BillPreviewPage(month: month))),
            style: OutlinedButton.styleFrom(foregroundColor: _primary, backgroundColor: const Color(0xFFEAF1FF), side: BorderSide.none),
            child: const Text('बिल हेर्नुहोस्'),
          ),
        ),
      ]),
    );
  }
}

class BillAmount extends StatelessWidget {
  final String label, value;
  final bool alignRight;
  const BillAmount({super.key, required this.label, required this.value, this.alignRight = false});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: alignRight ? CrossAxisAlignment.end : CrossAxisAlignment.start,
      children: [
        Text(label, style: const TextStyle(fontSize: 12, color: Color(0xFF64748B))),
        Text(value, style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w700)),
      ],
    );
  }
}

class CreateBillPage extends StatefulWidget {
  const CreateBillPage({super.key});

  @override
  State<CreateBillPage> createState() => _CreateBillPageState();
}

class _CreateBillPageState extends State<CreateBillPage> {
  int rent = 4500;
  int water = 200;
  int previousMeter = 2380;
  int currentMeter = 2460;
  int rate = 15;

  int get units => currentMeter - previousMeter;
  int get electricity => units * rate;
  int get total => rent + water + electricity;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(icon: const Icon(Icons.arrow_back), onPressed: () => Navigator.pop(context)),
        title: const Text('नयाँ बिल बनाउनुहोस्', style: TextStyle(fontSize: 18, fontWeight: FontWeight.w700)),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          const Text('बिल मिति', style: TextStyle(fontSize: 13, fontWeight: FontWeight.w600)),
          const SizedBox(height: 6),
          TextField(decoration: billInputDecoration('मंसिर २०८३'), controller: TextEditingController(text: 'मंसिर २०८३')),
          const SizedBox(height: 14),
          Row(children: [
            Expanded(child: NumberField(label: 'अघिल्लो मिटर', value: previousMeter, onChanged: (v) => setState(() => previousMeter = v))),
            const SizedBox(width: 10),
            Expanded(child: NumberField(label: 'हालको मिटर', value: currentMeter, onChanged: (v) => setState(() => currentMeter = v))),
          ]),
          const SizedBox(height: 14),
          Row(children: [
            Expanded(child: NumberField(label: 'कोठा भाडा', value: rent, onChanged: (v) => setState(() => rent = v))),
            const SizedBox(width: 10),
            Expanded(child: NumberField(label: 'पानी शुल्क', value: water, onChanged: (v) => setState(() => water = v))),
          ]),
          const SizedBox(height: 14),
          NumberField(label: 'युनिटप्रति दर', value: rate, onChanged: (v) => setState(() => rate = v)),
          const SizedBox(height: 18),
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(12), border: Border.all(color: _outline)),
            child: Column(children: [
              SummaryRow(label: 'बिजुली युनिट', value: '$units युनिट'),
              SummaryRow(label: 'बिजुली शुल्क', value: 'NPR $electricity'),
              const Divider(),
              SummaryRow(label: 'कुल रकम', value: 'NPR $total', bold: true),
            ]),
          ),
          const SizedBox(height: 16),
          FilledButton(
            onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (_) => BillPreviewPage(month: 'मंसिर २०८३'))),
            style: FilledButton.styleFrom(minimumSize: const Size.fromHeight(48), backgroundColor: _primary),
            child: const Text('बिल तयार गर्नुहोस्'),
          ),
        ],
      ),
    );
  }
}

InputDecoration billInputDecoration(String hint) {
  return InputDecoration(
    hintText: hint,
    filled: true,
    fillColor: Colors.white,
    border: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: const BorderSide(color: _outline)),
    enabledBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: const BorderSide(color: _outline)),
  );
}

class NumberField extends StatelessWidget {
  final String label;
  final int value;
  final ValueChanged<int> onChanged;
  const NumberField({super.key, required this.label, required this.value, required this.onChanged});

  @override
  Widget build(BuildContext context) {
    return Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      Text(label, style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w600)),
      const SizedBox(height: 6),
      TextField(
        controller: TextEditingController(text: '$value'),
        keyboardType: TextInputType.number,
        onChanged: (text) => onChanged(int.tryParse(text) ?? 0),
        decoration: billInputDecoration(''),
      ),
    ]);
  }
}

class SummaryRow extends StatelessWidget {
  final String label, value;
  final bool bold;
  const SummaryRow({super.key, required this.label, required this.value, this.bold = false});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 5),
      child: Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
        Text(label, style: TextStyle(fontSize: bold ? 16 : 14, fontWeight: bold ? FontWeight.w700 : FontWeight.w400)),
        Text(value, style: TextStyle(fontSize: bold ? 16 : 14, fontWeight: bold ? FontWeight.w700 : FontWeight.w600)),
      ]),
    );
  }
}

class BillPreviewPage extends StatelessWidget {
  final String month;
  const BillPreviewPage({super.key, required this.month});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(icon: const Icon(Icons.arrow_back), onPressed: () => Navigator.pop(context)),
        title: const Text('बिल विवरण'),
      ),
      body: ListView(padding: const EdgeInsets.all(16), children: [
        Container(
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(12), border: Border.all(color: _outline)),
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            const Center(child: Text('घर हिसाब', style: TextStyle(fontSize: 22, fontWeight: FontWeight.w700))),
            const Center(child: Text('कोठा नं. १०२ • श्री रमेश शर्मा')),
            const SizedBox(height: 16),
            SummaryRow(label: 'बिल महिना', value: month),
            const SummaryRow(label: 'मिटर', value: '२,३८० → २,४६०'),
            const SummaryRow(label: 'बिजुली युनिट', value: '८० युनिट'),
            const Divider(),
            const SummaryRow(label: 'कोठा भाडा', value: 'NPR ४,५००'),
            const SummaryRow(label: 'पानी शुल्क', value: 'NPR २००'),
            const SummaryRow(label: 'बिजुली शुल्क', value: 'NPR १,२००'),
            const Divider(),
            const SummaryRow(label: 'कुल रकम', value: 'NPR ६,४००', bold: true),
            const SummaryRow(label: 'प्राप्त रकम', value: 'NPR ५,०००'),
            const SummaryRow(label: 'बाँकी रकम', value: 'NPR १,४००', bold: true),
          ]),
        ),
        const SizedBox(height: 12),
        OutlinedButton.icon(onPressed: () {}, icon: const Icon(Icons.share), label: const Text('बिल साझा गर्नुहोस्')),
        const SizedBox(height: 8),
        FilledButton.icon(
          onPressed: () {},
          icon: const Icon(Icons.print),
          label: const Text('PDF / प्रिन्ट'),
          style: FilledButton.styleFrom(minimumSize: const Size.fromHeight(48), backgroundColor: _primary),
        ),
      ]),
    );
  }
}

class PaymentsPage extends StatelessWidget {
  const PaymentsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(children: [
      const AppHeader(icon: Icons.payments, title: 'भुक्तानी', subtitle: 'भुक्तानी इतिहास र बाँकी रकम'),
      Expanded(
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(color: _primary, borderRadius: BorderRadius.circular(16)),
              child: const Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Text('कुल बाँकी रकम', style: TextStyle(fontSize: 12, color: Color(0xFFEAF1FF))),
                SizedBox(height: 4),
                Text('NPR १,४००', style: TextStyle(fontSize: 28, fontWeight: FontWeight.w700, color: Colors.white)),
                SizedBox(height: 8),
                Text('मंसिर २०८३', style: TextStyle(fontSize: 13, color: Colors.white)),
              ]),
            ),
            const SizedBox(height: 16),
            FilledButton.icon(
              onPressed: () => _showPaymentDialog(context),
              icon: const Icon(Icons.add),
              label: const Text('भुक्तानी थप्नुहोस्'),
              style: FilledButton.styleFrom(minimumSize: const Size.fromHeight(48), backgroundColor: _primary),
            ),
            const SizedBox(height: 20),
            const Text('भुक्तानी इतिहास', style: TextStyle(fontSize: 15, fontWeight: FontWeight.w700)),
            const SizedBox(height: 8),
            Container(
              decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(12), border: Border.all(color: _outline)),
              child: const Column(children: [
                PaymentRow(date: '३० कार्तिक २०८३', amount: 'NPR ३,०००', method: 'नगद'),
                Divider(height: 1),
                PaymentRow(date: '२५ कार्तिक २०८३', amount: 'NPR २,०००', method: 'नगद'),
              ]),
            ),
          ],
        ),
      ),
    ]);
  }

  void _showPaymentDialog(BuildContext context) {
    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      builder: (context) => Padding(
        padding: EdgeInsets.only(
          left: 16,
          right: 16,
          top: 20,
          bottom: MediaQuery.viewInsetsOf(context).bottom + 20,
        ),
        child: Column(mainAxisSize: MainAxisSize.min, crossAxisAlignment: CrossAxisAlignment.start, children: [
          const Text('भुक्तानी थप्नुहोस्', style: TextStyle(fontSize: 18, fontWeight: FontWeight.w700)),
          const SizedBox(height: 16),
          TextField(keyboardType: TextInputType.number, decoration: billInputDecoration('रकम')),
          const SizedBox(height: 12),
          DropdownButtonFormField<String>(
            initialValue: 'नगद',
            decoration: billInputDecoration('भुक्तानी माध्यम'),
            items: const [
              DropdownMenuItem(value: 'नगद', child: Text('नगद')),
              DropdownMenuItem(value: 'बैंक', child: Text('बैंक')),
            ],
            onChanged: (_) {},
          ),
          const SizedBox(height: 16),
          FilledButton(
            onPressed: () => Navigator.pop(context),
            style: FilledButton.styleFrom(minimumSize: const Size.fromHeight(48), backgroundColor: _primary),
            child: const Text('सुरक्षित गर्नुहोस्'),
          ),
        ]),
      ),
    );
  }
}

class PaymentRow extends StatelessWidget {
  final String date, amount, method;
  const PaymentRow({super.key, required this.date, required this.amount, required this.method});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(14),
      child: Row(children: [
        Container(
          width: 40,
          height: 40,
          decoration: BoxDecoration(color: const Color(0xFFE6F4ED), borderRadius: BorderRadius.circular(999)),
          child: const Icon(Icons.check, color: _success),
        ),
        const SizedBox(width: 12),
        Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text(amount, style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w700)),
          Text('$date • $method', style: const TextStyle(fontSize: 12, color: Color(0xFF64748B))),
        ])),
      ]),
    );
  }
}

class SettingsPage extends StatefulWidget {
  const SettingsPage({super.key});

  @override
  State<SettingsPage> createState() => _SettingsPageState();
}

class _SettingsPageState extends State<SettingsPage> {
  bool offlineMode = true;
  bool nepaliNumerals = true;

  @override
  Widget build(BuildContext context) {
    return Column(children: [
      const AppHeader(icon: Icons.settings, title: 'सेटिङ', subtitle: 'भाडादारको जानकारी र प्राथमिकता'),
      Expanded(
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            const Text('मालिकको जानकारी', style: TextStyle(fontSize: 15, fontWeight: FontWeight.w700)),
            const SizedBox(height: 8),
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(12), border: Border.all(color: _outline)),
              child: const Column(children: [
                SettingsField(label: 'नाम', value: 'श्री रमेश शर्मा'),
                Divider(),
                SettingsField(label: 'फोन नम्बर', value: '९८१०००००००'),
                Divider(),
                SettingsField(label: 'ठेगाना', value: 'काठमाडौं'),
              ]),
            ),
            const SizedBox(height: 20),
            const Text('एप प्राथमिकता', style: TextStyle(fontSize: 15, fontWeight: FontWeight.w700)),
            const SizedBox(height: 8),
            Container(
              decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(12), border: Border.all(color: _outline)),
              child: Column(children: [
                SwitchListTile(
                  secondary: const Icon(Icons.offline_bolt),
                  title: const Text('अफलाइन मोड'),
                  subtitle: const Text('डाटा फोनमा सुरक्षित रहन्छ'),
                  value: offlineMode,
                  onChanged: (value) => setState(() => offlineMode = value),
                ),
                const Divider(height: 1),
                SwitchListTile(
                  secondary: const Icon(Icons.translate),
                  title: const Text('नेपाली अंक'),
                  subtitle: const Text('रकम नेपाली अंकमा देखाउने'),
                  value: nepaliNumerals,
                  onChanged: (value) => setState(() => nepaliNumerals = value),
                ),
              ]),
            ),
            const SizedBox(height: 16),
            OutlinedButton.icon(
              onPressed: () {},
              icon: const Icon(Icons.backup),
              label: const Text('डाटा ब्याकअप गर्नुहोस्'),
            ),
          ],
        ),
      ),
    ]);
  }
}

class SettingsField extends StatelessWidget {
  final String label, value;
  const SettingsField({super.key, required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
        Text(label, style: const TextStyle(fontSize: 13, color: Color(0xFF64748B))),
        Text(value, style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w600)),
      ]),
    );
  }
}
