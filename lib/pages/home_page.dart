import 'package:flutter/material.dart';
import 'package:message/components/user_tile.dart';
import 'package:message/pages/chat_page.dart';
import 'package:message/services/auth/auth_service.dart';
import 'package:message/components/my_drawer.dart';
import 'package:message/services/chat/chat_services.dart';

class HomePage extends StatelessWidget {
  HomePage({super.key});

  // mesaj ve hesap servisleri
  final ChatServices _chatServices = ChatServices();
  final AuthService _authServices = AuthService();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Ana Sayfa"),
        backgroundColor: Theme.of(context).colorScheme.surface,
        elevation: 0,
        foregroundColor: Theme.of(context).colorScheme.primary,
      ),
      drawer: MyDrawer(),
      body: _buildUserList(),
    );
  }

  // USER LIST
  Widget _buildUserList() {
    return StreamBuilder<List<Map<String, dynamic>>>(
      stream: _chatServices.getUsersStreamExcludingBlocked(),
      builder: (context, snapshot) {
        // ERROR
        if (snapshot.hasError) {
          return Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(
                  Icons.error_outline,
                  size: 64,
                  color: Theme.of(context).colorScheme.error,
                ),
                const SizedBox(height: 16),
                Text(
                  "Hata oluştu: ${snapshot.error}",
                  style: TextStyle(
                    color: Theme.of(context).colorScheme.error,
                    fontSize: 16,
                  ),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 16),
                ElevatedButton(
                  onPressed: () {
                    // Refresh the stream
                    (context as Element).markNeedsBuild();
                  },
                  child: const Text("Tekrar Dene"),
                ),
              ],
            ),
          );
        }

        // LOADING
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                CircularProgressIndicator(),
                SizedBox(height: 16),
                Text("Kullanıcılar yükleniyor..."),
              ],
            ),
          );
        }

        // Check if data is null or empty
        if (snapshot.data == null || snapshot.data!.isEmpty) {
          return Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(
                  Icons.people_outline,
                  size: 64,
                  color: Theme.of(context).colorScheme.primary,
                ),
                const SizedBox(height: 16),
                Text(
                  "Henüz kullanıcı bulunmuyor",
                  style: TextStyle(
                    color: Theme.of(context).colorScheme.primary,
                    fontSize: 16,
                  ),
                ),
                const SizedBox(height: 16),
              ],
            ),
          );
        }

        // RETURN LIST
        return ListView.builder(
          itemCount: snapshot.data!.length,
          itemBuilder: (context, index) {
            final userData = snapshot.data![index];
            return _buidUserListItem(userData, context);
          },
        );
      },
    );
  }

  Widget _buidUserListItem(
    Map<String, dynamic> userData,
    BuildContext context,
  ) {
    if (userData["email"] != _authServices.getCurrentUser()!.email) {
      //kendi maili dışındakileri listeledik.
      return UserTile(
        text: userData["email"] ?? "Bilinmeyen Kullanıcı",
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => ChatPage(
                recieverEmail: userData["email"] ?? "",
                receiverId: userData["uid"],
              ),
            ),
          );
        },
      );
    } else {
      return Container();
    }
  }
}
