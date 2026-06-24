import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:information_app/presentation/views/home_view.dart';

class CustomAppBar extends StatelessWidget {
  const CustomAppBar({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      top: false,
      child: Container(
        padding: EdgeInsets.only(top: 20), 
        decoration: BoxDecoration(
          border: Border(
            bottom: BorderSide(
              color: Colors.white.withValues(alpha: .3),
              width: .3,
            ),
          ),
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [Color(0xffB82A52), Color(0xff911C3A)],
          ),
        ),
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 10),
          child: SizedBox(
            width: double.infinity,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                GestureDetector(
                  onTap: () => HomeView.scaffoldKey.currentState?.openDrawer(),
                  child: CircleAvatar(
                    backgroundColor: Colors.white,
                    radius: 14,
                    backgroundImage: AssetImage('assets/no-image.png')
                  ),
                ),
                
                SvgPicture.asset('assets/frisbee.svg', width: 35, height: 35),
                Icon(Icons.settings_outlined,color: Colors.white,)
              ],
            ),
          ),
        ),
      ),
    );
  }
}
