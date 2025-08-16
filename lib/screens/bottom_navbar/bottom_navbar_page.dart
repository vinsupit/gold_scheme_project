import 'package:flutter/material.dart';
import 'package:gold_scheme_project/screens/drawer/drawer.dart';
import 'package:gold_scheme_project/screens/home/ui/page/home_page.dart';
import 'package:gold_scheme_project/screens/payment/payment_page/ui/payment_page.dart';
import 'package:gold_scheme_project/screens/scheme/scheme_page/ui/schemedetails_firstpage.dart';

import 'package:gold_scheme_project/widgets/appbar.dart';

class BottomNavigationBarExample extends StatefulWidget {
  final int initialIndex;
  const BottomNavigationBarExample({Key? key,  this.initialIndex = 0 }) : super(key: key);

  @override
  State<BottomNavigationBarExample> createState() =>
      _BottomNavigationBarExampleState();
}

class _BottomNavigationBarExampleState
    extends State<BottomNavigationBarExample> {
  int _selectedIndex = 0;
  final List<int> _pageStack = [0];
  final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey<ScaffoldState>();

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
      if (!_pageStack.contains(index)) {
        _pageStack.add(index);
      }
    });
  }


  void _navigateToPreviousPage() {
    if (_pageStack.length > 1) {
      _pageStack.removeLast();
      setState(() {
        _selectedIndex = _pageStack.last;
      });
    } else {
      Navigator.pop(context);
    }
  }
 @override
  void initState() {
    super.initState();
    _selectedIndex = widget.initialIndex;
  }
  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        key: _scaffoldKey,
        drawer:const Drawer(
          child:DrawerPage(),
        ),
        appBar: AppBarDesign(
          onNavigationSelected:_onItemTapped,
          onTap: () {
            _navigateToPreviousPage();
          },
          showDrawerIcon: _selectedIndex == 0 || _selectedIndex == 1 || _selectedIndex ==2 || _selectedIndex == 3,
            drawerOnTap:(){
              _scaffoldKey.currentState?.openDrawer();
            }
        ),
        body: _getPage(_selectedIndex),
        bottomNavigationBar: SizedBox(
          height: 90,
          child: BottomNavigationBar(
            type: BottomNavigationBarType.fixed,
            backgroundColor: Colors.white,
            selectedItemColor: Colors.red,
            unselectedItemColor: Colors.orange,
            selectedFontSize: 15,
            unselectedFontSize: 15,
            currentIndex: _selectedIndex,
            onTap: _onItemTapped,
            items: const [
              BottomNavigationBarItem(
                label: 'Home',
                icon: ImageIcon(
                  AssetImage("images/home.png"),
                ),
              ),
              BottomNavigationBarItem(
                label: 'Schemes',
                icon: Icon(Icons.currency_rupee_rounded),
              ),
              BottomNavigationBarItem(
                label: 'Payment',
                icon: Icon(Icons.payment),
              ),],
          ),
        ),
      ),
    );
  }

  Widget _getPage(int index) {
    switch (index) {
      case 0:
        return HomePage(onNavigationSelected: _onItemTapped);
      case 1:
        return const SchemePage();
      case 2:
        return const PaymentTypes();
      default:
        return Container();
    }
  }
}
