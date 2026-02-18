import 'package:flutter/material.dart';

class StudentFormPage extends StatefulWidget {
  const StudentFormPage({super.key});

  @override
  State<StudentFormPage> createState() => _StudentFormPageState();
}

class _StudentFormPageState extends State<StudentFormPage> {
  final _formKey = GlobalKey<FormState>();

  final nameController = TextEditingController();
  final emailController = TextEditingController();

  String selectedClass = "9";
  String gender = "Erkek";
  double age = 15;
  bool club = false;
  bool notifications = false;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return Scaffold(
      appBar: AppBar(
        title: const Text("Öğrenci Kayıt"),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Form(
          key: _formKey,
          child: Column(
            children: [

              /// HEADER CARD
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(20),
                  child: Column(
                    children: [
                      Icon(Icons.school,
                          size: 60,
                          color: colorScheme.primary),
                      const SizedBox(height: 12),
                      Text(
                        "Öğrenci Bilgileri",
                        style: Theme.of(context)
                            .textTheme
                            .headlineSmall,
                      ),
                    ],
                  ),
                ),
              ),

              const SizedBox(height: 24),

              /// TEXT INPUTS
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(20),
                  child: Column(
                    children: [
                      TextFormField(
                        controller: nameController,
                        decoration: const InputDecoration(
                          labelText: "Ad Soyad",
                          prefixIcon: Icon(Icons.person),
                        ),
                      ),
                      const SizedBox(height: 16),
                      TextFormField(
                        controller: emailController,
                        decoration: const InputDecoration(
                          labelText: "Email",
                          prefixIcon: Icon(Icons.email),
                        ),
                      ),
                    ],
                  ),
                ),
              ),

              const SizedBox(height: 20),

              /// DROPDOWN + SEGMENTED BUTTON
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(20),
                  child: Column(
                    children: [

                      DropdownButtonFormField<String>(
                        initialValue: selectedClass,
                        decoration: const InputDecoration(
                          labelText: "Sınıf",
                        ),
                        items: ["9", "10", "11", "12"]
                            .map((e) => DropdownMenuItem(
                                  value: e,
                                  child: Text("$e. Sınıf"),
                                ))
                            .toList(),
                        onChanged: (value) {
                          setState(() => selectedClass = value!);
                        },
                      ),

                      const SizedBox(height: 20),

                      SegmentedButton<String>(
                        segments: const [
                          ButtonSegment(
                            value: "Erkek",
                            label: Text("Erkek"),
                            icon: Icon(Icons.male),
                          ),
                          ButtonSegment(
                            value: "Kadın",
                            label: Text("Kadın"),
                            icon: Icon(Icons.female),
                          ),
                        ],
                        selected: {gender},
                        onSelectionChanged: (value) {
                          setState(() => gender = value.first);
                        },
                      ),
                    ],
                  ),
                ),
              ),

              const SizedBox(height: 20),

              /// SLIDER + SWITCH
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(20),
                  child: Column(
                    children: [

                      Text("Yaş: ${age.round()}"),
                      Slider(
                        value: age,
                        min: 10,
                        max: 20,
                        divisions: 10,
                        label: age.round().toString(),
                        onChanged: (value) {
                          setState(() => age = value);
                        },
                      ),

                      SwitchListTile(
                        title: const Text("Kulüp Üyeliği"),
                        value: club,
                        onChanged: (value) {
                          setState(() => club = value);
                        },
                      ),

                      SwitchListTile(
                        title: const Text("Bildirim Al"),
                        value: notifications,
                        onChanged: (value) {
                          setState(() => notifications = value);
                        },
                      ),
                    ],
                  ),
                ),
              ),

              const SizedBox(height: 30),

              /// MATERIAL 3 BUTTON
              FilledButton.icon(
                icon: const Icon(Icons.send),
                label: const Text("Kaydı Tamamla"),
                style: FilledButton.styleFrom(
                  minimumSize: const Size(double.infinity, 56),
                ),
                onPressed: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text("Kayıt Başarılı 🎉"),
                    ),
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
