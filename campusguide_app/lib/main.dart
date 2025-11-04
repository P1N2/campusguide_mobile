import 'package:flutter/material.dart';
import 'models/university.dart';
import 'services/api_service.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'CampusGuide',
      theme: ThemeData(
        primarySwatch: Colors.blue,
      ),
      home: UniversityListPage(),
    );
  }
}

class UniversityListPage extends StatefulWidget {
  const UniversityListPage({super.key});

  @override
  _UniversityListPageState createState() => _UniversityListPageState();
}

class _UniversityListPageState extends State<UniversityListPage> {
  late Future<List<University>> _universities;

  @override
  void initState() {
    super.initState();
    _universities = ApiService.getUniversities();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Universités')),
      body: FutureBuilder<List<University>>(
        future: _universities,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return Center(child: CircularProgressIndicator());
          } else if (snapshot.hasError) {
            return Center(child: Text('Erreur: ${snapshot.error}'));
          } else if (!snapshot.hasData || snapshot.data!.isEmpty) {
            return Center(child: Text('Aucune université trouvée'));
          }

          final universities = snapshot.data!;
          return ListView.builder(
            itemCount: universities.length,
            itemBuilder: (context, index) {
              final uni = universities[index];
              return Card(
                child: ListTile(
                  leading: uni.mediaUrl.isNotEmpty
                      ? Image.network(uni.mediaUrl, width: 50, height: 50, fit: BoxFit.cover)
                      : Icon(Icons.school),
                  title: Text(uni.name),
                  subtitle: Text(uni.slogan),
                  onTap: () {
                    // futur détail université
                  },
                ),
              );
            },
          );
        },
      ),
    );
  }
}
