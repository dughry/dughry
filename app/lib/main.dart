import 'package:flutter/material.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const DughryApp());
}

class DughryColors {
  static const navy = Color(0xFF102B4E);
  static const blue = Color(0xFF1D4777);
  static const silver = Color(0xFFC4CCD5);
  static const background = Color(0xFFF4F6F9);
  static const text = Color(0xFF182536);
  static const muted = Color(0xFF718096);
  static const green = Color(0xFF16834A);
}

class DughryCategory {
  const DughryCategory(this.title, this.icon);
  final String title;
  final IconData icon;
}

const dughryCategories = <DughryCategory>[
  DughryCategory('مطاعم', Icons.restaurant_rounded),
  DughryCategory('ملابس', Icons.checkroom_rounded),
  DughryCategory('عمال فنيين', Icons.handyman_rounded),
  DughryCategory('أجهزة كهربائية', Icons.electrical_services_rounded),
  DughryCategory('قطع غيار', Icons.settings_rounded),
  DughryCategory('حجز دكتور', Icons.medical_services_rounded),
  DughryCategory('فنادق', Icons.hotel_rounded),
  DughryCategory('أدوات منزلية', Icons.chair_alt_rounded),
  DughryCategory('مواصلات', Icons.directions_car_rounded),
  DughryCategory('سوق دوجري المفتوح', Icons.storefront_rounded),
];

const governorates = <String>[
  'القاهرة', 'الجيزة', 'الإسكندرية', 'القليوبية', 'الشرقية',
  'الدقهلية', 'الغربية', 'المنوفية', 'البحيرة', 'كفر الشيخ',
  'دمياط', 'بورسعيد', 'الإسماعيلية', 'السويس', 'شمال سيناء',
  'جنوب سيناء', 'الوادي الجديد', 'مطروح', 'الفيوم', 'بني سويف',
  'المنيا', 'أسيوط', 'سوهاج', 'قنا', 'الأقصر', 'أسوان', 'البحر الأحمر',
];

class DughryApp extends StatelessWidget {
  const DughryApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'دوجري | DUGHRY',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        scaffoldBackgroundColor: DughryColors.background,
        colorScheme: ColorScheme.fromSeed(
          seedColor: DughryColors.navy,
          primary: DughryColors.navy,
          secondary: DughryColors.silver,
          surface: Colors.white,
        ),
        fontFamily: 'Roboto',
        appBarTheme: const AppBarTheme(
          backgroundColor: DughryColors.navy,
          foregroundColor: Colors.white,
          centerTitle: true,
          elevation: 0,
        ),
      ),
      home: const DughryShell(),
    );
  }
}

class DughryShell extends StatefulWidget {
  const DughryShell({super.key});

  @override
  State<DughryShell> createState() => _DughryShellState();
}

class _DughryShellState extends State<DughryShell> {
  int _tab = 0;
  String _governorate = 'كل المحافظات';
  String? _selectedCategory;
  final List<String> _cart = [];

  void _openCategory(String name) {
    setState(() {
      _selectedCategory = name;
      _tab = 1;
    });
  }

  void _openGovernorates() {
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (_) => GovernoratesPage(
          selected: _governorate,
          onSelected: (value) {
            setState(() => _governorate = value);
            Navigator.of(context).pop();
          },
        ),
      ),
    );
  }

  void _addToCart(String item) {
    setState(() => _cart.add(item));
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('تمت الإضافة إلى السلة')),
    );
  }

  @override
  Widget build(BuildContext context) {
    final pages = <Widget>[
      HomePage(
        governorate: _governorate,
        onLocationTap: _openGovernorates,
        onCategoryTap: _openCategory,
      ),
      CategoriesPage(
        selectedCategory: _selectedCategory,
        onCategoryTap: (value) => setState(() => _selectedCategory = value.isEmpty ? null : value),
      ),
      const OrdersPage(),
      CartPage(items: _cart, onRemove: (i) => setState(() => _cart.removeAt(i))),
      AccountPage(
        governorate: _governorate,
        onLocationTap: _openGovernorates,
      ),
    ];

    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        body: IndexedStack(index: _tab, children: pages),
        bottomNavigationBar: NavigationBar(
          selectedIndex: _tab,
          onDestinationSelected: (index) => setState(() => _tab = index),
          backgroundColor: Colors.white,
          indicatorColor: DughryColors.silver.withValues(alpha: .35),
          destinations: [
            const NavigationDestination(
              icon: Icon(Icons.home_outlined),
              selectedIcon: Icon(Icons.home_rounded),
              label: 'الرئيسية',
            ),
            const NavigationDestination(
              icon: Icon(Icons.grid_view_rounded),
              label: 'الأقسام',
            ),
            const NavigationDestination(
              icon: Icon(Icons.receipt_long_outlined),
              label: 'طلباتي',
            ),
            NavigationDestination(
              icon: Badge(
                isLabelVisible: _cart.isNotEmpty,
                label: Text('${_cart.length}'),
                child: const Icon(Icons.shopping_cart_outlined),
              ),
              label: 'السلة',
            ),
            const NavigationDestination(
              icon: Icon(Icons.person_outline_rounded),
              label: 'حسابي',
            ),
          ],
        ),
      ),
    );
  }
}

