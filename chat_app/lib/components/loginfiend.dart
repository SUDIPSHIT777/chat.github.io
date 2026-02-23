import 'package:flutter/material.dart';

class Loginfield extends StatefulWidget {
  final String hinttext;
  final TextEditingController controller;
  final IconData icon;
  final bool obsecure;
  final IconData? suffixicon;
  final VoidCallback? onToggle;
  const Loginfield({
    super.key,
    required this.hinttext,
    required this.controller,
    required this.icon,
    required this.obsecure,
    required this.suffixicon,
    this.onToggle,
  });
  @override
  State<Loginfield> createState() => _LoginfieldState();
}

class _LoginfieldState extends State<Loginfield> {
  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.symmetric(vertical: 8),
      decoration: BoxDecoration(
        color: Colors.grey.shade100,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.shade300,
            blurRadius: 6,
            offset: Offset(0, 3),
          ),
        ],
      ),
      child: TextFormField(
        obscureText: widget.obsecure,
        controller: widget.controller,
        decoration: InputDecoration(
          contentPadding: EdgeInsets.symmetric(vertical: 18, horizontal: 16),
          hintText: widget.hinttext,
          hintStyle: TextStyle(color: Colors.grey.shade600),
          prefixIcon: Icon(widget.icon, color: Colors.grey.shade500),
          border: InputBorder.none,
          focusedBorder: InputBorder.none,
          errorBorder: InputBorder.none,
          enabledBorder: InputBorder.none,
          suffixIcon: widget.suffixicon != null
              ? IconButton(
                  onPressed: widget.onToggle,
                  icon: Icon(
                    widget.obsecure ? Icons.visibility_off : Icons.visibility,
                  ),
                )
              : null,
        ),
      ),
    );
  }
}
