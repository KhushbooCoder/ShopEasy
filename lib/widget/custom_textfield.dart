// import 'package:flutter/material.dart';
//
// class CustomTextField extends StatelessWidget {
//   final TextEditingController controller;
//   final String hintText;
//   final IconData prefixIcon;
//   final bool obscureText;
//
//   const CustomTextField({
//     super.key,
//     required this.controller,
//     required this.hintText,
//     required this.prefixIcon,
//     this.obscureText = false,
//   });
//
//   @override
//   Widget build(BuildContext context) {
//     return TextField(
//       controller: controller,
//       obscureText: obscureText,
//       decoration: InputDecoration(
//         hintText: hintText,
//
//         prefixIcon: Icon(prefixIcon),
//
//         filled: true,
//         fillColor: Colors.white,
//
//         border: OutlineInputBorder(
//           borderRadius: BorderRadius.circular(15),
//           borderSide: BorderSide.none,
//         ),
//
//         contentPadding: const EdgeInsets.symmetric(
//           vertical: 18,
//         ),
//       ),
//     );
//   }
// }







//
// import 'package:flutter/material.dart';
//
// class CustomTextField extends StatelessWidget {
//
//   final TextEditingController controller;
//   final String hintText;
//   final IconData prefixIcon;
//   final bool obscureText;
//
//   const CustomTextField({
//     super.key,
//     required this.controller,
//     required this.hintText,
//     required this.prefixIcon,
//     this.obscureText = false,
//   });
//
//   @override
//   Widget build(BuildContext context) {
//
//     return TextField(
//
//       controller: controller,
//
//       obscureText: obscureText,
//
//       decoration: InputDecoration(
//
//         hintText: hintText,
//
//         prefixIcon: Icon(prefixIcon),
//
//         border: OutlineInputBorder(
//           borderRadius: BorderRadius.circular(12),
//         ),
//
//       ),
//
//     );
//
//   }
// }
//




//
// import 'package:flutter/material.dart';
//
// class CustomTextField extends StatefulWidget {
//   final TextEditingController controller;
//   final String hintText;
//   final IconData prefixIcon;
//   final bool obscureText;
//
//   const CustomTextField({
//     super.key,
//     required this.controller,
//     required this.hintText,
//     required this.prefixIcon,
//     this.obscureText = false,
//   });
//
//   @override
//   State<CustomTextField> createState() => _CustomTextFieldState();
// }
//
// class _CustomTextFieldState extends State<CustomTextField> {
//   @override
//   Widget build(BuildContext context) {
//     return TextField(
//       controller: widget.controller,
//       obscureText: widget.obscureText,
//
//       style: const TextStyle(
//         fontSize: 14,
//       ),
//
//       decoration: InputDecoration(
//         hintText: widget.hintText,
//
//         hintStyle: const TextStyle(
//           color: Colors.grey,
//           fontSize: 14,
//         ),
//
//         prefixIcon: Icon(
//           widget.prefixIcon,
//           color: Colors.grey,
//           size: 20,
//         ),
//
//         // Password field me eye icon
//         suffixIcon: widget.obscureText
//             ? const Icon(
//           Icons.visibility_outlined,
//           color: Colors.grey,
//           size: 20,
//         )
//             : null,
//
//         filled: true,
//         fillColor: Colors.white,
//
//         contentPadding: const EdgeInsets.symmetric(
//           vertical: 16,
//           horizontal: 15,
//         ),
//
//         enabledBorder: OutlineInputBorder(
//           borderRadius: BorderRadius.circular(10),
//           borderSide: const BorderSide(
//            // color: Color(0xffE5E5E5),
//             color: Colors.black,
//             width: 1,
//           ),
//         ),
//
//         focusedBorder: OutlineInputBorder(
//           borderRadius: BorderRadius.circular(10),
//           borderSide: const BorderSide(
//             color: Color(0xff6C63FF),
//             width: 1.5,
//           ),
//         ),
//       ),
//     );
//   }
// }



import 'package:flutter/material.dart';

class CustomTextField extends StatefulWidget {
  final TextEditingController controller;
  final String hintText;
  final IconData prefixIcon;
  final bool obscureText;

  const CustomTextField({
    super.key,
    required this.controller,
    required this.hintText,
    required this.prefixIcon,
    this.obscureText = false,
  });

  @override
  State<CustomTextField> createState() => _CustomTextFieldState();
}

class _CustomTextFieldState extends State<CustomTextField> {

  late bool isHidden;

  @override
  void initState() {
    super.initState();
    isHidden = widget.obscureText;
  }

  @override
  Widget build(BuildContext context) {
    return TextField(
      controller: widget.controller,

      obscureText: isHidden,

      decoration: InputDecoration(
        hintText: widget.hintText,

        hintStyle: const TextStyle(
          color: Colors.grey,
          fontSize: 14,
        ),

        prefixIcon: Icon(
          widget.prefixIcon,
          color: Colors.grey,
        ),

        suffixIcon: widget.obscureText
            ? IconButton(
          onPressed: () {
            setState(() {
              isHidden = !isHidden;
            });
          },
          icon: Icon(
            isHidden
                ? Icons.visibility_off_outlined
                : Icons.visibility_outlined,
            color: Colors.grey,
          ),
        )
            : null,

        filled: true,
        fillColor: Colors.white,

        contentPadding: const EdgeInsets.symmetric(
          vertical: 16,
          horizontal: 15,
        ),

        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: const BorderSide(
            // color: Color(0xffE5E5E5),
            color: Colors.black,
          ),
        ),

        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: const BorderSide(
            color: Color(0xff6C63FF),
            width: 1.5,
          ),
        ),
      ),
    );
  }
}