import 'package:animation_example/widgets/custom_switch_button.dart';
import 'package:animation_example/screens/signin_page.dart';
import 'package:animation_example/screens/signup_page.dart';
import 'package:flutter/material.dart';

class Auth extends StatefulWidget {
  const Auth({super.key});

  @override
  State<Auth> createState() => _AuthState();
}

class _AuthState extends State<Auth> {

  int currentPage = 0;
  final PageController _pageController = PageController();

  @override
  Widget build(BuildContext context) {
    var size = MediaQuery.of(context).size;
    return Scaffold(
      backgroundColor: Colors.blue.shade100,
      body: SingleChildScrollView(
        child: SizedBox(
          height: size.height,
          width: size.width,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                height: 700,
                width: size.width,
                padding: EdgeInsets.symmetric(horizontal: 20),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(20)
                ),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(20),
                  child: PageView(
                    controller: _pageController,
                    onPageChanged: (i){
                      setState(() {
                        currentPage = i;
                      });
                    },
                    children: [SignInPage(),SignUpPage()],
                  ),
                ),
              ),
              SizedBox(height: 20,),
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 24,vertical: 10),
                child: AnimatedContainer(
                  height: 50,
                    width: 350,
                    duration: Duration(milliseconds: 100),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(15)
                  ),
                  child: Stack(
                    children: [
                      AnimatedAlign(
                          alignment: currentPage == 0 ? Alignment.centerLeft : Alignment.centerRight,
                          duration: Duration(milliseconds: 200),
                        curve: Curves.easeOutCirc,
                        child: Container(
                          height: 50,
                          width: 180,
                          decoration: BoxDecoration(
                            color: Colors.blueAccent,
                            borderRadius: BorderRadius.circular(15),
                            boxShadow: [
                              BoxShadow(
                                offset: Offset(currentPage == 0 ? -6 : 6, 0),
                                color: Colors.blue,
                                blurRadius: 10
                              ),
                            ],
                          ),
                        ),
                      ),
                      Row(
                        children: [
                          CustomSwitchButton(
                              label: 'signIn',
                              isActive: currentPage == 0,
                              onTap: (){
                                _pageController.animateToPage(0, duration: Duration(milliseconds: 100), curve: Curves.easeOutCirc);
                              },
                          ),
                          CustomSwitchButton(
                            label: 'signUp',
                            isActive: currentPage == 1,
                            onTap: (){
                              _pageController.animateToPage(1, duration: Duration(milliseconds: 100), curve: Curves.easeOutCirc);
                            },
                          )
                        ],
                      ),
                    ],
                  ),
                ),
              )
            ],
          ),
        ),
      )
    );
  }
}
