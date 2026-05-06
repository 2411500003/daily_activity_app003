import 'package:flutter/material.dart';

class AddActivityPage extends StatelessWidget {

  const AddActivityPage({super.key});

  @override
  Widget build(BuildContext context) {

    TextEditingController controller =
        TextEditingController();

    return Scaffold(

      appBar: AppBar(
        title: const Text("Tambah Aktivitas"),
      ),

      body: Padding(
        padding: const EdgeInsets.all(20),

        child: Column(
          children: [

            TextField(
              controller: controller,

              decoration: const InputDecoration(
                labelText: "Nama Aktivitas",
                border: OutlineInputBorder(),
              ),
            ),

            const SizedBox(height: 20),

            ElevatedButton(
              onPressed: () {

                Navigator.pop(
                  context,
                  controller.text,
                );
              },

              child: const Text("Simpan"),
            )

          ],
        ),
      ),
    );
  }
}