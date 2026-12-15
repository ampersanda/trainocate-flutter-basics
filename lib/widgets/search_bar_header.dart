import 'package:flutter/material.dart';

class SearchBarHeader extends StatelessWidget {
  const SearchBarHeader({
    super.key,
    required this.onSearchPressed,
    required this.onCameraPressed,
    required this.hintText,
    this.controller,
  });

  final VoidCallback onSearchPressed;
  final VoidCallback? onCameraPressed;
  final String hintText;
  final TextEditingController? controller;

  @override
  Widget build(BuildContext context) {
    return ColoredBox(
      color: Colors.white,
      child: DecoratedBox(
        decoration: BoxDecoration(
          border: Border.all(color: Colors.green),
          borderRadius: BorderRadius.circular(24.0),
        ),
        child: Stack(
          children: [
            Positioned(top: 0, bottom: 0, left: 8, child: Icon(Icons.search)),
            TextField(
              controller: controller,
              decoration: InputDecoration(
                contentPadding: EdgeInsets.fromLTRB(32.0, 4.0, 4.0, 4.0),
                hintText: hintText,
                border: InputBorder.none,
              ),
            ),
            Positioned(
              top: 0,
              bottom: 0,
              right: 4,
              child: Row(
                spacing: 8.0,
                children: [
                  if (onCameraPressed != null)
                    GestureDetector(
                      onTap: onCameraPressed,
                      child: Icon(Icons.camera_alt),
                    ),
                  InkWell(
                    onTap: onSearchPressed,
                    child: DecoratedBox(
                      decoration: BoxDecoration(
                        color: Colors.green,
                        borderRadius: BorderRadius.circular(24.0),
                      ),
                      child: Padding(
                        padding: EdgeInsets.symmetric(
                          vertical: 10.0,
                          horizontal: 16.0,
                        ),
                        child: Text(
                          'Cari',
                          style: TextStyle(color: Colors.white),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
