import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:thexamshun/provider/provider.dart';
import 'package:thexamshun/screens/login.dart';

class Homescreen extends StatefulWidget {
  const Homescreen({super.key});

  @override
  State<Homescreen> createState() => _HomescreenState();
}

class _HomescreenState extends State<Homescreen> {
  @override
  void initState() {
    super.initState();
    Provider.of<ProfileProvider>(context, listen: false).fetchUsers();
  }

  @override
  Widget build(BuildContext context) {
    final profileProvider = Provider.of<ProfileProvider>(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Users', style: TextStyle(fontWeight: FontWeight.bold),),actions: [
          IconButton(onPressed: (){ Navigator.pushAndRemoveUntil(
                  context,
                  MaterialPageRoute(builder: (context) => const Login()),
                  (route) => false);}, icon: Icon(Icons.logout))
        ],
      ),
      body: profileProvider.isLoading
          ? const Center(child: CircularProgressIndicator())
          : ListView.builder(
              itemCount: profileProvider.users.length,
              itemBuilder: (context, index) {
                final user = profileProvider.users[index];
                return Card(
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(15),
                  ),
                  elevation: 3,
                  margin: const EdgeInsets.all(8),
                  child: Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Row(
                      children: [
                        ClipRRect(
                          borderRadius: BorderRadius.circular(10),
                          child: Image.network(
                            user.image,
                            width: 80,
                            height: 80,
                            fit: BoxFit.cover,
                          ),
                        ),
                        SizedBox(width: 10),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text('${user.firstName} ${user.lastName}',
                                  style: TextStyle(fontWeight: FontWeight.bold)),
                              Text('Age: ${user.age}'),
                              Text('Gender: ${user.gender}'),
                              Text('Email: ${user.email}'),
                              Text('Phone: ${user.phone}'),
                              Text('Birth Date: ${user.birthDate}'),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
    );
  }
}
