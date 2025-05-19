import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class SubmitButton extends StatelessWidget {
  const SubmitButton({
    super.key,
    required this.hint,
    required this.onTap
  });

  final String hint;
  final void Function() onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
        onTap: onTap,
        child: Container(
          height: 50,
          alignment: Alignment.center,
          decoration: BoxDecoration(
            color: Colors.blueAccent.shade200,
               // color: Theme.of(context).scaffoldBackgroundColor,
              borderRadius: BorderRadius.all(Radius.circular(14))
          ),
          child: Text(hint,style: GoogleFonts.openSans(
              fontSize: 18,
              fontWeight: FontWeight.w600,
            color: Colors.white
          ),),
        )
    );
  }
}