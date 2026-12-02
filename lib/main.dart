import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

const green = Color(0xFF00594E);
const cream = Color(0xFFFFF6E4);
const ink = Color(0xFF123F39);
const muted = Color(0xFF78918B);

void main() => runApp(const AzkarApp());

class Dhikr {
  final String id, category, title, text, reference;
  final int repeat;
  const Dhikr(this.id, this.category, this.title, this.text, this.reference, this.repeat);
}

const adhkar = <Dhikr>[
  Dhikr('morning_1','أذكار الصباح','آية الكرسي','اللَّهُ لَا إِلَٰهَ إِلَّا هُوَ الْحَيُّ الْقَيُّومُ ۚ لَا تَأْخُذُهُ سِنَةٌ وَلَا نَوْمٌ ۚ لَهُ مَا فِي السَّمَاوَاتِ وَمَا فِي الْأَرْضِ ۗ مَنْ ذَا الَّذِي يَشْفَعُ عِنْدَهُ إِلَّا بِإِذْنِهِ ۚ يَعْلَمُ مَا بَيْنَ أَيْدِيهِمْ وَمَا خَلْفَهُمْ ۖ وَلَا يُحِيطُونَ بِشَيْءٍ مِنْ عِلْمِهِ إِلَّا بِمَا شَاءَ ۚ وَسِعَ كُرْسِيُّهُ السَّمَاوَاتِ وَالْأَرْضَ ۖ وَلَا يَئُودُهُ حِفْظُهُمَا ۚ وَهُوَ الْعَلِيُّ الْعَظِيمُ','البقرة: 255',1),
  Dhikr('morning_2','أذكار الصباح','سيد الاستغفار','اللَّهُمَّ أَنْتَ رَبِّي لَا إِلَهَ إِلَّا أَنْتَ، خَلَقْتَنِي وَأَنَا عَبْدُكَ، وَأَنَا عَلَى عَهْدِكَ وَوَعْدِكَ مَا اسْتَطَعْتُ، أَعُوذُ بِكَ مِنْ شَرِّ مَا صَنَعْتُ، أَبُوءُ لَكَ بِنِعْمَتِكَ عَلَيَّ، وَأَبُوءُ بِذَنْبِي فَاغْفِرْ لِي، فَإِنَّهُ لَا يَغْفِرُ الذُّنُوبَ إِلَّا أَنْتَ','صحيح البخاري',1),
  Dhikr('morning_3','أذكار الصباح','رضيت بالله رباً','رَضِيتُ بِاللَّهِ رَبًّا، وَبِالْإِسْلَامِ دِينًا، وَبِمُحَمَّدٍ ﷺ نَبِيًّا','أبو داود والترمذي',3),
  Dhikr('morning_4','أذكار الصباح','التسبيح','سُبْحَانَ اللَّهِ وَبِحَمْدِهِ','صحيح مسلم',100),
  Dhikr('evening_1','أذكار المساء','آية الكرسي','اللَّهُ لَا إِلَٰهَ إِلَّا هُوَ الْحَيُّ الْقَيُّومُ ۚ لَا تَأْخُذُهُ سِنَةٌ وَلَا نَوْمٌ ۚ لَهُ مَا فِي السَّمَاوَاتِ وَمَا فِي الْأَرْضِ ۗ مَنْ ذَا الَّذِي يَشْفَعُ عِنْدَهُ إِلَّا بِإِذْنِهِ ۚ يَعْلَمُ مَا بَيْنَ أَيْدِيهِمْ وَمَا خَلْفَهُمْ ۖ وَلَا يُحِيطُونَ بِشَيْءٍ مِنْ عِلْمِهِ إِلَّا بِمَا شَاءَ ۚ وَسِعَ كُرْسِيُّهُ السَّمَاوَاتِ وَالْأَرْضَ ۖ وَلَا يَئُودُهُ حِفْظُهُمَا ۚ وَهُوَ الْعَلِيُّ الْعَظِيمُ','البقرة: 255',1),
  Dhikr('evening_2','أذكار المساء','أمسينا وأمسى الملك لله','أَمْسَيْنَا وَأَمْسَى الْمُلْكُ لِلَّهِ، وَالْحَمْدُ لِلَّهِ، لَا إِلَهَ إِلَّا اللَّهُ وَحْدَهُ لَا شَرِيكَ لَهُ','صحيح مسلم',1),
  Dhikr('evening_3','أذكار المساء','رضيت بالله رباً','رَضِيتُ بِاللَّهِ رَبًّا، وَبِالْإِسْلَامِ دِينًا، وَبِمُحَمَّدٍ ﷺ نَبِيًّا','أبو داود والترمذي',3),
  Dhikr('evening_4','أذكار المساء','التسبيح','سُبْحَانَ اللَّهِ وَبِحَمْدِهِ','صحيح مسلم',100),
  Dhikr('after_1','بعد الصلاة','الاستغفار','أَسْتَغْفِرُ اللَّهَ','صحيح مسلم',3),
  Dhikr('after_2','بعد الصلاة','اللهم أنت السلام','اللَّهُمَّ أَنْتَ السَّلَامُ وَمِنْكَ السَّلَامُ، تَبَارَكْتَ يَا ذَا الْجَلَالِ وَالْإِكْرَامِ','صحيح مسلم',1),
  Dhikr('after_3','بعد الصلاة','التسبيح والتحميد والتكبير','سُبْحَانَ اللَّهِ','صحيح البخاري ومسلم',33),
  Dhikr('sleep_1','أذكار النوم','باسمك اللهم أموت وأحيا','بِاسْمِكَ اللَّهُمَّ أَمُوتُ وَأَحْيَا','صحيح البخاري',1),
  Dhikr('sleep_2','أذكار النوم','آخر آيتين من البقرة','آمَنَ الرَّسُولُ بِمَا أُنْزِلَ إِلَيْهِ مِنْ رَبِّهِ وَالْمُؤْمِنُونَ ۚ كُلٌّ آمَنَ بِاللَّهِ وَمَلَائِكَتِهِ وَكُتُبِهِ وَرُسُلِهِ لَا نُفَرِّقُ بَيْنَ أَحَدٍ مِنْ رُسُلِهِ ۚ وَقَالُوا سَمِعْنَا وَأَطَعْنَا غُفْرَانَكَ رَبَّنَا وَإِلَيْكَ الْمَصِيرُ','البقرة: 285-286',1),
];

