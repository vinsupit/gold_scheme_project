import 'package:flutter/material.dart';

class SliderDesign extends StatefulWidget {
  const SliderDesign({super.key});

  @override
  State<SliderDesign> createState() => _SliderDesignState();
}

class _SliderDesignState extends State<SliderDesign> {
  int currentIndex = 0;
  List imageList = [
    {"id": 1, "image_path": 'images/slider1.png'},
    {"id": 2, "image_path": 'images/slider2.png'},
    {"id": 3, "image_path": 'images/slider3.png'},
    {"id": 4, "image_path": 'images/slider4.png'},
    {"id": 5, "image_path": 'images/slider5.png'}
  ];
  final PageController _pageController = PageController();
  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        InkWell(
          onTap: () {
            debugPrint('$currentIndex');
          },
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 15),
            child: Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Stack(
                    children: [
                      SizedBox(
                        height: 200, // Adjust height as needed
                        child: PageView.builder(
                          controller: _pageController,
                          itemCount: imageList.length,
                          onPageChanged: (index) {
                            setState(() {
                              currentIndex = index;
                            });
                          },
                          itemBuilder: (context, index) {
                            return Image.asset(
                              imageList[index]['image_path']!,
                              fit: BoxFit.contain,
                              width: double.infinity,
                            );
                          },
                        ),
                      ),
                      Positioned(
                        bottom: 10,
                        left: 0,
                        right: 0,
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: imageList.asMap().entries.map((entry) {
                            return GestureDetector(
                              onTap: () => _pageController.animateToPage(
                                entry.key,
                                duration: Duration(milliseconds: 300),
                                curve: Curves.easeInOut,
                              ),
                              child: Container(
                                width: currentIndex == entry.key ? 16 : 8,
                                height: 8,
                                margin: const EdgeInsets.symmetric(horizontal: 4),
                                decoration: BoxDecoration(
                                  shape: BoxShape.circle,
                                  color: currentIndex == entry.key
                                      ? Colors.blue
                                      : Colors.grey,
                                ),
                              ),
                            );
                          }).toList(),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ),
        Positioned(
          bottom: 10,
          left: 0,
          right: 0,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: imageList.asMap().entries.map((entry) {
              return GestureDetector(
                onTap: () => _pageController.animateToPage(
                  entry.key, // Target page index
                  duration: Duration(milliseconds: 300), // Duration of the animation
                  curve: Curves.easeInOut, // Animation curve for smooth scrolling
                ),

                child: Container(
                  width: currentIndex == entry.key ? 18 : 7,
                  height: 9.0,
                  margin: const EdgeInsets.symmetric(
                    horizontal: 3.0,
                  ),
                ),
              );
            }).toList(),
          ),
        ),
      ],
    );
  }
}
