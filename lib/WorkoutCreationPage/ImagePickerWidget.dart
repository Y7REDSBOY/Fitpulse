import "dart:io";

import "package:flutter/material.dart";
import "package:image_picker/image_picker.dart";

class Imagepickerwidget extends StatefulWidget {
  const Imagepickerwidget({super.key});

  @override
  State<Imagepickerwidget> createState() => ImagepickerwidgetState();
}

class ImagepickerwidgetState extends State<Imagepickerwidget> {
  File? selectedImage;

  bool? hasUploadedImage;

  Future<void> pickImage() async {
    XFile? image = await ImagePicker().pickImage(source: ImageSource.gallery);

    if (image != null) {
      setState(() {
        selectedImage = File(image.path);
      });
    }
  }

  bool validateImage() {
    return selectedImage != null;
  }

  @override
  Widget build(BuildContext context) {
    Widget current_padding_child;

    if (selectedImage == null) {
      hasUploadedImage = false;
      current_padding_child = MaterialButton(
        onPressed: pickImage,
        child: Column(children: [Icon(Icons.add)]),
      );
    } else {
      return Image(height: 130, image: FileImage(selectedImage!));
    }

    return Container(
      child: Padding(padding: EdgeInsets.all(10), child: current_padding_child),
    );
  }
}
