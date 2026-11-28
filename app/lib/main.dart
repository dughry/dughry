import 'package:flutter/material.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const DughryApp());
}

class DughryColors {
  static const navy = Color(0xFF061426);
  static const navyLight = Color(0xFF102B4E);
  static const gold = Color(0xFFE7B63F);
  static const goldLight = Color(0xFFFFD978);
  static const silver = Color(0xFFE6E8EC);
  static const background = Color(0xFF050D18);
  static const text = Color(0xFFFFFFFF);
  static const muted = Color(0xFFB9C1CD);
  static const green = Color(0xFF35B978);
}

class DughryCategory {
  const DughryCategory(this.title, this.icon);
  final String title;
  final IconData icon;
}

const dughryCategories = <DughryCategory>[
  DughryCategory('عمال فنيين', Icons.handyman_rounded),
  DughryCategory('أدوات منزلية', Icons.chair_alt_rounded),
  DughryCategory('مواصلات', Icons.directions_car_rounded),
  DughryCategory('حجز دكتور', Icons.medical_services_rounded),
  DughryCategory('فنادق', Icons.hotel_rounded),
  DughryCategory('سوق دوجري المفتوح', Icons.storefront_rounded),
  DughryCategory('مطاعم', Icons.restaurant_rounded),
  DughryCategory('ملابس', Icons.checkroom_rounded),
  DughryCategory('أجهزة كهربائية', Icons.electrical_services_rounded),
  DughryCategory('قطع غيار', Icons.settings_rounded),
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
  int _tab=0;
  String _governorate='كل المحافظات';
  String? _selectedCategory;
  final List<DemoProduct> _cart=[
    DemoProduct('demo-1','خلاط كهربائي 500 وات','أجهزة كهربائية',850,'معرض البيت العصري',Icons.blender_rounded),
    DemoProduct('demo-2','صيانة وتركيب سباكة','عمال فنيين',250,'الفني أحمد',Icons.plumbing_rounded),
  ];
  final List<DemoOrder> _orders=[
    DemoOrder('DGH-1024','٢٦ نوفمبر ٢٠٢٦',1250,'جاري التجهيز',['خلاط كهربائي','طقم أدوات منزلية']),
    DemoOrder('DGH-1018','٢٢ نوفمبر ٢٠٢٦',420,'تم التسليم',['صيانة حنفية مطبخ']),
    DemoOrder('DGH-1009','١٨ نوفمبر ٢٠٢٦',780,'تم التسليم',['حذاء رياضي']),
  ];
  final List<DemoAddress> _addresses=[
    DemoAddress('المنزل','المنيا - مركز العدوة - شارع الجمهورية'),
    DemoAddress('العمل','المنيا - مركز العدوة - المنطقة التجارية'),
  ];

  void _openCategory(String name)=>setState(()=>_selectedCategory=name);
  void _openGovernorates()=>Navigator.of(context).push(MaterialPageRoute(builder:(_)=>GovernoratesPage(
    selected:_governorate,onSelected:(v){setState(()=>_governorate=v);Navigator.pop(context);})));
  void _addToCart(DemoProduct p){
    setState(()=>_cart.add(p));
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content:Text('تمت إضافة ${p.name} إلى السلة')));
  }
  void _checkout(String address){
    if(_cart.isEmpty)return;
    final total=_cart.fold<double>(0,(s,p)=>s+p.price);
    final order=DemoOrder('DGH-${DateTime.now().millisecondsSinceEpoch.toString().substring(7)}',
      'اليوم',total,'تم استلام الطلب',_cart.map((p)=>p.name).toList(),address);
    setState(() {_orders.insert(0,order); _cart.clear(); _tab=2;});
    ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content:Text('تم إنشاء طلبك التجريبي بنجاح')));
  }

  @override
  Widget build(BuildContext context){
    final pages=<Widget>[
      HomePage(governorate:_governorate,onLocationTap:_openGovernorates,onCategoryTap:(v){_openCategory(v);setState(()=>_tab=1);}),
      CategoriesPage(selectedCategory:_selectedCategory,onCategoryTap:(v)=>setState(()=>_selectedCategory=v.isEmpty?null:v),onAddToCart:_addToCart),
      OrdersPage(orders:_orders),
      CartPage(items:_cart,addresses:_addresses,onRemove:(i)=>setState(()=>_cart.removeAt(i)),onCheckout:_checkout),
      AccountPage(governorate:_governorate,addresses:_addresses,onLocationTap:_openGovernorates,
        onAddAddress:(a)=>setState(()=>_addresses.add(a)),onDeleteAddress:(i)=>setState(()=>_addresses.removeAt(i))),
    ];
    return Directionality(textDirection:TextDirection.rtl,child:Scaffold(
      body:IndexedStack(index:_tab,children:pages),
      bottomNavigationBar:DughryBottomBar(selectedIndex:_tab,cartCount:_cart.length,
        onSelected:(i)=>setState(() {_tab=i; if(i==1)_selectedCategory=null;})),
    ));
  }
}

