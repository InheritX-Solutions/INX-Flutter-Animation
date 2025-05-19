import 'package:animation_example/screens/auth.dart';
import 'package:animation_example/screens/home_page.dart';
import 'package:animation_example/widgets/custom_textfield.dart';
import 'package:animation_example/widgets/my_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:google_fonts/google_fonts.dart';

class SignInPage extends StatefulWidget {
  const SignInPage({super.key});

  @override
  State<SignInPage> createState() => _SignInPageState();
}

class _SignInPageState extends State<SignInPage> with SingleTickerProviderStateMixin {


  var emailController = TextEditingController();
  var passController = TextEditingController();

  final _formKey = GlobalKey<FormState>();

  bool isObSecure = true;
  Icon secureIcon = Icon(Icons.remove_red_eye);

  void togglePassIcon() {
    setState(() {
      isObSecure = !isObSecure;
      isObSecure
          ? secureIcon = Icon(Icons.remove_red_eye)
          : secureIcon = Icon(Icons.remove_red_eye_outlined);
    });
  }

  late AnimationController _controller;
  late List<Animation<Offset>> _animations;



  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: const Duration(milliseconds: 200),
      vsync: this,
    );

    final childCount = 8; // total widgets in the column
    final intervalStep = 1.0 / childCount;

    _animations = List.generate(childCount, (index) {
      return Tween<Offset>(
        begin: Offset(1, 0),
        end: Offset.zero,
      ).animate(CurvedAnimation(
        parent: _controller,
        curve: Interval(index * intervalStep, 1.0, curve: Curves.easeOut),
      ));
    });

    _controller.forward();
  }

  @override
  Widget build(BuildContext context) {
    timeDilation = 3.0;

    var size = MediaQuery.of(context).size;

    return SingleChildScrollView(
        child: Container(
          margin: EdgeInsets.only(right: 5,left: 5),
          padding: EdgeInsets.symmetric(horizontal: 20,vertical: 20),
          height: 700,
          width: size.width,
          decoration: BoxDecoration(
              color: Colors.white,
            borderRadius: BorderRadius.circular(20)
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                'SignIn',
                style: GoogleFonts.mulish(
                  fontSize: 30,
                  fontWeight: FontWeight.w900,
                ),
              ),
              SizedBox(height: 30,),
              Image.asset('assets/vector.webp',),
              SizedBox(height: 30,),
              Form(
                key: _formKey,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                          children: _buildAnimatedFormFields(),
              )),
              Spacer(),
              SubmitButton(hint: 'SignIn', onTap: (){
                if(_formKey.currentState!.validate()){
                  if(emailController.text == 'test@gmail.com' && passController.text == '123'){
                    Navigator.of(context).pushReplacement(_buildPageRoute());
                  }else{
                    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('not valid, try with \'email:test@gmail.com\' || pass:\'123\''),));
                  }
                }
              }),
            ],
          ),
        ),
    );
  }

  List<Widget> _buildAnimatedFormFields() {
    final children = [
      Text('email', style: TextStyle(fontSize: 15, fontWeight: FontWeight.w600)),
      SizedBox(height: 8),
      CustomTextField(
        hint: 'enter your mobile number',
        suffixIcon: Icon(Icons.alternate_email),
        controller: emailController,
        isObSecure: false,
        validator: (val) {
          if (val!.isEmpty) {
            return 'enter your email';
          }
          return null;
        },
      ),
      SizedBox(height: 10),
      Text('password', style: TextStyle(fontSize: 15, fontWeight: FontWeight.w600)),
      SizedBox(height: 8),
      CustomTextField(
        hint: 'enter your password',
        suffixIcon: Icon(Icons.lock),
        controller: passController,
        isObSecure: true,
        obSecureIcon: secureIcon,
        secure: isObSecure,
        onToggle: togglePassIcon,
        validator: (val) {
          if (val!.isEmpty) {
            return 'enter your password';
          }
          return null;
        },
      ),
      Align(
        alignment: Alignment.centerRight,
        child: Text(
          'forgot password?',
          style: TextStyle(color: Colors.blue, fontWeight: FontWeight.w500),
        ),
      ),
    ];

    return List.generate(children.length, (index) {
      return SlideTransition(
        position: _animations[index],
        child: children[index],
      );
    });
  }

  Route _buildPageRoute(){
    return PageRouteBuilder(
      pageBuilder: (context, animation, secondaryAnimation) => HomePage(),
      transitionsBuilder: (context, animation, secondaryAnimation, child) {
        const begin = Offset(0.0, 1.0);
        const end = Offset.zero;
        const curve = Curves.ease;

        var tween = Tween(begin: begin, end: end).chain(CurveTween(curve: curve));

        return SlideTransition(position: animation.drive(tween), child: child);
      },
    );
  }

}