class HomePage extends StatelessWidget {
  const HomePage({
    super.key,
    required this.governorate,
    required this.onLocationTap,
    required this.onCategoryTap,
  });

  final String governorate;
  final VoidCallback onLocationTap;
  final ValueChanged<String> onCategoryTap;

  @override
  Widget build(BuildContext context) {
    return CustomScrollView(
      slivers: [
        SliverToBoxAdapter(
          child: Container(
            padding: const EdgeInsets.fromLTRB(18, 42, 18, 20),
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                colors: [DughryColors.navy, DughryColors.blue],
                begin: Alignment.topRight,
                end: Alignment.bottomLeft,
              ),
              borderRadius: BorderRadius.vertical(bottom: Radius.circular(24)),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Row(
                  children: [
                    Container(
                      width: 46,
                      height: 46,
                      decoration: BoxDecoration(
                        color: Colors.white.withValues(alpha: .13),
                        borderRadius: BorderRadius.circular(14),
                        border: Border.all(color: DughryColors.silver),
                      ),
                      child: const Icon(Icons.hub_rounded, color: Colors.white, size: 28),
                    ),
                    const SizedBox(width: 10),
                    const Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text('دوجري | DUGHRY',
                            style: TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.w800)),
                          Text('كل احتياجاتك في مكان واحد',
                            style: TextStyle(color: DughryColors.silver, fontSize: 12)),
                        ],
                      ),
                    ),
                    IconButton(
                      onPressed: onLocationTap,
                      icon: const Icon(Icons.location_on_outlined, color: Colors.white),
                      tooltip: 'اختيار منطقة التسوق',
                    ),
                  ],
                ),
                const SizedBox(height: 18),
                TextField(
                  textDirection: TextDirection.rtl,
                  decoration: InputDecoration(
                    hintText: 'بتدور على إيه؟',
                    prefixIcon: const Icon(Icons.search),
                    filled: true,
                    fillColor: Colors.white,
                    contentPadding: const EdgeInsets.symmetric(vertical: 4),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(14),
                      borderSide: BorderSide.none,
                    ),
                  ),
                ),
                const SizedBox(height: 12),
                InkWell(
                  onTap: onLocationTap,
                  borderRadius: BorderRadius.circular(12),
                  child: Row(
                    children: [
                      const Icon(Icons.place_outlined, color: DughryColors.silver, size: 18),
                      const SizedBox(width: 6),
                      Text('منطقة التسوق: $governorate',
                        style: const TextStyle(color: Colors.white, fontSize: 12)),
                      const Icon(Icons.keyboard_arrow_down, color: Colors.white, size: 18),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
        SliverToBoxAdapter(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(16, 16, 16, 6),
            child: Container(
              height: 112,
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(18),
                gradient: const LinearGradient(
                  colors: [Color(0xFFE7EBF0), Color(0xFFFFFFFF)],
                ),
                border: Border.all(color: DughryColors.silver),
              ),
              child: const Row(
                children: [
                  Icon(Icons.campaign_rounded, color: DughryColors.navy, size: 34),
                  SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('مساحة الإعلانات', style: TextStyle(fontWeight: FontWeight.w800, color: DughryColors.navy, fontSize: 16)),
                        SizedBox(height: 5),
                        Text('العروض والإعلانات هتظهر هنا', style: TextStyle(color: DughryColors.muted, fontSize: 12)),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
        SliverToBoxAdapter(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(16, 16, 16, 12),
            child: Row(
              children: [
                const Expanded(child: Text('الأقسام الرئيسية',
                  style: TextStyle(fontSize: 17, fontWeight: FontWeight.w800, color: DughryColors.text))),
                Text('10 أقسام', style: TextStyle(color: DughryColors.muted, fontSize: 12)),
              ],
            ),
          ),
        ),
        SliverPadding(
          padding: const EdgeInsets.symmetric(horizontal: 14),
          sliver: SliverGrid(
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              mainAxisSpacing: 10,
              crossAxisSpacing: 10,
              childAspectRatio: 2.35,
            ),
            delegate: SliverChildBuilderDelegate(
              (context, index) {
                final category = dughryCategories[index];
                return InkWell(
                  onTap: () => onCategoryTap(category.title),
                  borderRadius: BorderRadius.circular(15),
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 12),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(15),
                      border: Border.all(color: const Color(0xFFE4E9EF)),
                    ),
                    child: Row(
                      children: [
                        Icon(category.icon, color: DughryColors.navy, size: 25),
                        const SizedBox(width: 9),
                        Expanded(child: Text(category.title,
                          style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w700, color: DughryColors.text))),
                      ],
                    ),
                  ),
                );
              },
              childCount: dughryCategories.length,
            ),
          ),
        ),
        const SliverToBoxAdapter(
          child: Padding(
            padding: EdgeInsets.fromLTRB(16, 22, 16, 30),
            child: EmptyPanel(
              icon: Icons.store_mall_directory_outlined,
              title: 'أحدث العروض والمنتجات',
              message: 'لما المتاجر والخدمات المعتمدة تتاح في منطقتك، هتظهر هنا.',
            ),
          ),
        ),
      ],
    );
  }
}

