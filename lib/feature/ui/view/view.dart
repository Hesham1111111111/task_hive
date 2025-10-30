import 'dart:io';
import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';
import '../../data/model/model_hive.dart';

class Vieww extends StatelessWidget {
  Vieww({super.key});

  final box = Hive.box<Person>('persons');

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Persons List")),
      body: ValueListenableBuilder(
        valueListenable: box.listenable(),
        builder: (context, box, child) {
          if (box.isEmpty) {
            return const Center(child: Text("No Data"));
          }

          return ListView.builder(
            itemCount: box.length,
            itemBuilder: (context, index) {
              final person = box.getAt(index);

              return Container(
                margin: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: person!.colorValue != null
                      ? Color(person.colorValue!)
                      : Colors.white,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: ListTile(
                  leading: person.imagePath == null
                      ? const CircleAvatar(child: Icon(Icons.person))
                      : CircleAvatar(
                    backgroundImage: FileImage(File(person.imagePath!)),
                  ),
                  title: Text(person.name),
                  subtitle: Text("${person.age} years - ${person.phone}"),
                  trailing: IconButton(
                    icon: const Icon(Icons.delete, color: Colors.black),
                    onPressed: () => box.deleteAt(index),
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
