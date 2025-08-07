import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class MyDrawer extends StatelessWidget {
  const MyDrawer({super.key});

  @override
  Widget build(BuildContext context) {
    final ImageUrl = "https://imgs.search.brave.com/-3S_LSnhBlF_nZRd-Fmb6H_xPoaE-z-NgOE2OUU8KXk/rs:fit:860:0:0:0/g:ce/aHR0cHM6Ly9hdmF0/YXJzLmdpdGh1YnVz/ZXJjb250ZW50LmNv/bS9pYW1wYXdhbg";
    return Drawer(
      child: Container(
        color: const Color.fromARGB(255, 67, 33, 125),
        child: ListView(
          padding: EdgeInsets.zero,
          children: [
            DrawerHeader(
              
              padding: EdgeInsets.zero,
              child: UserAccountsDrawerHeader(
                margin: EdgeInsets.zero,
                accountName: Text("Rahul Singh"),
                accountEmail: Text("biharideveloper02@gmail.com"),
                currentAccountPicture: CircleAvatar(
                  backgroundImage: NetworkImage(ImageUrl),
                ),
              ),
            ),
            ListTile(
              leading: Icon(
                CupertinoIcons.home,
                color: Colors.white,
              ),
              title: Text("Home",
               textScaleFactor: 1.2,
               style: TextStyle(
                color: Colors.white,
               ),
               ),
            ),
              ListTile(
              leading: Icon(
                CupertinoIcons.profile_circled,
                color: Colors.white,
              ),
              title: Text("Profile",
               textScaleFactor: 1.2,
               style: TextStyle(
                color: Colors.white,
               ),),
            ),
              ListTile(
              leading: Icon(
                CupertinoIcons.mail,
                color: Colors.white,
              ),
              title: Text("Email me",
               textScaleFactor: 1.2,
               style: TextStyle(
                color: Colors.white,
               ),
               ),
              ),
          ],
        ),
      ),
    );
  }
}
