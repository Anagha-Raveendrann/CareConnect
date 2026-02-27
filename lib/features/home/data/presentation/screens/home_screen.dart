import 'package:care_connect/features/home/data/models/feed_model.dart';
import 'package:care_connect/features/home/data/presentation/widgets/category_list.dart';
import 'package:care_connect/features/home/data/presentation/widgets/feed_card.dart';
import 'package:flutter/material.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int selectedIndex = 0;

  final List<String> categories = [
    "Explore",
    "Trending",
    "All Categories"
  ];

  final List<FeedModel> posts = [
    FeedModel(
      name: "Anagha Krishna",
      profileImage: "assets/profile.jpg",
      postImage: "assets/teacher1.jpg",
      time: "5 days ago",
      description:
          "Lorem ipsum dolor sit amet consectetur. Leo ac lorem faucibus facilisis tellus.",
    ),
    FeedModel(
      name: "Gokul Krishna",
      profileImage: "assets/profile.jpg",
      postImage: "assets/teacher2.jpg",
      time: "5 days ago",
      description:
          "At vitae dis commodo nunc sollicitudin elementum suspendisse.",
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0F0F0F),
      floatingActionButton: FloatingActionButton(
        backgroundColor: Colors.red,
        onPressed: () {},
        child: const Icon(Icons.add),
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [

              /// Header
              const SizedBox(height: 20),
              const Text(
                "Hello Maria",
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const Text(
                "Welcome back to Section",
                style: TextStyle(color: Colors.grey),
              ),

              const SizedBox(height: 20),

              /// Category Chips
              SizedBox(
                height: 40,
                child: ListView.separated(
                  scrollDirection: Axis.horizontal,
                  itemCount: categories.length,
                  separatorBuilder: (_, __) => const SizedBox(width: 10),
                  itemBuilder: (context, index) {
                    return CategoryList(
                      title: categories[index],
                      isSelected: selectedIndex == index,
                      onTap: () {
                        setState(() {
                          selectedIndex = index;
                        });
                      },
                    );
                  },
                ),
              ),

              const SizedBox(height: 20),

              /// Posts List
              Expanded(
                child: ListView.builder(
                  itemCount: posts.length,
                  itemBuilder: (context, index) {
                    return PostCard(
                      post: posts[index],
                      onPlayTap: () {
                        print("Play tapped: ${posts[index].name}");
                      },
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}