class _CategoryItem {
  final String title;
  final String subtitle;
  final IconData icon;

  const _CategoryItem(this.title, this.subtitle, this.icon);
}

class AzkarApp extends StatefulWidget {
  const AzkarApp({super.key});
  @override State<AzkarApp> createState() => _AzkarAppState();
}
class _AzkarAppState extends State<AzkarApp> {
  int tab = 0, tasbeeh = 0;
  String selectedCategory = 'أذكار الصباح';
  bool dark = false;
  Set<String> favorites = {};
  Map<String,int> counts = {};
  late SharedPreferences prefs;
  bool ready = false;
  @override void initState() { super.initState(); _load(); }
  Future<void> _load() async {
    prefs = await SharedPreferences.getInstance();
    favorites = (prefs.getStringList('favorites') ?? []).toSet();
    tasbeeh = prefs.getInt('tasbeeh') ?? 0;
    for (final d in adhkar) { counts[d.id] = prefs.getInt('count_${d.id}') ?? 0; }
    if (mounted) setState(() => ready = true);
  }
  Future<void> _count(Dhikr d) async { final n = (counts[d.id] ?? 0) + 1; setState(() => counts[d.id] = n); await prefs.setInt('count_${d.id}', n); }
  Future<void> _favorite(Dhikr d) async { setState(() { favorites.contains(d.id) ? favorites.remove(d.id) : favorites.add(d.id); }); await prefs.setStringList('favorites', favorites.toList()); }
  Future<void> _tasbeeh() async { setState(() => tasbeeh++); await prefs.setInt('tasbeeh', tasbeeh); }
  Future<void> _reset() async { setState(() { tasbeeh = 0; }); await prefs.setInt('tasbeeh', 0); }
  @override Widget build(BuildContext context) {
    final bg = dark ? const Color(0xFF102B27) : cream;
    final fg = dark ? cream : ink;
    return MaterialApp(debugShowCheckedModeBanner:false, title:'أذكار', theme:ThemeData(useMaterial3:true, scaffoldBackgroundColor:bg, colorScheme:ColorScheme.fromSeed(seedColor:green, brightness:dark?Brightness.dark:Brightness.light), fontFamily:null), home: Directionality(textDirection:TextDirection.rtl, child: Scaffold(body: ready ? SafeArea(child: _page(bg,fg)) : const Center(child:CircularProgressIndicator(color:green)), bottomNavigationBar: ready ? _nav() : null)));
  }
  Widget _page(Color bg, Color fg) => IndexedStack(index:tab, children:[_home(fg),_categories(fg),_tasbeehPage(fg),_favorites(fg),_settings(fg)]);
  Widget _nav() => ClipRRect(borderRadius:const BorderRadius.vertical(top:Radius.circular(25)), child: BackdropFilter(filter:ImageFilter.blur(sigmaX:18,sigmaY:18), child: Container(decoration:BoxDecoration(color:green.withOpacity(.96), border:Border(top:BorderSide(color:Colors.white.withOpacity(.18)))), padding:const EdgeInsets.only(top:8,bottom:8), child: Row(mainAxisAlignment:MainAxisAlignment.spaceAround, children:[_navItem(Icons.home_rounded,'الرئيسية',0),_navItem(Icons.menu_book_rounded,'الأذكار',1),_navItem(Icons.radio_button_checked_rounded,'التسبيح',2),_navItem(Icons.bookmark_rounded,'المفضلة',3),_navItem(Icons.tune_rounded,'الإعدادات',4)]))));
  Widget _navItem(IconData icon,String label,int i) => InkWell(onTap:()=>setState(()=>tab=i), borderRadius:BorderRadius.circular(18), child:AnimatedContainer(duration:const Duration(milliseconds:220), padding:EdgeInsets.symmetric(horizontal:tab==i?13:9,vertical:8), decoration:BoxDecoration(color:tab==i?Colors.white.withOpacity(.16):Colors.transparent,borderRadius:BorderRadius.circular(18)), child:Column(mainAxisSize:MainAxisSize.min,children:[Icon(icon,color:tab==i?cream:cream.withOpacity(.65),size:21),const SizedBox(height:3),Text(label,style:TextStyle(color:cream.withOpacity(tab==i?1:.72),fontSize:10,fontWeight:tab==i?FontWeight.bold:FontWeight.w500))])));
  Widget _header(String eyebrow,String title,Color fg,{Widget? trailing}) => Padding(padding:const EdgeInsets.fromLTRB(22,18,22,18), child:Row(children:[Expanded(child:Column(crossAxisAlignment:CrossAxisAlignment.start,children:[Text(eyebrow,style:TextStyle(color:green.withOpacity(.75),fontSize:12,fontWeight:FontWeight.w700)),const SizedBox(height:5),Text(title,style:TextStyle(color:fg,fontSize:27,fontWeight:FontWeight.w900,letterSpacing:-.5))])),if(trailing!=null) trailing]));
  Widget _home(Color fg) {
    final done = adhkar.where((d)=>(counts[d.id]??0)>=d.repeat).length;
    final progress = done/adhkar.length;
    return ListView(padding:EdgeInsets.zero,children:[_header('السَّلَامُ عَلَيْكُم','رفيق ذِكرك',fg,trailing:Container(width:44,height:44,decoration:BoxDecoration(color:green.withOpacity(.1),shape:BoxShape.circle),child:const Icon(Icons.auto_awesome_rounded,color:green))),
      Container(margin:const EdgeInsets.symmetric(horizontal:18),padding:const EdgeInsets.all(22),decoration:BoxDecoration(color:green,borderRadius:BorderRadius.circular(27),boxShadow:[BoxShadow(color:green.withOpacity(.18),blurRadius:22,offset:const Offset(0,10))]),child:Column(crossAxisAlignment:CrossAxisAlignment.start,children:[const Text('وَاذْكُرْ رَبَّكَ كَثِيرًا',style:TextStyle(color:cream,fontSize:23,fontWeight:FontWeight.bold)),const SizedBox(height:7),Text('اجعل لسانك رطباً بذكر الله',style:TextStyle(color:cream.withOpacity(.78),fontSize:13)),const SizedBox(height:22),Row(children:[Expanded(child:Column(crossAxisAlignment:CrossAxisAlignment.start,children:[Text('إنجازك اليوم',style:TextStyle(color:cream.withOpacity(.75),fontSize:12)),const SizedBox(height:5),Text('$done / ${adhkar.length} ذكر',style:const TextStyle(color:cream,fontSize:19,fontWeight:FontWeight.bold))])),SizedBox(width:62,height:62,child:Stack(fit:StackFit.expand,children:[CircularProgressIndicator(value:progress,strokeWidth:5,backgroundColor:Colors.white24,valueColor:const AlwaysStoppedAnimation(cream)),Center(child:Text('${(progress*100).round()}%',style:const TextStyle(color:cream,fontSize:12,fontWeight:FontWeight.bold)))]))]),const SizedBox(height:17),ClipRRect(borderRadius:BorderRadius.circular(20),child:LinearProgressIndicator(value:progress,minHeight:6,backgroundColor:Colors.white24,color:cream))])),
      Padding(padding:const EdgeInsets.fromLTRB(22,25,22,12),child:Row(mainAxisAlignment:MainAxisAlignment.spaceBetween,children:[Text('ابدأ بالذكر',style:TextStyle(color:fg,fontSize:19,fontWeight:FontWeight.w900)),Text('عرض الكل',style:const TextStyle(color:green,fontSize:12,fontWeight:FontWeight.bold))])),
      ..._categoryTiles(fg), const SizedBox(height:22), Center(child:Text('صُنع بعناية  •  lnx-iyad',style:TextStyle(color:muted.withOpacity(.9),fontSize:11,fontWeight:FontWeight.w700))),const SizedBox(height:18)]);
  }
  List<Widget> _categoryTiles(Color fg) {
    final items = <_CategoryItem>[
      _CategoryItem('أذكار الصباح', 'ابدأ يومك بذكر الله', Icons.wb_sunny_rounded),
      _CategoryItem('أذكار المساء', 'اختم يومك بالطمأنينة', Icons.nights_stay_rounded),
      _CategoryItem('بعد الصلاة', 'أذكار دبر الصلوات', Icons.mosque_rounded),
      _CategoryItem('أذكار النوم', 'اختم يومك بالذكر', Icons.bedtime_rounded),
    ];

    return items.map((item) {
      return Padding(
        padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 5),
        child: Material(
          color: Colors.transparent,
          child: InkWell(
            borderRadius: BorderRadius.circular(20),
            onTap: () {
              setState(() => selectedCategory = item.title);
              _openCategory(item.title);
            },
            child: Container(
              padding: const EdgeInsets.all(15),
              decoration: BoxDecoration(
                color: dark ? const Color(0xFF1B3A35) : Colors.white.withOpacity(.8),
                borderRadius: BorderRadius.circular(20),
                border: Border.all(color: green.withOpacity(.08)),
              ),
              child: Row(
                children: [
                  Container(
                    width: 47,
                    height: 47,
                    decoration: BoxDecoration(
                      color: green.withOpacity(.1),
                      borderRadius: BorderRadius.circular(15),
                    ),
                    child: Icon(item.icon, color: green),
                  ),
                  const SizedBox(width: 13),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(item.title, style: TextStyle(color: fg, fontWeight: FontWeight.w800, fontSize: 15)),
                        const SizedBox(height: 4),
                        Text(item.subtitle, style: const TextStyle(color: muted, fontSize: 11)),
                      ],
                    ),
                  ),
                  const Icon(Icons.arrow_back_ios_new_rounded, color: green, size: 15),
                ],
              ),
            ),
          ),
        ),
      );
    }).toList(growable: false);
  }
  Widget _categories(Color fg) => Column(children:[_header('مكتبة الأذكار','اختر وردك',fg),Expanded(child:ListView(children:_categoryTiles(fg)))]);
  void _openCategory(String cat) { Navigator.push(context,MaterialPageRoute(builder:(_)=>Directionality(textDirection:TextDirection.rtl,child:DhikrListPage(category:cat, dark:dark, counts:counts, favorites:favorites, onCount:_count, onFavorite:_favorite)))); }
  Widget _tasbeehPage(Color fg) {
    return Column(
      children: [
        _header('سبّح واستغفر', 'المسبحة الإلكترونية', fg),
        const Spacer(),
        Text(
          'سُبْحَانَ اللَّهِ وَبِحَمْدِهِ',
          style: TextStyle(color: fg, fontSize: 21, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 28),
        GestureDetector(
          onTap: _tasbeeh,
          child: Container(
            width: 230,
            height: 230,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: green,
              boxShadow: [
                BoxShadow(color: green.withOpacity(.25), blurRadius: 35, offset: const Offset(0, 15)),
              ],
              border: Border.all(color: cream.withOpacity(.65), width: 7),
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text('$tasbeeh', style: const TextStyle(color: cream, fontSize: 58, fontWeight: FontWeight.w900)),
                Text('اضغط للتسبيح', style: TextStyle(color: cream.withOpacity(.75), fontSize: 13)),
              ],
            ),
          ),
        ),
        const SizedBox(height: 22),
        const Text('كل ضغطة تُحفظ تلقائياً', style: TextStyle(color: muted, fontSize: 12)),
        const Spacer(),
        Padding(
          padding: const EdgeInsets.only(bottom: 25),
          child: OutlinedButton.icon(
            onPressed: _reset,
            icon: const Icon(Icons.refresh_rounded),
            label: const Text('تصفير العداد'),
            style: OutlinedButton.styleFrom(
              foregroundColor: green,
              side: const BorderSide(color: green),
              padding: const EdgeInsets.symmetric(horizontal: 22, vertical: 13),
            ),
          ),
        ),
      ],
    );
  }
  Widget _favorites(Color fg) { final list=adhkar.where((d)=>favorites.contains(d.id)).toList(); return Column(children:[_header('احفظ ما تحب','أذكاري المفضلة',fg),Expanded(child:list.isEmpty?const _Empty(icon:Icons.bookmark_border_rounded,title:'لا توجد أذكار محفوظة',subtitle:'أضف الأذكار إلى مفضلتك لتصل إليها هنا'):ListView(padding:const EdgeInsets.symmetric(horizontal:16),children:list.map((d)=>_miniDhikr(d,fg)).toList()))]); }
  Widget _miniDhikr(Dhikr d,Color fg)=>Card(color:dark?const Color(0xFF1B3A35):Colors.white,elevation:0,shape:RoundedRectangleBorder(borderRadius:BorderRadius.circular(18)),child:ListTile(title:Text(d.title,style:TextStyle(color:fg,fontWeight:FontWeight.bold)),subtitle:Text(d.text,maxLines:2,overflow:TextOverflow.ellipsis,style:TextStyle(color:fg.withOpacity(.7))),trailing:IconButton(onPressed:()=>_favorite(d),icon:const Icon(Icons.bookmark,color:green)),onTap:()=>_openCategory(d.category)));
  Widget _settings(Color fg)=>Column(children:[_header('تجربتك','الإعدادات',fg),Container(margin:const EdgeInsets.all(18),padding:const EdgeInsets.all(18),decoration:BoxDecoration(color:dark?const Color(0xFF1B3A35):Colors.white,borderRadius:BorderRadius.circular(22)),child:Column(children:[SwitchListTile(contentPadding:EdgeInsets.zero,value:dark,activeColor:green,title:Text('الوضع الداكن',style:TextStyle(color:fg,fontWeight:FontWeight.bold)),subtitle:const Text('مظهر هادئ للقراءة ليلاً',style:TextStyle(color:muted,fontSize:11)),onChanged:(v)=>setState(()=>dark=v)),const Divider(color:Color(0x1A00594E)),ListTile(contentPadding:EdgeInsets.zero,leading:const Icon(Icons.info_outline_rounded,color:green),title:Text('عن التطبيق',style:TextStyle(color:fg,fontWeight:FontWeight.bold)),subtitle:const Text('أذكار يومية تعمل دون إنترنت',style:TextStyle(color:muted,fontSize:11)),onTap:()=>showAboutDialog(context:context,applicationName:'أذكار',applicationVersion:'1.0.0',applicationLegalese:'تطوير lnx-iyad')),ListTile(contentPadding:EdgeInsets.zero,leading:const Icon(Icons.code_rounded,color:green),title:Text('المطوّر',style:TextStyle(color:fg,fontWeight:FontWeight.bold)),subtitle:const Text('lnx-iyad',style:TextStyle(color:muted,fontSize:11)))])),const Spacer(),const Text('بُني ليكون الذكر أقرب إليك',style:TextStyle(color:muted,fontSize:12)),const SizedBox(height:8),const Text('lnx-iyad',style:TextStyle(color:green,fontSize:15,fontWeight:FontWeight.w900,letterSpacing:1.2)),const SizedBox(height:25)]);
}

