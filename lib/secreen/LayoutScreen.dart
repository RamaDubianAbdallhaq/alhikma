
import 'package:alhikma/secreen/VoiceComparePage.dart';
import 'package:curved_navigation_bar/curved_navigation_bar.dart';
import 'package:flutter/material.dart';



class LayoutScreen extends StatefulWidget {
  @override
  _LayoutScreenState createState() => _LayoutScreenState();
}

class _LayoutScreenState extends State<LayoutScreen> {
  int _page = 0;

  final List<Widget> _pages = [
    ComparePage(),
    ComparePage(),
    ComparePage(),
    ComparePage(),
  ];

  final List<IconData> _icons = [
    Icons.home,
    Icons.shopping_cart,
    Icons.favorite,
    Icons.person,
  ];




  @override
  Widget build(BuildContext context) {
   
  
        return Scaffold(
          body: _pages[_page],
          bottomNavigationBar: CurvedNavigationBar(
           
        
            height: 50, // ارتفاع أقل لتخفيف الحجم
            items: List.generate(_icons.length, (index) {
              final isSelected = index == _page;
              return AnimatedContainer(
                duration: Duration(milliseconds: 250),
                padding: EdgeInsets.all(isSelected ? 3 : 1),
                child: Icon(
                  _icons[index],
                  size: isSelected ? 24 : 20, // حجم أصغر قليلاً
                  color: isSelected
                      ? Colors.white // لون مميز للأيقونة المحددة
                      : const Color.fromARGB(255, 218, 110, 110) ,// حددة
                  shadows: isSelected
                      ? [
                    Shadow(
                      color: Colors.black.withOpacity(0.2),
                      blurRadius: 3,
                      offset: Offset(0, 2),
                    )
                  ]
                      : null,
                ),
              );
            }),
            animationCurve: Curves.easeInOut,
            animationDuration: Duration(milliseconds: 400),
            onTap: (index) {
              setState(() {
                _page = index;
              });
            },
          ),
        );
     
  }
}

