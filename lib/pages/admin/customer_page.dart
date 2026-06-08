import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class CustomerPage extends StatelessWidget {
  const CustomerPage({super.key});

  Future<void> deleteUser(String id) async {
    await FirebaseFirestore.instance.collection('users').doc(id).delete();
  }

  Future<void> changeRole(String id, String currentRole) async {
    String newRole = currentRole == "admin" ? "cashier" : "admin";

    await FirebaseFirestore.instance.collection('users').doc(id).update({
      "role": newRole,
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Kelola Pengguna")),

      body: StreamBuilder<QuerySnapshot>(
        stream: FirebaseFirestore.instance
            .collection("users")
            .orderBy("createdAt", descending: true)
            .snapshots(),

        builder: (context, snapshot) {
          if (!snapshot.hasData) {
            return const Center(child: CircularProgressIndicator());
          }

          final users = snapshot.data!.docs;

          if (users.isEmpty) {
            return const Center(child: Text("Belum ada pengguna"));
          }

          return ListView.builder(
            itemCount: users.length,

            itemBuilder: (context, index) {
              final user = users[index];

              return Card(
                margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),

                child: ListTile(
                  leading: CircleAvatar(
                    child: Text(user['email'][0].toUpperCase()),
                  ),

                  title: Text(user['email']),

                  subtitle: Text("Role : ${user['role']}"),

                  trailing: PopupMenuButton(
                    itemBuilder: (context) => [
                      const PopupMenuItem(
                        value: "role",
                        child: Text("Ubah Role"),
                      ),

                      const PopupMenuItem(
                        value: "delete",
                        child: Text("Hapus"),
                      ),
                    ],

                    onSelected: (value) async {
                      if (value == "role") {
                        await changeRole(user.id, user['role']);
                      } else if (value == "delete") {
                        await deleteUser(user.id);
                      }
                    },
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
