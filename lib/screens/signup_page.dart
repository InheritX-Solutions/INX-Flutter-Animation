import 'package:animation_example/widgets/custom_textfield.dart';
import 'package:animation_example/widgets/my_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:google_fonts/google_fonts.dart';

class SignUpPage extends StatefulWidget {
  const SignUpPage({super.key});

  @override
  State<SignUpPage> createState() => _SignUpPageState();
}

class _SignUpPageState extends State<SignUpPage>
    with SingleTickerProviderStateMixin {
  var emailController = TextEditingController();
  var passController = TextEditingController();
  var confPassController = TextEditingController();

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

  bool isConPassObSecure = true;
  Icon secureConPassIcon = Icon(Icons.remove_red_eye);

  void toggleConPassIcon() {
    setState(() {
      isConPassObSecure = !isConPassObSecure;
      isConPassObSecure
          ? secureConPassIcon = Icon(Icons.remove_red_eye)
          : secureConPassIcon = Icon(Icons.remove_red_eye_outlined);
    });
  }

  late AnimationController _controller;
  late List<Animation<Offset>> _animations;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: const Duration(milliseconds: 300),
      vsync: this,
    );

    final childCount = 11; // total widgets in the column
    final intervalStep = 1.0 / childCount;

    _animations = List.generate(childCount, (index) {
      return Tween<Offset>(begin: Offset(1, 0), end: Offset.zero).animate(
        CurvedAnimation(
          parent: _controller,
          curve: Interval(index * intervalStep, 1.0, curve: Curves.easeOut),
        ),
      );
    });

    _controller.forward();
  }

  @override
  Widget build(BuildContext context) {
    timeDilation = 4.0;

    var size = MediaQuery.of(context).size;

    return SingleChildScrollView(
      child: Container(
        margin: EdgeInsets.only(left: 5, right: 5),
        padding: EdgeInsets.symmetric(horizontal: 20, vertical: 20),
        height: 700,
        width: size.width,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(20),
        ),
        child: Column(
          // shrinkWrap: true,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              'SignUp',
              style: GoogleFonts.mulish(
                fontSize: 30,
                fontWeight: FontWeight.w900,
              ),
            ),
            SizedBox(height: 10),
            Image.asset(
              'assets/vector.webp',
              // height: 200,
              // width: double.infinity,
              // fit: BoxFit.cover,
            ),
            SizedBox(height: 20),
            Form(
              key: _formKey,
              child: SingleChildScrollView(
                child: IntrinsicHeight(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: _buildAnimatedFormFields(),
                  ),
                ),
              ),
            ),
            Spacer(),
            SubmitButton(
              hint: 'SignUp',
              onTap: () {
                // if (_formKey.currentState!.validate()) {}
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text('not available at the moment'),
                    duration: Duration(milliseconds: 1000),
                    padding: EdgeInsets.all(8),
                    backgroundColor: Colors.redAccent.shade200,
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }

  List<Widget> _buildAnimatedFormFields() {
    final children = [
      Text(
        'email',
        style: TextStyle(fontSize: 15, fontWeight: FontWeight.w600),
      ),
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
      SizedBox(height: 8),
      Text(
        'password',
        style: TextStyle(fontSize: 15, fontWeight: FontWeight.w600),
      ),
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
      SizedBox(height: 8),
      Text(
        'confirm password',
        style: TextStyle(fontSize: 15, fontWeight: FontWeight.w600),
      ),
      SizedBox(height: 8),
      CustomTextField(
        hint: 'confirm your password',
        suffixIcon: Icon(Icons.lock),
        controller: confPassController,
        onToggle: toggleConPassIcon,
        secure: isConPassObSecure,
        obSecureIcon: secureConPassIcon,
        isObSecure: true,
        validator: (val) {
          if (val!.isEmpty) {
            return 'plz confirm the password';
          }
          if (val != passController.text) {
            return 'passwords not matching';
          }
          return null;
        },
      ),
    ];

    return List.generate(children.length, (index) {
      return SlideTransition(
        position: _animations[index],
        child: children[index],
      );
    });
  }
}
