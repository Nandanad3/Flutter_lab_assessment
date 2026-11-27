import 'package:flutter/material.dart';

void main() {
  runApp(const InstagramProfileApp());
}

class InstagramProfileApp extends StatelessWidget {
  const InstagramProfileApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Instagram Profile',
      theme: ThemeData(
        scaffoldBackgroundColor: Colors.white,
        useMaterial3: true,
      ),
      home: const InstagramProfilePage(),
    );
  }
}

class InstagramProfilePage extends StatelessWidget {
  const InstagramProfilePage({super.key});

  static const List<String> posts = [
    'https://picsum.photos/id/1011/500/500',
    'https://picsum.photos/id/1015/500/500',
    'https://picsum.photos/id/1016/500/500',
    'https://picsum.photos/id/1025/500/500',
    'https://picsum.photos/id/1035/500/500',
    'https://picsum.photos/id/1043/500/500',
    'https://picsum.photos/id/1050/500/500',
    'https://picsum.photos/id/1062/500/500',
    'https://picsum.photos/id/1069/500/500',
  ];

  static const List<String> highlights = [
    'https://picsum.photos/id/1005/200/200',
    'https://picsum.photos/id/1012/200/200',
    'https://picsum.photos/id/1027/200/200',
    'https://picsum.photos/id/1039/200/200',
    'https://picsum.photos/id/1047/200/200',
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'john_doe',
          style: TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: 20,
          ),
        ),
        backgroundColor: Colors.white,
        elevation: 0,
        actions: const [
          Icon(Icons.add_box_outlined),
          SizedBox(width: 20),
          Icon(Icons.menu),
          SizedBox(width: 15),
        ],
      ),

      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            // Profile picture and statistics
            Padding(
              padding: const EdgeInsets.all(16),
              child: Row(
                children: [
                  const CircleAvatar(
                    radius: 45,
                    backgroundImage: NetworkImage(
                      'https://picsum.photos/id/1005/200/200',
                    ),
                  ),

                  const SizedBox(width: 25),

                  Expanded(
                    child: Row(
                      mainAxisAlignment:
                          MainAxisAlignment.spaceAround,
                      children: const [
                        ProfileStat(
                          number: '54',
                          label: 'Posts',
                        ),
                        ProfileStat(
                          number: '1.2K',
                          label: 'Followers',
                        ),
                        ProfileStat(
                          number: '350',
                          label: 'Following',
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),

            // Name and bio
            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'John Doe',
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 16,
                    ),
                  ),
                  SizedBox(height: 5),
                  Text(
                    '📸 Photography Enthusiast\n'
                    '🌍 Travel | Nature | Adventure\n'
                    '✨ Capturing beautiful moments',
                    style: TextStyle(fontSize: 14),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 15),

            // Buttons
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Row(
                children: [
                  Expanded(
                    child: OutlinedButton(
                      onPressed: () {},
                      child: const Text('Edit Profile'),
                    ),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: OutlinedButton(
                      onPressed: () {},
                      child: const Text('Share Profile'),
                    ),
                  ),
                ],
              ),
            ),

          
            const SizedBox(height: 10),

            // Highlights
            SizedBox(
              height: 105,
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                padding:
                    const EdgeInsets.symmetric(horizontal: 12),
                itemCount: highlights.length,
                itemBuilder: (context, index) {
                  return Padding(
                    padding:
                        const EdgeInsets.symmetric(horizontal: 6),
                    child: Column(
                      children: [
                        CircleAvatar(
                          radius: 35,
                          backgroundImage:
                              NetworkImage(highlights[index]),
                        ),
                        const SizedBox(height: 5),
                        Text(
                          'Highlight ${index + 1}',
                          style:
                              const TextStyle(fontSize: 12),
                        ),
                      ],
                    ),
                  );
                },
              ),
            ),

            const SizedBox(height: 10),

            const Divider(height: 1),

            // Tabs
            const SizedBox(
              height: 50,
              child: Row(
                mainAxisAlignment:
                    MainAxisAlignment.spaceEvenly,
                children: [
                  Icon(Icons.grid_on),
                  Icon(Icons.video_library_outlined),
                  Icon(Icons.person_pin_outlined),
                ],
              ),
            ),

            const Divider(height: 1),

            // Image grid
            GridView.builder(
              shrinkWrap: true,
              physics:
                  const NeverScrollableScrollPhysics(),
              itemCount: posts.length,
              gridDelegate:
                  const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 3,
                crossAxisSpacing: 2,
                mainAxisSpacing: 2,
              ),
              itemBuilder: (context, index) {
                return Image.network(
                  posts[index],
                  fit: BoxFit.cover,
                  errorBuilder:
                      (context, error, stackTrace) {
                    return Container(
                      color: Colors.grey[300],
                      child: const Icon(Icons.image),
                    );
                  },
                );
              },
            ),
          ],
        ),
      ),

      // Bottom navigation
      bottomNavigationBar:  BottomNavigationBar(
        currentIndex: 4,
        type: BottomNavigationBarType.fixed,
        items: [
          BottomNavigationBarItem(
            icon: Icon(Icons.home_outlined),
            label: 'Home',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.search),
            label: 'Search',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.add_box_outlined),
            label: 'Create',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.favorite_border),
            label: 'Activity',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person_outline),
            label: 'Profile',
          ),
        ],
      ),
    );
  }
}

// Reusable widget for profile statistics
class ProfileStat extends StatelessWidget {
  final String number;
  final String label;

  const ProfileStat({
    super.key,
    required this.number,
    required this.label,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(
          number,
          style: const TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: 18,
          ),
        ),
        const SizedBox(height: 3),
        Text(
          label,
          style: const TextStyle(
            fontSize: 13,
            color: Colors.grey,
          ),
        ),
      ],
    );
  }
}