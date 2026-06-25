import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: ProfileScreen(),
    );
  }
}

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey.shade200,
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(15),
            child: Column(
              children: [
                /// Profile Card
                Card(
                  elevation: 4,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(15),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(20),
                    child: Column(
                      children: [
                        const CircleAvatar(
                          radius: 55,
                          backgroundImage: NetworkImage(
                            "https://media.licdn.com/dms/image/v2/D5603AQE22TRUrbsqZQ/profile-displayphoto-scale_400_400/B56Z6ULjGeHEAg-/0/1780602517202?e=1784160000&v=beta&t=Tq5coIjZ72he5Ivw19HlPJpG9pf2_4uJWwe5focOhr0",
                          ),
                        ),

                        const SizedBox(height: 15),

                        const Text(
                          "A R Shahrear",
                          style: TextStyle(
                            fontSize: 28,
                            fontWeight: FontWeight.bold,
                          ),
                        ),

                        const SizedBox(height: 5),

                        Text(
                          "Flutter Developer",
                          style: TextStyle(
                            color: Colors.grey.shade600,
                            fontSize: 18,
                          ),
                        ),

                        const SizedBox(height: 15),

                        const Text(
                          "Passionate about creating user-friendly and engaging digital experiences.",
                          textAlign: TextAlign.center,
                          style: TextStyle(fontSize: 16),
                        ),

                        const SizedBox(height: 15),

                        const Divider(),

                        const ListTile(
                          leading: Icon(Icons.email),
                          title: Text("ar.shahrear.dev@gmail.com"),
                          dense: true,
                        ),

                        const ListTile(
                          leading: Icon(Icons.phone),
                          title: Text("+8801872431699"),
                          dense: true,
                        ),

                        const SizedBox(height: 10),

                        Row(
                          children: [
                            Expanded(
                              child: ElevatedButton(
                                onPressed: () {},
                                style: ElevatedButton.styleFrom(
                                  padding: const EdgeInsets.symmetric(
                                    vertical: 12,
                                  ),
                                ),
                                child: const Text("Follow"),
                              ),
                            ),
                            const SizedBox(width: 10),
                            Expanded(
                              child: OutlinedButton(
                                onPressed: () {},
                                style: OutlinedButton.styleFrom(
                                  padding: const EdgeInsets.symmetric(
                                    vertical: 12,
                                  ),
                                ),
                                child: const Text("Message"),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),

                const SizedBox(height: 25),

                Row(
                  children: const [
                    Expanded(child: Divider()),
                    Padding(
                      padding: EdgeInsets.symmetric(horizontal: 10),
                      child: Text(
                        "Interests",
                        style: TextStyle(
                          fontSize: 24,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                    Expanded(child: Divider()),
                  ],
                ),

                const SizedBox(height: 20),

                GridView.builder(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  itemCount: 2,
                  gridDelegate:
                  const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    crossAxisSpacing: 10,
                    mainAxisSpacing: 10,
                    mainAxisExtent: 280,
                  ),
                  itemBuilder: (context, index) {
                    final data = [
                      {
                        "title": "Travel",
                        "subtitle":
                        "Exploring new places around the world",
                        "image":
                        "https://images.unsplash.com/photo-1507525428034-b723cf961d3e?w=500",
                      },
                      {
                        "title": "Photography",
                        "subtitle":
                        "Capturing moments through the lens",
                        "image":
                        "https://images.unsplash.com/photo-1516035069371-29a1b244cc32?w=500",
                      },
                    ];

                    return InterestCard(
                      title: data[index]["title"]!,
                      subtitle: data[index]["subtitle"]!,
                      image: data[index]["image"]!,
                    );
                  },
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class InterestCard extends StatelessWidget {
  final String title;
  final String subtitle;
  final String image;

  const InterestCard({
    super.key,
    required this.title,
    required this.subtitle,
    required this.image,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 3,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
      child: Padding(
        padding: const EdgeInsets.all(8),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(10),
              child: Image.network(
                image,
                height: 100,
                width: double.infinity,
                fit: BoxFit.cover,
              ),
            ),

            const SizedBox(height: 10),

            Text(
              title,
              style: const TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 5),

            Text(
              subtitle,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(
                color: Colors.grey.shade600,
                fontSize: 13,
              ),
            ),

            const Spacer(),

            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () {},
                child: const Text("View More"),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