class DemoProduct {
  const DemoProduct(this.id,this.name,this.category,this.price,this.shop,this.icon);
  final String id,name,category,shop;
  final double price;
  final IconData icon;
}
class DemoOrder {
  const DemoOrder(this.id,this.date,this.total,this.status,this.items,[this.address='العنوان المسجل']);
  final String id,date,status,address;
  final double total;
  final List<String> items;
}
class DemoAddress {
  const DemoAddress(this.title,this.details);
  final String title,details;
}

List<DemoProduct> demoProductsFor(String c)=>[
  DemoProduct('${c}1','${c} - خدمة / منتج مميز','${c}',250,'متجر دوجري التجريبي',Icons.storefront_rounded),
  DemoProduct('${c}2','${c} - اختيار اقتصادي','${c}',450,'متجر النخبة التجريبي',Icons.shopping_bag_rounded),
  DemoProduct('${c}3','${c} - عرض خاص','${c}',320,'مقدم خدمة معتمد تجريبيًا',Icons.verified_rounded),
];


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
    return Scaffold(
      backgroundColor: DughryColors.background,
      body: CustomScrollView(
        slivers: [
          SliverToBoxAdapter(
            child: Stack(
              clipBehavior: Clip.none,
              children: [
                Container(
                  height: 226,
                  padding: const EdgeInsets.fromLTRB(18, 44, 18, 54),
                  decoration: const BoxDecoration(
                    gradient: LinearGradient(
                      colors: [Color(0xFF061426), Color(0xFF102C50), Color(0xFF061426)],
                      begin: Alignment.topRight,
                      end: Alignment.bottomLeft,
                    ),
                  ),
                  child: Stack(
                    children: [
                      const Positioned(
                        left: -18,
                        bottom: -18,
                        child: Icon(Icons.account_balance_rounded,
                          size: 142, color: Color(0x223F80B9)),
                      ),
                      const Positioned(
                        right: -16,
                        bottom: -12,
                        child: Icon(Icons.landscape_rounded,
                          size: 145, color: Color(0x334C6B8A)),
                      ),
                      Column(
                        children: [
                          Row(
                            children: [
                              _RoundHeaderButton(
                                icon: Icons.notifications_rounded,
                                onTap: () {},
                                notification: true,
                              ),
                              const Spacer(),
                              const Column(
                                children: [
                                  Text('دوجري',
                                    style: TextStyle(
                                      color: DughryColors.gold,
                                      fontSize: 37,
                                      height: 1,
                                      fontWeight: FontWeight.w900,
                                      letterSpacing: 1,
                                    )),
                                  Text('DUGHRY',
                                    style: TextStyle(
                                      color: Colors.white,
                                      fontSize: 27,
                                      height: 1.15,
                                      fontWeight: FontWeight.w900,
                                      letterSpacing: 1.5,
                                    )),
                                ],
                              ),
                              const Spacer(),
                              _RoundHeaderButton(
                                icon: Icons.person_rounded,
                                onTap: () {},
                              ),
                            ],
                          ),
                          const SizedBox(height: 13),
                          const Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              SizedBox(width: 25, child: Divider(color: DughryColors.gold, thickness: 2)),
                              SizedBox(width: 9),
                              Text('كل احتياجاتك في مكان واحد',
                                style: TextStyle(color: Colors.white, fontSize: 17, fontWeight: FontWeight.w800)),
                              SizedBox(width: 9),
                              SizedBox(width: 25, child: Divider(color: DughryColors.gold, thickness: 2)),
                            ],
                          ),
                          const Spacer(),
                          InkWell(
                            onTap: onLocationTap,
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                const Icon(Icons.location_on, color: DughryColors.gold, size: 16),
                                Text('منطقة التسوق: $governorate',
                                  style: const TextStyle(color: Colors.white70, fontSize: 11)),
                                const Icon(Icons.keyboard_arrow_down, color: DughryColors.gold, size: 17),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                Positioned(
                  left: 20,
                  right: 20,
                  bottom: -24,
                  child: Container(
                    height: 58,
                    padding: const EdgeInsets.symmetric(horizontal: 9),
                    decoration: BoxDecoration(
                      color: const Color(0xFFFFFEFA),
                      borderRadius: BorderRadius.circular(32),
                      border: Border.all(color: DughryColors.gold, width: 2),
                      boxShadow: const [
                        BoxShadow(color: Colors.black45, blurRadius: 12, offset: Offset(0, 5)),
                      ],
                    ),
                    child: Row(
                      children: [
                        IconButton(
                          onPressed: () {},
                          icon: const Icon(Icons.tune_rounded, color: Color(0xFFB98516), size: 25),
                        ),
                        Container(width: 1, height: 30, color: Colors.black26),
                        const Expanded(
                          child: Text('ابحث عن ما تحتاجه في دوجري...',
                            textAlign: TextAlign.center,
                            style: TextStyle(color: Color(0xFF5E626B), fontSize: 13, fontWeight: FontWeight.w600)),
                        ),
                        const SizedBox(width: 8),
                        Container(width: 42,
                          height: 42,
                          decoration: const BoxDecoration(
                            shape: BoxShape.circle,
                            gradient: LinearGradient(colors: [DughryColors.goldLight, DughryColors.gold]),
                          ),
                          child: const Icon(Icons.search_rounded, color: DughryColors.navy, size: 27),
                        ),

                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(16, 43, 16, 9),
              child: Container(
                height: 142,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(22),
                  border: Border.all(color: DughryColors.gold, width: 1.6),
                  gradient: const LinearGradient(
                    colors: [Color(0xFF193B65), Color(0xFF071426), Color(0xFF030A13)],
                    begin: Alignment.centerLeft,
                    end: Alignment.centerRight,
                  ),
                  boxShadow: const [
                    BoxShadow(color: Colors.black54, blurRadius: 10, offset: Offset(0, 4)),
                  ],
                ),
                child: Stack(
                  children: [
                    Positioned(
                      left: 10,
                      top: 12,
                      bottom: 12,
                      child: Container(
                        width: 112,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(18),
                          gradient: const RadialGradient(
                            colors: [Color(0xFF547AA6), Color(0xFF102746), Color(0xFF061426)],
                          ),
                        ),
                        child: const Icon(Icons.shopping_cart_rounded,
                          size: 72, color: DughryColors.goldLight),
                      ),
                    ),
                    const Positioned(
                      right: 15,
                      top: 20,
                      left: 128,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.end,
                        children: [
                          Text('تسوق بكل سهولة',
                            style: TextStyle(color: Colors.white, fontSize: 19, fontWeight: FontWeight.w900)),
                          SizedBox(height: 4),
                          Text('في سوق دوجري المفتوح',
                            textAlign: TextAlign.right,
                            style: TextStyle(color: DughryColors.gold, fontSize: 18, fontWeight: FontWeight.w900)),
                          SizedBox(height: 11),
                          DecoratedBox(
                            decoration: BoxDecoration(
                              gradient: LinearGradient(colors: [DughryColors.goldLight, DughryColors.gold]),
                              borderRadius: BorderRadius.all(Radius.circular(24)),
                            ),
                            child: Padding(
                              padding: EdgeInsets.symmetric(horizontal: 19, vertical: 7),
                              child: Text('تصفح الآن  ‹',
                                style: TextStyle(color: DughryColors.navy, fontWeight: FontWeight.w900, fontSize: 13)),
                            ),
                          ),
                        ],
                      ),
                    ),
                    const Positioned(
                      bottom: 7,
                      left: 0,
                      right: 0,
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          _BannerDot(active: true),
                          _BannerDot(),
                          _BannerDot(),
                          _BannerDot(),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
          SliverPadding(
            padding: const EdgeInsets.fromLTRB(10, 17, 10, 22),
            sliver: SliverGrid(
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 5,
                mainAxisSpacing: 12,
                crossAxisSpacing: 8,
                childAspectRatio: .76,
              ),
              delegate: SliverChildBuilderDelegate(
                (context, index) {
                  final category = dughryCategories[index];
                  return InkWell(
                    onTap: () => onCategoryTap(category.title),
                    borderRadius: BorderRadius.circular(22),
                    child: Container(
                      padding: const EdgeInsets.fromLTRB(3, 8, 3, 7),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(22),
                        gradient: const LinearGradient(
                          colors: [Color(0xFF14243A), Color(0xFF050D18)],
                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight,
                        ),
                        border: Border.all(color: DughryColors.gold, width: 1.25),
                        boxShadow: const [
                          BoxShadow(color: Colors.black45, blurRadius: 7, offset: Offset(0, 3)),
                        ],
                      ),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Expanded(
                            child: FittedBox(
                              fit: BoxFit.contain,
                              child: _WigglingCategoryIcon(icon: category.icon, key: ValueKey(category.title)),
                            ),
                          ),
                          const SizedBox(height: 5),
                          SizedBox(
                            height: 31,
                            child: Center(
                              child: Text(
                                category.title,
                                maxLines: 2,
                                textAlign: TextAlign.center,
                                overflow: TextOverflow.ellipsis,
                                style: const TextStyle(
                                  color: Colors.white,
                                  fontSize: 9.5,
                                  height: 1.1,
                                  fontWeight: FontWeight.w800,
                                ),
                              ),
                            ),
                          ),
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
            child: SizedBox(height: 12),
          ),
        ],
      ),
    );
  }
}

class _WigglingCategoryIcon extends StatefulWidget {
  const _WigglingCategoryIcon({super.key, required this.icon});

  final IconData icon;

  @override
  State<_WigglingCategoryIcon> createState() => _WigglingCategoryIconState();
}

class _WigglingCategoryIconState extends State<_WigglingCategoryIcon>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  late final Animation<double> _rotation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1800),
    )..repeat();
    _rotation = TweenSequence<double>([
      TweenSequenceItem(
        tween: Tween<double>(begin: 0.0, end: -0.055)
            .chain(CurveTween(curve: Curves.easeInOut)),
        weight: 12,
      ),
      TweenSequenceItem(
        tween: Tween<double>(begin: -0.055, end: 0.055)
            .chain(CurveTween(curve: Curves.easeInOut)),
        weight: 18,
      ),
      TweenSequenceItem(
        tween: Tween<double>(begin: 0.055, end: -0.035)
            .chain(CurveTween(curve: Curves.easeInOut)),
        weight: 15,
      ),
      TweenSequenceItem(
        tween: Tween<double>(begin: -0.035, end: 0.0)
            .chain(CurveTween(curve: Curves.easeInOut)),
        weight: 15,
      ),
      TweenSequenceItem(
        tween: ConstantTween<double>(0),
        weight: 40,
      ),
    ]).animate(_controller);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => AnimatedBuilder(
        animation: _rotation,
        child: Icon(widget.icon, color: DughryColors.goldLight, size: 53),
        builder: (context, child) => Transform.rotate(
          angle: _rotation.value,
          child: child,
        ),
      );
}

class _RoundHeaderButton extends StatelessWidget {
  const _RoundHeaderButton({
    required this.icon,
    required this.onTap,
    this.notification = false,
  });

  final IconData icon;
  final VoidCallback onTap;
  final bool notification;

  @override
  Widget build(BuildContext context) => InkWell(
    onTap: onTap,
    borderRadius: BorderRadius.circular(30),
    child: Container(
      width: 43,
      height: 43,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: Colors.white.withValues(alpha: .08),
        border: Border.all(color: DughryColors.gold, width: 1.5),
      ),
      child: Stack(
        clipBehavior: Clip.none,
        alignment: Alignment.center,
        children: [
          Icon(icon, color: DughryColors.goldLight, size: 25),
          if (notification)
            const Positioned(
              top: -4,
              right: -3,
              child: CircleAvatar(
                radius: 8,
                backgroundColor: Colors.red,
                child: Text('3', style: TextStyle(color: Colors.white, fontSize: 9, fontWeight: FontWeight.bold)),
              ),
            ),
        ],
      ),
    ),
  );
}

class _BannerDot extends StatelessWidget {
  const _BannerDot({this.active = false});
  final bool active;

  @override
  Widget build(BuildContext context) => Container(
    width: active ? 10 : 8,
    height: active ? 10 : 8,
    margin: const EdgeInsets.symmetric(horizontal: 4),
    decoration: BoxDecoration(
      shape: BoxShape.circle,
      color: active ? DughryColors.gold : Colors.white70,
    ),
  );
}

class DughryBottomBar extends StatelessWidget {
  const DughryBottomBar({
    super.key,
    required this.selectedIndex,
    required this.cartCount,
    required this.onSelected,
  });

  final int selectedIndex;
  final int cartCount;
  final ValueChanged<int> onSelected;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 82,
      decoration: BoxDecoration(
        color: const Color(0xFF030A13),
        border: Border.all(color: DughryColors.gold, width: 1.2),
        borderRadius: const BorderRadius.vertical(top: Radius.circular(27)),
        boxShadow: const [BoxShadow(color: Colors.black54, blurRadius: 12, offset: Offset(0, -3))],
      ),
      child: Row(
        children: [
          _navItem(0, Icons.home_rounded, 'الرئيسية'),
          _navItem(1, Icons.grid_view_rounded, 'الأقسام'),
          Expanded(
            child: Transform.translate(
              offset: const Offset(0, -8),
              child: InkWell(
                onTap: () => onSelected(3),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Container(
                      width: 58,
                      height: 58,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        gradient: const LinearGradient(
                          colors: [DughryColors.goldLight, DughryColors.gold],
                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight,
                        ),
                        border: Border.all(color: Colors.white, width: 1.4),
                        boxShadow: const [BoxShadow(color: Colors.black54, blurRadius: 8)],
                      ),
                      child: Stack(
                        alignment: Alignment.center,
                        children: [
                          const Icon(Icons.shopping_cart_rounded, color: DughryColors.navy, size: 30),
                          if (cartCount > 0)
                            Positioned(
                              top: 5,
                              right: 7,
                              child: CircleAvatar(
                                radius: 9,
                                backgroundColor: Colors.red,
                                child: Text('$cartCount', style: const TextStyle(color: Colors.white, fontSize: 10)),
                              ),
                            ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 1),
                    const Text('السلة', style: TextStyle(color: Colors.white, fontSize: 11, fontWeight: FontWeight.w800)),
                  ],
                ),
              ),
            ),
          ),
          _navItem(2, Icons.receipt_long_rounded, 'طلباتي'),
          _navItem(4, Icons.person_rounded, 'حسابي'),
        ],
      ),
    );
  }

  Widget _navItem(int index, IconData icon, String label) {
    final selected = selectedIndex == index;
    return Expanded(
      child: InkWell(
        onTap: () => onSelected(index),
        child: Container(
          height: double.infinity,
          decoration: selected
              ? const BoxDecoration(
                  gradient: LinearGradient(
                    colors: [Color(0xFFFFD978), Color(0xFFD99A20)],
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                  ),
                )
              : null,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(icon, color: selected ? DughryColors.navy : DughryColors.gold, size: 25),
              const SizedBox(height: 4),
              Text(label, maxLines: 1,
                style: TextStyle(
                  color: selected ? DughryColors.navy : Colors.white,
                  fontSize: 11,
                  fontWeight: FontWeight.w800,
                )),
            ],
          ),
        ),
      ),
    );
  }
}

class CategoriesPage extends StatelessWidget {
  const CategoriesPage({super.key,required this.selectedCategory,required this.onCategoryTap,required this.onAddToCart});
  final String? selectedCategory;
  final ValueChanged<String> onCategoryTap;
  final ValueChanged<DemoProduct> onAddToCart;
  @override
  Widget build(BuildContext context)=>Scaffold(
    appBar:AppBar(title:Text(selectedCategory??'أقسام دوجري'),
      leading:selectedCategory==null?null:IconButton(icon:const Icon(Icons.arrow_forward),onPressed:()=>onCategoryTap(''))),
    body:selectedCategory==null?ListView.separated(
      padding:const EdgeInsets.all(14),itemCount:dughryCategories.length,
      separatorBuilder:(_,__)=>const SizedBox(height:8),
      itemBuilder:(context,i){final c=dughryCategories[i];return Card(color:Colors.white,child:ListTile(
        leading:CircleAvatar(backgroundColor:DughryColors.silver,child:Icon(c.icon,color:DughryColors.navy)),
        title:Text(c.title,style:const TextStyle(fontWeight:FontWeight.bold)),
        subtitle:const Text('تصفح المنتجات والخدمات والعروض'),
        trailing:const Icon(Icons.chevron_left),onTap:()=>onCategoryTap(c.title)));})
    :ListView(padding:const EdgeInsets.all(14),children:[
      Text('عروض تجريبية داخل قسم ${selectedCategory!}',style:const TextStyle(color:Colors.white,fontWeight:FontWeight.bold)),
      const SizedBox(height:10),
      ...demoProductsFor(selectedCategory!).map((p)=>Card(color:Colors.white,child:ListTile(
        leading:CircleAvatar(backgroundColor:DughryColors.silver,child:Icon(p.icon,color:DughryColors.navy)),
        title:Text(p.name,style:const TextStyle(fontWeight:FontWeight.bold)),
        subtitle:Text('${p.shop}\\n${p.price.toStringAsFixed(0)} جنيه'),
        isThreeLine:true,trailing:IconButton(tooltip:'أضف إلى السلة',icon:const Icon(Icons.add_shopping_cart,color:DughryColors.navy),
          onPressed:()=>onAddToCart(p))))),
    ]),
  );
}

class OrdersPage extends StatelessWidget {
  const OrdersPage({super.key, required this.orders});
  final List<DemoOrder> orders;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('طلباتي')),
      body: orders.isEmpty
          ? const EmptyPanel(
              icon: Icons.receipt_long_outlined,
              title: 'لا توجد طلبات',
              message: 'طلباتك الجديدة هتظهر هنا.',
            )
          : ListView.separated(
              padding: const EdgeInsets.all(14),
              itemCount: orders.length,
              separatorBuilder: (_, __) => const SizedBox(height: 8),
              itemBuilder: (context, i) {
                final order = orders[i];
                return Card(
                  color: Colors.white,
                  child: ListTile(
                    leading: const CircleAvatar(child: Icon(Icons.receipt_long)),
                    title: Text('طلب ${order.id}',
                        style: const TextStyle(fontWeight: FontWeight.bold)),
                    subtitle: Text(
                      '${order.date} • ${order.status}\n${order.items.join('، ')}',
                    ),
                    isThreeLine: true,
                    trailing: Text('${order.total.toStringAsFixed(0)} ج.م'),
                    onTap: () {
                      showDialog(
                        context: context,
                        builder: (dialogContext) => AlertDialog(
                          title: Text('تفاصيل ${order.id}'),
                          content: Text(
                            'الحالة: ${order.status}\n'
                            'التاريخ: ${order.date}\n'
                            'المنتجات: ${order.items.join('، ')}\n'
                            'العنوان: ${order.address}\n'
                            'الإجمالي: ${order.total.toStringAsFixed(0)} جنيه',
                          ),
                          actions: [
                            TextButton(
                              onPressed: () => Navigator.pop(dialogContext),
                              child: const Text('إغلاق'),
                            ),
                          ],
                        ),
                      );
                    },
                  ),
                );
              },
            ),
    );
  }
}

class CartPage extends StatelessWidget {
  const CartPage({super.key,required this.items,required this.addresses,required this.onRemove,required this.onCheckout});
  final List<DemoProduct> items;
  final List<DemoAddress> addresses;
  final ValueChanged<int> onRemove;
  final ValueChanged<String> onCheckout;
  @override
  Widget build(BuildContext context){
    final total=items.fold<double>(0,(s,p)=>s+p.price);
    return Scaffold(appBar:AppBar(title:const Text('سلة التسوق')),
      body:items.isEmpty?const EmptyPanel(icon:Icons.shopping_cart_outlined,title:'السلة فارغة',message:'اختار منتجًا من الأقسام واضغط إضافة إلى السلة.')
      :Column(children:[
        Expanded(child:ListView.builder(padding:const EdgeInsets.all(12),itemCount:items.length,
          itemBuilder:(context,i){final p=items[i];return Card(color:Colors.white,child:ListTile(
            leading:CircleAvatar(child:Icon(p.icon)),title:Text(p.name),
            subtitle:Text('${p.price.toStringAsFixed(0)} جنيه • ${p.shop}'),
            trailing:IconButton(icon:const Icon(Icons.delete_outline,color:Colors.red),onPressed:()=>onRemove(i))));})),
        Container(color:Colors.white,padding:const EdgeInsets.all(16),child:Column(children:[
          Row(mainAxisAlignment:MainAxisAlignment.spaceBetween,children:[
            const Text('الإجمالي',style:TextStyle(fontWeight:FontWeight.bold,fontSize:17)),
            Text('${total.toStringAsFixed(0)} جنيه',style:const TextStyle(fontWeight:FontWeight.w900,fontSize:20,color:DughryColors.navy))]),
          const SizedBox(height:10),
          SizedBox(width:double.infinity,child:ElevatedButton(
            style:ElevatedButton.styleFrom(backgroundColor:DughryColors.gold,foregroundColor:DughryColors.navy),
            onPressed:()=>showDialog(context:context,builder:(dc)=>AlertDialog(
              title:const Text('اختار عنوان التوصيل'),
              content:addresses.isEmpty?const Text('أضف عنوانًا من حسابي أولاً.')
              :Column(mainAxisSize:MainAxisSize.min,children:addresses.map((a)=>ListTile(
                title:Text(a.title),subtitle:Text(a.details),onTap:(){Navigator.pop(dc);onCheckout('${a.title} - ${a.details}');})).toList()),
              actions:[TextButton(onPressed:()=>Navigator.pop(dc),child:const Text('إلغاء'))])),
            child:const Text('تأكيد الطلب التجريبي'))),
          const Text('تجربة محلية فقط - لا يتم تحصيل أموال',style:TextStyle(fontSize:11,color:Colors.black54)),
        ]))
      ]));
  }
}

class AccountPage extends StatelessWidget {
  const AccountPage({super.key,required this.governorate,required this.addresses,required this.onLocationTap,required this.onAddAddress,required this.onDeleteAddress});
  final String governorate;
  final List<DemoAddress> addresses;
  final VoidCallback onLocationTap;
  final ValueChanged<DemoAddress> onAddAddress;
  final ValueChanged<int> onDeleteAddress;
  void _info(BuildContext c,String title,String body)=>showDialog(context:c,builder:(_)=>AlertDialog(
    title:Text(title),content:Text(body),actions:[TextButton(onPressed:()=>Navigator.pop(c),child:const Text('رجوع'))]));
  Widget _tile(BuildContext c,IconData icon,String title,String sub,VoidCallback tap)=>Card(color:Colors.white,child:ListTile(
    leading:Icon(icon,color:DughryColors.navy),title:Text(title,style:const TextStyle(fontWeight:FontWeight.bold)),
    subtitle:Text(sub),trailing:const Icon(Icons.chevron_left),onTap:tap));
  @override
  Widget build(BuildContext context)=>Scaffold(appBar:AppBar(title:const Text('حسابي')),
    body:ListView(padding:const EdgeInsets.all(14),children:[
      const Card(color:DughryColors.navyLight,child:Padding(padding:EdgeInsets.all(18),child:Column(children:[
        CircleAvatar(radius:30,child:Icon(Icons.person,size:34)),SizedBox(height:8),
        Text('أهلاً بيك في دوجري',style:TextStyle(color:Colors.white,fontSize:18,fontWeight:FontWeight.bold)),
        Text('حساب تجريبي لاستعراض وظائف التطبيق',style:TextStyle(color:Colors.white70)),
      ]))),
      const Text('كل الحسابات',style:TextStyle(color:Colors.white,fontSize:17,fontWeight:FontWeight.bold)),
      _tile(context,Icons.person_outline,'حساب العميل','الطلبات والعناوين والتسوق',()=>_info(context,'حساب العميل','حساب العميل يتيح تصفح الأقسام وإضافة المنتجات للسلة ومتابعة الطلبات.')),
      _tile(context,Icons.storefront_outlined,'حساب التاجر / المتجر','إدارة المتجر والمنتجات والطلبات',()=>_info(context,'حساب التاجر','واجهة توضيحية. التسجيل الفعلي واعتماد الإدارة وإدارة المتجر تحتاج خادم دوجري.')),
      _tile(context,Icons.handyman_outlined,'حساب الفني / مقدم الخدمة','التخصص والأسعار ومناطق العمل',()=>_info(context,'حساب الفني','واجهة توضيحية. اعتماد الفني واستقبال طلبات العملاء فعليًا سيتم بعد ربط الخادم.')),
      const SizedBox(height:12),
      const Text('عناويني',style:TextStyle(color:Colors.white,fontSize:17,fontWeight:FontWeight.bold)),
      ...addresses.asMap().entries.map((e)=>Card(color:Colors.white,child:ListTile(
        leading:const Icon(Icons.location_on_outlined,color:DughryColors.navy),
        title:Text(e.value.title),subtitle:Text(e.value.details),
        trailing:IconButton(icon:const Icon(Icons.delete_outline,color:Colors.red),onPressed:()=>onDeleteAddress(e.key))))),
      OutlinedButton.icon(
        style:OutlinedButton.styleFrom(foregroundColor:DughryColors.gold,side:const BorderSide(color:DughryColors.gold)),
        icon:const Icon(Icons.add_location_alt),label:const Text('إضافة عنوان'),
        onPressed:(){final t=TextEditingController(),d=TextEditingController();showDialog(context:context,builder:(dc)=>AlertDialog(
          title:const Text('إضافة عنوان جديد'),content:Column(mainAxisSize:MainAxisSize.min,children:[
            TextField(controller:t,decoration:const InputDecoration(labelText:'اسم العنوان')),
            TextField(controller:d,decoration:const InputDecoration(labelText:'العنوان بالتفصيل'))]),
          actions:[TextButton(onPressed:()=>Navigator.pop(dc),child:const Text('إلغاء')),
            ElevatedButton(onPressed:(){if(t.text.trim().isEmpty||d.text.trim().isEmpty)return;
              onAddAddress(DemoAddress(t.text.trim(),d.text.trim()));Navigator.pop(dc);},child:const Text('حفظ'))]));}),
      _tile(context,Icons.map_outlined,'منطقة التسوق',governorate,onLocationTap),
      _tile(context,Icons.support_agent,'خدمة العملاء','مركز مساعدة دوجري',()=>_info(context,'خدمة العملاء','سيتم ربط قنوات التواصل في مرحلة التشغيل.')),
      _tile(context,Icons.info_outline,'عن دوجري','كل احتياجاتك في مكان واحد',()=>_info(context,'دوجري | DUGHRY','منصة واحدة للتسوق والخدمات في جميع محافظات مصر.')),
    ]));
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