class CategoriesPage extends StatelessWidget {
  const CategoriesPage({
    super.key,
    required this.selectedCategory,
    required this.onCategoryTap,
  });

  final String? selectedCategory;
  final ValueChanged<String> onCategoryTap;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('أقسام دوجري')),
      body: selectedCategory == null
          ? ListView.separated(
              padding: const EdgeInsets.all(14),
              itemCount: dughryCategories.length,
              separatorBuilder: (_, __) => const SizedBox(height: 9),
              itemBuilder: (context, index) {
                final item = dughryCategories[index];
                return Card(
                  color: Colors.white,
                  child: ListTile(
                    leading: CircleAvatar(
                      backgroundColor: DughryColors.silver.withValues(alpha: .3),
                      child: Icon(item.icon, color: DughryColors.navy),
                    ),
                    title: Text(item.title, style: const TextStyle(fontWeight: FontWeight.w700)),
                    trailing: const Icon(Icons.chevron_left),
                    onTap: () => onCategoryTap(item.title),
                  ),
                );
              },
            )
          : Column(
              children: [
                ListTile(
                  leading: IconButton(
                    onPressed: () => onCategoryTap(''),
                    icon: const Icon(Icons.arrow_forward),
                  ),
                  title: Text(selectedCategory!, style: const TextStyle(fontWeight: FontWeight.bold)),
                ),
                const Expanded(
                  child: EmptyPanel(
                    icon: Icons.inventory_2_outlined,
                    title: 'القسم جاهز لاستقبال المتاجر',
                    message: 'لا توجد متاجر أو خدمات معروضة في هذا القسم حاليًا.',
                  ),
                ),
              ],
            ),
    );
  }
}

class OrdersPage extends StatelessWidget {
  const OrdersPage({super.key});

  @override
  Widget build(BuildContext context) => const Scaffold(
    appBar: null,
    body: EmptyPanel(
      icon: Icons.receipt_long_outlined,
      title: 'طلباتي',
      message: 'طلباتك هتظهر هنا بعد ربط نظام الطلبات الفعلي.',
    ),
  );
}

class CartPage extends StatelessWidget {
  const CartPage({super.key, required this.items, required this.onRemove});
  final List<String> items;
  final ValueChanged<int> onRemove;

