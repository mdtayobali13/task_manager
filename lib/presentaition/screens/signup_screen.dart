import 'package:flutter/material.dart';
import 'package:task_manager/presentaition/utils/asset_path.dart';
import 'package:task_manager/presentaition/utils/cons_color.dart';

class SignUpScreen extends StatefulWidget {
  const SignUpScreen({super.key, required this.show});
  final VoidCallback show;
  @override
  State<SignUpScreen> createState() => _SignUpScreenState();
}

class _SignUpScreenState extends State<SignUpScreen> {
  FocusNode focusNode1 = FocusNode();
  FocusNode focusNode2 = FocusNode();
  FocusNode focusNode3 = FocusNode();

  final email = TextEditingController();
  final password = TextEditingController();
  final passwordConfirm = TextEditingController();


  @override
  void initState() {
    super.initState();
    focusNode1.addListener(() {
      setState(() {});
    });

    super.initState();
    focusNode2.addListener(() {
      setState(() {});
    });
    super.initState();
    focusNode3.addListener(() {
      setState(() {});
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Column(
          children: [
            SizedBox(height: 100),
            _buildImage(),
            SizedBox(height: 15),
            _buildTextField(email, focusNode1, "email", Icons.email_outlined),
            SizedBox(height: 10),
            _buildTextField(password, focusNode2, "password", Icons.password),
            SizedBox(height: 10),
            _buildTextField(passwordConfirm, focusNode3,"ConfirmPassword", Icons.password),
            SizedBox(height: 10),
            account(),
            SizedBox(height: 20),
            singUpButton(),

          ],
        ),
      ),
    );
  }

  Padding account() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 15),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.end,
        children: [
          Text(
            "Don't have an Account",
            style: TextStyle(color: Colors.grey.shade700),
          ),
          SizedBox(
            width: 8,
          ),
          GestureDetector(
            onTap: widget.show,
            child: Text(
              "Sign In",
              style: TextStyle(color: Colors.blue, fontWeight: FontWeight.bold),
            ),
          ),
        ],
      ),
    );
  }

  Padding singUpButton() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 15),
      child: GestureDetector(
        onTap:widget.show,
        child: Container(
          height: 50,
          width: double.infinity,
          decoration: BoxDecoration(
            color: ConstColor.customGreen,
            borderRadius: BorderRadius.circular(15),
          ),
          child: Center(
            child: Text(
              "Sign In",
              style: TextStyle(
                  color: Colors.white,
                  fontSize: 20,
                  fontWeight: FontWeight.w700),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildTextField(TextEditingController _control, FocusNode _focusNode,
      String type, IconData icons) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 15),
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(15),
        ),
        child: TextFormField(
          focusNode: _focusNode,
          controller: _control,
          style: TextStyle(color: Colors.black, fontSize: 18),
          decoration: InputDecoration(
            hintText: type,
            hintStyle: TextStyle(color: Colors.grey.shade400),
            prefixIcon: Icon(icons,
                color: _focusNode.hasFocus
                    ? ConstColor.customGreen
                    : ConstColor.appColor),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(15),
              borderSide: BorderSide(
                color: ConstColor.appColor,
                width: 2.0,
              ),
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(15),
              borderSide: BorderSide(
                color: ConstColor.appColor,
                width: 2.0,
              ),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(15),
              borderSide: BorderSide(
                color: ConstColor.customGreen,
                width: 2.0,
              ),
            ),
            contentPadding: EdgeInsets.symmetric(
              horizontal: 15,
              vertical: 15,
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildImage() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 15),
      child: Container(
        width: double.infinity,
        child: Image.asset(AssetPath.image7),
      ),
    );
  }
}
