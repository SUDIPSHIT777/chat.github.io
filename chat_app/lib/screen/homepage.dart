import 'package:chat_app/components/usertile.dart';
import 'package:chat_app/controller/auth.dart';
import 'package:chat_app/screen/chatpage.dart';
import 'package:chat_app/screen/register.dart';
import 'package:chat_app/screen/setting.dart';
import 'package:chat_app/services/chatser.dart';
import 'package:flutter/material.dart';
import 'package:get/route_manager.dart';
import 'package:get/utils.dart';
import 'package:google_fonts/google_fonts.dart';

class Homepage extends StatefulWidget {
  const Homepage({super.key});

  @override
  State<Homepage> createState() => _HomepageState();
}

class _HomepageState extends State<Homepage> {
  final ChatServices _chatServices = ChatServices();
  final Authservice _authservice = Authservice();
  final TextEditingController _searchController = TextEditingController();
  String _searchText = "";
  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  void logoutpage() async {
    await _authservice.logout();
  }

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final screenHeight = MediaQuery.of(context).size.height;
    String userName =
        _authservice.currentuser()?.email?.split('@')[0] ?? "User";
    String firstLetter = userName.isNotEmpty ? userName[0].toUpperCase() : "U";
    final currentprofile = _authservice.currentuser()?.email;
    return Scaffold(
      backgroundColor: const Color(0xFFE8E5F5),
      appBar: AppBar(
        title: Text(
          "Linkup",
          style: GoogleFonts.lobster(fontSize: screenWidth * 0.06),
        ),
        backgroundColor: Colors.white,
        surfaceTintColor: Colors.transparent,
        centerTitle: true,
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 12.0),
            child: CircleAvatar(radius: 20, child: Text(firstLetter)),
          ),
        ],
      ),
      drawer: Drawer(
        backgroundColor: const Color(0xFFE8E5F5),
        child: Padding(
          padding: EdgeInsets.all(screenWidth * 0.02),
          child: Column(
            children: [
              SizedBox(height: screenHeight * 0.06),
              Container(
                padding: EdgeInsets.all(8.0),
                decoration: BoxDecoration(
                  color: const Color.fromARGB(206, 0, 0, 0),
                  borderRadius: BorderRadius.circular(15),
                ),
                child: Text(
                  "User Info",
                  style: const TextStyle(
                    fontSize: 23,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
              ),
              SizedBox(height: screenHeight * 0.02),
              Container(
                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                    colors: [
                      Color(0xFF6C5CE7), // deep purple
                      Color(0xFFC25FF2), // magenta-purple
                    ],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                  borderRadius: BorderRadius.circular(16),
                  boxShadow: [
                    BoxShadow(
                      color: const Color(0xFF6C5CE7).withValues(alpha: 0.3),
                      blurRadius: 10,
                      offset: const Offset(0, 4),
                    ),
                  ],
                ),
                child: Padding(
                  padding: EdgeInsets.all(screenWidth * 0.05),
                  child: Column(
                    children: [
                      Container(
                        padding: const EdgeInsets.all(5),
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: Colors.blue,
                        ),
                        child: CircleAvatar(
                          radius: 45,
                          backgroundColor: Colors.white,
                          child: Text(
                            firstLetter,
                            style: const TextStyle(
                              fontSize: 30,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ),
                      SizedBox(height: screenHeight * 0.01),
                      Text(
                        currentprofile.toString(),
                        style: const TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                        ),
                      ),
                      SizedBox(height: screenHeight * 0.03),
                      ElevatedButton.icon(
                        style: ElevatedButton.styleFrom(
                          fixedSize: Size(screenWidth, screenHeight * 0.06),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(15),
                          ),
                          backgroundColor: Colors.redAccent,
                        ),
                        onPressed: () {
                          Navigator.pushReplacement(
                            context,
                            MaterialPageRoute(builder: (context) => Register()),
                          );
                          logoutpage();
                        },
                        label: Text(
                          "Sign Out",
                          style: TextStyle(
                            fontSize: screenWidth * 0.04,
                            color: Colors.white,
                          ),
                        ),
                        icon: Icon(
                          Icons.login,
                          color: Colors.white,
                          size: screenWidth * 0.05,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              GestureDetector(
                onTap: () => Get.to(() => SettingsPage()),
                child: ListTile(
                  title: Text("Setting"),
                  trailing: Icon(Icons.settings),
                ),
              ),
            ],
          ),
        ),
      ),
      body: Column(
        children: [
          _buildSearchBar(),
          _buildTopUsers(),
          Expanded(child: _buiduser()),
        ],
      ),
    );
  }

  Widget _buildSearchBar() {
    return Container(
      margin: const EdgeInsets.all(16.0),
      padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(25),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.05),
            blurRadius: 10,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Row(
        children: [
          const Icon(Icons.search, color: Colors.grey),
          const SizedBox(width: 12),
          Expanded(
            child: TextField(
              controller: _searchController,
              style: const TextStyle(color: Colors.black87),
              decoration: InputDecoration(
                hintText: 'Search users...',
                hintStyle: TextStyle(color: Colors.grey[400]),
                border: InputBorder.none,
              ),
              onChanged: (value) {
                setState(() {
                  _searchText = value.toLowerCase();
                });
              },
            ),
          ),
          if (_searchText.isNotEmpty)
            IconButton(
              icon: const Icon(Icons.clear, color: Colors.grey),
              onPressed: () {
                _searchController.clear();
                setState(() {
                  _searchText = "";
                });
              },
            ),
        ],
      ),
    );
  }

  Widget _buiduser() {
    return StreamBuilder<List<Map<String, dynamic>>>(
      stream: _chatServices.getUserData(),
      builder: (context, snapshot) {
        if (snapshot.hasError) {
          return const Center(
            child: Text("Error", style: TextStyle(color: Colors.black87)),
          );
        }
        if (!snapshot.hasData) {
          return const Center(
            child: CircularProgressIndicator(color: Color(0xFF6C5CE7)),
          );
        }
        final users = snapshot.data!;
        final filteredUsers = users.where((user) {
          final currentEmail = _authservice.currentuser()?.email;

          if (currentEmail == null) {
            return false; // user not logged in
          }

          if (user['email'] == currentEmail) {
            return false;
          }

          if (_searchText.isEmpty) {
            return true;
          }
          final email = user['email'].toString().toLowerCase();
          return email.contains(_searchText);
        }).toList();
        if (filteredUsers.isEmpty) {
          return Center(
            child: Text(
              _searchText.isEmpty ? "No users available" : "No users found",
              style: const TextStyle(color: Colors.black54, fontSize: 16),
            ),
          );
        }
        return ListView.builder(
          padding: const EdgeInsets.symmetric(horizontal: 8),
          itemCount: filteredUsers.length,
          itemBuilder: (context, index) {
            return _userlistitem(filteredUsers[index], context);
          },
        );
      },
    );
  }

  Widget _userlistitem(Map<String, dynamic> userdata, BuildContext context) {
    if (userdata['email'] != _authservice.currentuser()!.email) {
      return Usertile(
        text: userdata["email"],
        ontap: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => Chatpage(
                reciveemail: userdata["email"],
                reciveid: userdata["uid"],
              ),
            ),
          );
        },
      );
    } else {
      return Container();
    }
  }

  Widget _buildTopUsers() {
    return SizedBox(
      height: 100,
      child: StreamBuilder<List<Map<String, dynamic>>>(
        stream: _chatServices.getUserData(),
        builder: (context, snapshot) {
          if (!snapshot.hasData) {
            return const SizedBox();
          }
          final currentUser = _authservice.currentuser();
          final users = snapshot.data!
              .where((user) => user['email'] != currentUser?.email)
              .toList();

          return ListView.builder(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 12),
            itemCount: users.length,
            itemBuilder: (context, index) {
              final user = users[index];
              final userName = user['email'].split('@')[0];
              String userNames =
                  _authservice.currentuser()?.email?.split('@')[0] ?? "User";
              String firstLetter = userNames.isNotEmpty
                  ? userName[0].toUpperCase()
                  : "U";
              final String secoundletter = userName.isNotEmpty
                  ? userName[1].toUpperCase()
                  : "U";
              final join = firstLetter + secoundletter;
              return GestureDetector(
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => Chatpage(
                        reciveemail: user['email'],
                        reciveid: user['uid'],
                      ),
                    ),
                  );
                },
                child: Padding(
                  padding: const EdgeInsets.only(right: 12),
                  child: Column(
                    children: [
                      Container(
                        padding: const EdgeInsets.all(3),
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          gradient: const LinearGradient(
                            colors: [
                              Color(0xFF6C5CE7), // deep purple
                              Color(0xFFC25FF2), // magenta-purple
                            ],
                            begin: Alignment.topLeft,
                            end: Alignment.bottomRight,
                          ),
                        ),
                        child: CircleAvatar(
                          radius: 26,
                          backgroundColor: Colors.white,
                          child: Text(
                            join,
                            style: const TextStyle(
                              fontSize: 15,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(height: 6),
                      SizedBox(
                        width: 60,
                        child: Text(
                          userName,
                          overflow: TextOverflow.ellipsis,
                          textAlign: TextAlign.center,
                          style: const TextStyle(fontSize: 12),
                        ),
                      ),
                    ],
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
