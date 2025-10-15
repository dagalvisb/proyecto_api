import 'package:flutter_api/model/user.dart';
import 'package:flutter_api/service/api_service.dart';
import 'package:flutter/material.dart';


class UsersScreen extends StatelessWidget {
  final ApiService apiService = ApiService();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Usuarios")),
        body: FutureBuilder<List<User>>(
        future: apiService.fetchUsers(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
          return CircularProgressIndicator();
          } else if (snapshot.hasError) {
          return Text("Error: ${snapshot.error}");
          } else {
          final users = snapshot.data!;
          return ListView.builder(
            itemCount: users.length,
              itemBuilder: (context, index) {
              final user = users[index];
                return ListTile(
                leading: CircleAvatar(child: Text(user.id.toString())),
                title: Text(user.name),
                subtitle: Text('${user.email}\n${user.username}\n${user.phone}\nCompany: ${user.company}'),
                );
              },
            );
          }
        },
      ),
    );
  }
}
