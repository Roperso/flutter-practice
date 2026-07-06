import 'package:flutter/material.dart';

class ContainerPage extends StatelessWidget {
  const ContainerPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('BelajarFlutter.com'),
        centerTitle: true,
      ),
      body: Align(
        alignment: Alignment.topCenter,
        child: Container(
          height: 500,
          width: 300,
          margin: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            color: const Color(0xff7c94b6),
            image: const DecorationImage(
              image: NetworkImage(
                'https://i.pinimg.com/1200x/91/89/ab/9189abd1d59743cce0e60872f8f81236.jpg',
              ),
              fit: BoxFit.cover,
            ),
            border: Border.all(color: Colors.black, width: 8),
            borderRadius: BorderRadius.circular(12),
          ),
        ),
      ),
    );
  }
}