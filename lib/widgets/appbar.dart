import 'package:flutter/material.dart';
import 'package:gold_scheme_project/screens/aboutshop/ui/about_shop_page.dart';
import 'package:gold_scheme_project/screens/select_location/ui/select_location_page.dart';
import 'package:gold_scheme_project/screens/shopName/ui/shop_name_page.dart';

class AppBarDesign extends StatelessWidget implements PreferredSizeWidget {
  final void Function() onTap;
  final void Function()? drawerOnTap;
  final bool showDrawerIcon;
  final void Function(int)? onNavigationSelected;
  const AppBarDesign(
      {super.key,
      required this.onTap,
      this.onNavigationSelected,
      this.showDrawerIcon = false,
      this.drawerOnTap});

  @override
  Widget build(BuildContext context) {
    return AppBar(
      automaticallyImplyLeading: false,
      backgroundColor: Colors.white,
      leading: Padding(
        padding: const EdgeInsets.only(top: 10),
        child: showDrawerIcon && drawerOnTap != null
            ? IconButton(
                icon: const Icon(
                  Icons.sort,
                  size: 30,
                  color: Colors.black54,
                ),
                onPressed: drawerOnTap,
              )
            : IconButton(
                icon: const Icon(Icons.arrow_circle_left_outlined,
                    size: 30, color: Colors.black54),
                onPressed: onTap,
              ),
      ),
      title: Padding(
        padding: const EdgeInsets.only(left: 19.0, top: 15.0),
        child: Column(
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                Column(
                  children: [
                    SizedBox(
                      width: 143,
                      child: FittedBox(
                        fit: BoxFit.scaleDown,
                        child: Center(
                          child: Text(
                            "${ShopNamePage.shopName}",
                            style: const TextStyle(
                              fontFamily: 'Montserrat',
                              fontSize: 18,
                              fontWeight: FontWeight.w700,
                              color: Color(0XFFFF2121),
                            ),
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(
                      height: 7,
                    ),
                    Text(
                      '${LocationPage.location}',
                      style: const TextStyle(
                          fontFamily: 'Montserrat',
                          fontSize: 18,
                          fontWeight: FontWeight.w600,
                          color: Color(0XFF666666)),
                    ),
                  ],
                ),
                const SizedBox(
                  width: 47,
                ),
                InkWell(
                  onTap: (){
                    Navigator.of(context).push(MaterialPageRoute(builder:
                        (context)=>const AboutShopPage()));
                  },
                  child:  SizedBox(
                    height: 50.0,
                    width: 50,
                    child: CircleAvatar(
                      radius: 50,
                      backgroundColor: Colors.white,
                      child:Image.network(
                        ShopNamePage.img ?? "",
                        fit: BoxFit.cover,
                      ),
                    ),
                  ),
                ),
                // InkWell(
                //   onTap: () {
                //     Navigator.of(context).push(MaterialPageRoute(
                //         builder: (context) => const AboutShopPage()));
                //   },
                //   child: const SizedBox(
                //     height: 50.0,
                //     width: 50,
                //     child: CircleAvatar(
                //       radius: 50,
                //       backgroundColor: Colors.white,
                //       backgroundImage: AssetImage('images/bishallmark.png'),
                //     ),
                //   ),
                // ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(80);
}
