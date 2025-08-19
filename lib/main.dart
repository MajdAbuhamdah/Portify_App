import 'package:flutter/material.dart';

void main() {
  runApp(const MyProfileApp());
}

class MyProfileApp extends StatelessWidget {
  // ignore: use_super_parameters
  const MyProfileApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      home: MyProfile(),
      debugShowCheckedModeBanner: false,
    );
  }
}

class MyProfile extends StatelessWidget {
  // ignore: use_super_parameters
  const MyProfile({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          "My Profile",
          style: TextStyle(
            fontFamily: "myfont",
            color: Colors.blueAccent,
            fontSize: 30,
            fontWeight: FontWeight.w700,
          ),
        ),
        centerTitle: true,
        leading: IconButton(
          icon: Icon(Icons.menu, color: Colors.blueAccent, size: 30),
          onPressed: () {},
        ),
        actions: [
          IconButton(
            icon: Icon(Icons.settings, color: Colors.blueAccent, size: 30),
            onPressed: () {},
          ),
          IconButton(
            icon: Icon(Icons.search, color: Colors.blueAccent, size: 30),
            onPressed: () {},
          ),
        ],
        backgroundColor: Colors.white,
        elevation: 20,
      ),
      body: Container(
        width: double.infinity,
        color: Colors.grey[400],
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Padding(
              padding: EdgeInsets.only(top: 5),
              child: CircleAvatar(
                radius: 70,
                backgroundImage: AssetImage('assets/images/mypicture.JPEG'),
              ),
            ),
            SizedBox(height: 5),
            Text(
              "Majd Abuhamdah",
              style: TextStyle(
                fontFamily: "myfont",
                fontSize: 25,
                fontWeight: FontWeight.bold,
                color: Colors.blueAccent,
              ),
            ),
            SizedBox(height: 3),
            Text(
              "Software Engineer",
              style: TextStyle(
                fontSize: 18,
                color: Colors.grey[700],
                fontFamily: "myfont",
              ),
            ),
            SizedBox(height: 10),
            Container(
              padding: EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "About Me",
                    style: TextStyle(
                      fontFamily: "myfont",
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: Colors.blueAccent,
                    ),
                  ),
                  SizedBox(height: 10),
                  Text(
                    """Greetings,
I have a passion for Software Engineering along with a competitive drive to be the best amongst my peers. I can prove to be an indispensable asset to any organization given the opportunity. I have a demonstrated ability to multi-task, work well under intense pressure in a real-time environment, and arrive quickly at wellreasoned solutions to complex problems. Ability to work effectively with others at a high speed, team environment while also being able to work independently, adjusting quickly to different assignments, changing conditions, and workload fluctuations.""",
                    style: TextStyle(
                      fontFamily: "myfont",
                      fontSize: 17,
                      color: Colors.grey[700],
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          // Handle button press
        },
        backgroundColor: Colors.blueAccent,
        child: Icon(Icons.chat, color: Colors.white),
      ),
      bottomNavigationBar: BottomNavigationBar(
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.person, color: Colors.blueAccent),
            label: 'Profile',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.build_outlined, color: Colors.blueAccent),
            label: 'projects',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.phone, color: Colors.blueAccent),
            label: 'Contacts',
          ),
        ],
        currentIndex: 0,
        selectedItemColor: Colors.blueAccent,
        unselectedItemColor: Colors.grey,
        onTap: (index) {
          // Handle navigation
        },
      ),
    );
  }
}