  @override
  Widget build(BuildContext context) {
    if (items.isEmpty) {
      return const EmptyPanel(
        icon: Icons.shopping_cart_outlined,
        title: 'السلة فارغة',
        message: 'لما تضيف منتجات أو خدمات، هتظهر هنا.',
      );
    }
    return Scaffold(
      appBar: AppBar(title: const Text('السلة')),
      body: ListView.builder(
        padding: const EdgeInsets.all(14),
        itemCount: items.length,
        itemBuilder: (context, index) => Card(
          color: Colors.white,
          child: ListTile(
            title: Text(items[index]),
            trailing: IconButton(
              onPressed: () => onRemove(index),
              icon: const Icon(Icons.delete_outline, color: Colors.red),
            ),
          ),
        ),
      ),
    );
  }
}

class AccountPage extends StatelessWidget {
  const AccountPage({super.key, required this.governorate, required this.onLocationTap});
  final String governorate;
  final VoidCallback onLocationTap;

  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: const Text('حسابي')),
    body: ListView(
      padding: const EdgeInsets.all(16),
      children: [
        const CircleAvatar(
          radius: 34,
          backgroundColor: DughryColors.silver,
          child: Icon(Icons.person, color: DughryColors.navy, size: 36),
        ),
        const SizedBox(height: 12),
        const Center(child: Text('أهلاً بيك في دوجري', style: TextStyle(fontSize: 18, fontWeight: FontWeight.w800))),
        const SizedBox(height: 20),
        Card(
          color: Colors.white,
          child: ListTile(
            leading: const Icon(Icons.location_on_outlined, color: DughryColors.navy),
            title: const Text('منطقة التسوق'),
            subtitle: Text(governorate),
            trailing: const Icon(Icons.chevron_left),
            onTap: onLocationTap,
          ),
        ),
        const Card(
          color: Colors.white,
          child: ListTile(
            leading: Icon(Icons.home_work_outlined, color: DughryColors.navy),
            title: Text('عناويني'),
            subtitle: Text('إضافة وإدارة عناوين التوصيل - قيد التجهيز'),
          ),
        ),
        const Card(
          color: Colors.white,
          child: ListTile(
            leading: Icon(Icons.storefront_outlined, color: DughryColors.navy),
            title: Text('حساب التاجر ومقدم الخدمة'),
            subtitle: Text('التسجيل ومراجعة الإدارة - قيد التجهيز'),
          ),
        ),
      ],
    ),
  );
}

class GovernoratesPage extends StatelessWidget {
  const GovernoratesPage({super.key, required this.selected, required this.onSelected});
  final String selected;
  final ValueChanged<String> onSelected;

  String availability(String name) {
    if (name == 'القاهرة' || name == 'الجيزة') return 'متاح الآن';
    if (name == 'المنيا') return 'متاح جزئيًا - مركز العدوة';
    return 'قريبًا';
  }

  @override
  Widget build(BuildContext context) => Directionality(
    textDirection: TextDirection.rtl,
    child: Scaffold(
      appBar: AppBar(title: const Text('اختار محافظة التسوق')),
      body: ListView.separated(
        padding: const EdgeInsets.all(14),
        itemCount: governorates.length,
        separatorBuilder: (_, __) => const SizedBox(height: 6),
        itemBuilder: (context, index) {
          final name = governorates[index];
          final status = availability(name);
          return Card(
            color: Colors.white,
            child: ListTile(
              title: Text(name, style: const TextStyle(fontWeight: FontWeight.w700)),
              subtitle: Text(status, style: TextStyle(
                color: status == 'متاح الآن' ? DughryColors.green : DughryColors.muted,
                fontSize: 12,
              )),
              trailing: selected == name
                  ? const Icon(Icons.check_circle, color: DughryColors.green)
                  : const Icon(Icons.chevron_left),
              onTap: () => onSelected(name),
            ),
          );
        },
      ),
    ),
  );
}

class EmptyPanel extends StatelessWidget {
  const EmptyPanel({super.key, required this.icon, required this.title, required this.message});
  final IconData icon;
  final String title;
  final String message;

  @override
  Widget build(BuildContext context) => Center(
    child: Padding(
      padding: const EdgeInsets.all(24),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 48, color: DughryColors.silver),
          const SizedBox(height: 12),
          Text(title, textAlign: TextAlign.center,
            style: const TextStyle(fontWeight: FontWeight.w800, fontSize: 16, color: DughryColors.text)),
          const SizedBox(height: 6),
          Text(message, textAlign: TextAlign.center,
            style: const TextStyle(color: DughryColors.muted, fontSize: 13)),
        ],
      ),
    ),
  );
}
