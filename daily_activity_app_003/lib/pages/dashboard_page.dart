import 'package:flutter/material.dart';

import '../models/activity_model.dart';
import 'add_activity_page.dart';
import 'detail_activity_page.dart';

class DashboardPage extends StatefulWidget {
  const DashboardPage({super.key});

  @override
  State<DashboardPage> createState() => _DashboardPageState();
}

class _DashboardPageState extends State<DashboardPage> {

  List<Activity> activities = [

    Activity(title: "Belajar Flutter"),
    Activity(title: "Olahraga"),
    Activity(title: "Membaca Buku"),
    Activity(title: "Ngoding"),
    Activity(title: "Nonton Tutorial"),

  ];

  void addActivity(String title) {
    setState(() {
      activities.add(
        Activity(title: title),
      );
    });
  }

  @override
  Widget build(BuildContext context) {

    final width = MediaQuery.of(context).size.width;

    return Scaffold(
      appBar: AppBar(
        title: const Text("Dashboard"),

        leading: IconButton(
          onPressed: () {
            Navigator.pop(context);
          },
          icon: const Icon(Icons.logout),
        ),
      ),

      body: Center(
        child: SizedBox(
          width: width * 0.95,

          child: ListView.builder(
            itemCount: activities.length,

            itemBuilder: (_, index) {

              return Card(
                child: ListTile(

                  title: Text(
                    activities[index].title,
                  ),

                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => DetailActivityPage(
                          activity: activities[index],
                        ),
                      ),
                    );
                  },
                ),
              );
            },
          ),
        ),
      ),

      floatingActionButton: FloatingActionButton(
        onPressed: () async {

          final result = await Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) => const AddActivityPage(),
            ),
          );

          if (result != null) {
            addActivity(result);
          }
        },

        child: const Icon(Icons.add),
      ),
    );
  }
}