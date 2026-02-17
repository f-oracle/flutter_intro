import 'package:flutter/material.dart';
import 'package:flutter_beginner_class/pages/home_page.dart';
import 'package:flutter_beginner_class/pages/profile_page.dart';
import 'package:flutter_beginner_class/pages/settings_page.dart';


class FirstPage extends StatefulWidget {
   const FirstPage({super.key});

  @override
  State<FirstPage> createState() => _FirstPageState();
}

class _FirstPageState extends State<FirstPage> {
// this keeps track of the current page to display
int _selectedIndex = 0;

// this method updates the new selected index
void _navigateBottomBar(int index){
  setState(() {
    _selectedIndex = index;
  });
}

final List _pages =[
  //homepage
    HomePage(),

    // profile
    ProfilePage(),

    //settinspage
    SettingsPage(),
];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("1st Page")),
      body: _pages[_selectedIndex],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectedIndex,
        onTap: _navigateBottomBar,
        items: [
          BottomNavigationBarItem(
            icon: Icon(Icons.home), 
            label: 'Home',
            ),
             BottomNavigationBarItem(
            icon: Icon(Icons.person), 
            label: 'Profile',
            ),
             BottomNavigationBarItem(
            icon: Icon(Icons.settings), 
            label: 'Settings',
            ),
            ],
      ),
    );
  }
}
