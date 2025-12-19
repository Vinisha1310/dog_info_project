import 'package:flutter/material.dart';
import 'dog_details.dart';
void main() {
  runApp(const MaterialApp(home: DogList()));
}

class DogList extends StatelessWidget {
  const DogList({super.key});


  final List<String> dogBreeds = const [
    'Pug',
    'Beagle',
    'Golden Retriever',
    'Chow Chow',
  ];

  final Map<String, String> dogInfo = const {
    'Pug': 'Pugs are small, friendly dogs with wrinkled faces.',
    'Beagle': 'Beagles are curious, friendly, and great family dogs.',
    'Golden Retriever':
        'Golden Retrievers are intelligent, friendly, and loyal.',
    'Chow Chow':
        'Chow Chows are sturdy dogs originally from Northern China.',
  };

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Dog Info'),
        centerTitle: true,
      ),
      body: ListView.builder(
        itemCount: dogBreeds.length,
        itemBuilder: (context, index) {
          return ListTile(
            title: Text(dogBreeds[index]),
            trailing: const Icon(Icons.arrow_forward),
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => DogDetailsScreen(
                    breed: dogBreeds[index],
                    info: dogInfo[dogBreeds[index]] ??
                        'No information available',
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }
}


