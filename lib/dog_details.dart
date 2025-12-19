import 'package:flutter/material.dart';

class DogDetailsScreen extends StatelessWidget {
  final String breed;
  final String info;

  const DogDetailsScreen({
    super.key,
    required this.breed,
    required this.info,
  });

  String getImagePath() {
    switch (breed) {
      case 'Pug':
        return 'assets/images/dog_pug.jpg';
      case 'Beagle':
        return 'assets/images/dog_beagle.jpg';
      case 'Golden Retriever':
        return 'assets/images/dog_golden.jpg';
      case 'Chow Chow':
        return 'assets/images/dog_chow.jpg';
      default:
        return 'assets/images/dog_pug.jpg';
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(breed),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            const SizedBox(height: 20),
            ClipOval(
              child: Image.asset(
                getImagePath(),
                height: 200,
                width: 200,
                fit: BoxFit.cover,
              ),
            ),
            const SizedBox(height: 20),
            Text(
              breed,
              style: const TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 15),
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Text(
                info,
                style: const TextStyle(fontSize: 18),
                textAlign: TextAlign.center,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