class DhikrListPage extends StatefulWidget {
  final String category; final bool dark; final Map<String,int> counts; final Set<String> favorites; final Future<void> Function(Dhikr) onCount,onFavorite;
  const DhikrListPage({super.key,required this.category,required this.dark,required this.counts,required this.favorites,required this.onCount,required this.onFavorite});
  @override State<DhikrListPage> createState()=>_DhikrListPageState();
}
class _DhikrListPageState extends State<DhikrListPage> {
  @override Widget build(BuildContext context) { final list=adhkar.where((d)=>d.category==widget.category).toList(); final fg=widget.dark?cream:ink; return Scaffold(backgroundColor:widget.dark?const Color(0xFF102B27):cream,appBar:AppBar(backgroundColor:Colors.transparent,foregroundColor:fg,title:Text(widget.category,style:const TextStyle(fontWeight:FontWeight.w900)),centerTitle:true),body:ListView.separated(padding:const EdgeInsets.all(16),itemCount:list.length,separatorBuilder:(_,__)=>const SizedBox(height:12),itemBuilder:(context,i){final d=list[i];final n=widget.counts[d.id]??0;final done=n>=d.repeat;return Container(padding:const EdgeInsets.all(18),decoration:BoxDecoration(color:widget.dark?const Color(0xFF1B3A35):Colors.white,borderRadius:BorderRadius.circular(22),border:Border.all(color:green.withOpacity(.08))),child:Column(crossAxisAlignment:CrossAxisAlignment.start,children:[Row(children:[Expanded(child:Text(d.title,style:TextStyle(color:fg,fontSize:16,fontWeight:FontWeight.w900))),IconButton(onPressed:()async{await widget.onFavorite(d);if(mounted)setState((){});},icon:Icon(widget.favorites.contains(d.id)?Icons.bookmark:Icons.bookmark_border,color:green))]),const SizedBox(height:8),Text(d.text,textAlign:TextAlign.justify,style:TextStyle(color:fg,fontSize:19,height:1.9)),const SizedBox(height:12),Text(d.reference,style:const TextStyle(color:muted,fontSize:11)),const SizedBox(height:13),Row(children:[Expanded(child:Text('التكرار: ${n.clamp(0,d.repeat)} / ${d.repeat}',style:TextStyle(color:fg,fontWeight:FontWeight.bold,fontSize:12))),FilledButton(onPressed:done?null:()async{await widget.onCount(d);if(mounted)setState((){});},style:FilledButton.styleFrom(backgroundColor:green,disabledBackgroundColor:green.withOpacity(.18),foregroundColor:cream),child:Text(done?'اكتمل ✓':'تسبيح +1'))]) ]));}) ); }
}
class _Empty extends StatelessWidget {final IconData icon;final String title,subtitle;const _Empty({required this.icon,required this.title,required this.subtitle});@override Widget build(BuildContext context)=>Center(child:Padding(padding:const EdgeInsets.all(30),child:Column(mainAxisSize:MainAxisSize.min,children:[Icon(icon,color:green,size:50),const SizedBox(height:14),Text(title,style:const TextStyle(color:ink,fontSize:17,fontWeight:FontWeight.bold)),const SizedBox(height:7),Text(subtitle,textAlign:TextAlign.center,style:const TextStyle(color:muted,fontSize:12))])));}
