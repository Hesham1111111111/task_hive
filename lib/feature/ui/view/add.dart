import 'dart:io';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:hive_flutter/hive_flutter.dart';
import '../../data/model/model_hive.dart';

class Add extends StatefulWidget {
  Add({super.key});

  @override
  State<Add> createState() => _AddState();
}

class _AddState extends State<Add> {
  final nameC = TextEditingController();
  final ageC = TextEditingController();
  final phoneC = TextEditingController();
  Color? selectedColor;

  File? imageFile;

  Future pickImage() async {
    final picker = ImagePicker();
    final picked = await picker.pickImage(source: ImageSource.gallery);

    if (picked != null) {
      setState(() {
        imageFile = File(picked.path);
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final box = Hive.box<Person>('persons');

    return Scaffold(
      appBar: AppBar(title: const Text("Add Person")),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          spacing: 15,
          children: [
            TextField(
              controller: nameC,
              decoration: const InputDecoration(labelText: "Name"),
            ),
            TextField(
              controller: ageC,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(labelText: "Age"),
            ),
            TextField(
              controller: phoneC,
              decoration: const InputDecoration(labelText: "Phone"),
            ),

            imageFile == null
                ? const Text("No Image Selected")
                : Image.file(imageFile!, height: 120),

            ElevatedButton.icon(
              onPressed: pickImage,
              icon: const Icon(Icons.image),
              label: const Text("Pick Image"),
            ),

            Row(
              spacing: 10,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [Colors.orange, Colors.red, Colors.blue, Colors.grey]
                  .map((color) {
                    return GestureDetector(
                      onTap: () {
                        setState(() {
                          selectedColor = color;
                        });
                      },
                      child: CircleAvatar(
                        backgroundColor: color,
                        radius: 22,
                        child: selectedColor == color
                            ? const Icon(Icons.check, color: Colors.white)
                            : null,
                      ),
                    );
                  })
                  .toList(),
            ),

            const SizedBox(height: 20),

            ElevatedButton(
              onPressed: () {
                final person = Person(
                  name: nameC.text,
                  age: int.parse(ageC.text),
                  phone: phoneC.text,
                  imagePath: imageFile?.path,
                  colorValue: selectedColor?.value,
                );

                box.add(person);

                nameC.clear();
                ageC.clear();
                phoneC.clear();
                setState(() => imageFile = null);

                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text("Added Successfully")),
                );
              },
              child: const Text("Save"),
            ),
          ],
        ),
      ),
    );
  }
}
