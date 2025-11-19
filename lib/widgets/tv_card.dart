  import 'package:flutter/material.dart';

class TVCard extends StatelessWidget {
  final String img;
  final String title;
  final VoidCallback onTap;

  TVCard({required this.img, required this.title, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 4,
      child: InkWell(
        onTap: onTap,
        child: Column(
          children: [
            Image.network(img, height: 200, width: double.infinity, fit: BoxFit.cover),
            Padding(
              padding: EdgeInsets.all(12),
              child: Text(
                title,
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
            )
          ],
        ),
      ),
    );
  }
}
