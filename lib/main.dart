import 'package:assigment7/homepage.dart';
import 'package:assigment7/secondpage.dart';
import 'package:assigment7/thirdpage.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      home: const MainPage(title: 'Flutter Demo Home Page'),
    );
  }
}

class MainPage extends StatefulWidget {
  const MainPage({super.key, required this.title});
  final String title;
  @override
  State<MainPage> createState() => _MainPageState();
}

class _MainPageState extends State<MainPage> {
int _currentIndex = 0;
  var pages = <Widget>[Homepage(), Secondpage(), Thirdpage()];
  @override
  Widget build(BuildContext context) {
    
    return Scaffold(
      appBar: AppBar(
       
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: Text(widget.title),
      ),
      body: pages[_currentIndex],
      bottomNavigationBar: BottomNavigationBar(items: btnNaveitems(),onTap: (index) => setState(() 
      {
        _currentIndex = index;
      })
    ));

    
    }
    List<BottomNavigationBarItem> btnNaveitems() {
      var itemIcons = [
        Icons.home,
        Icons.search,
        Icons.settings,
      ];
      var itemLabels = [
        'Home',
        'Search',
        'Settings',
      ];
      var bgColors = [
        Colors.red,
        Colors.green,
        Colors.blue,
      ]; 
      return List.generate(itemLabels.length, (index) =>
      BottomNavigationBarItem(
        icon: Icon(itemIcons[index]),
        label: itemLabels[index],
        backgroundColor: bgColors[index],
      ));
  }
}
