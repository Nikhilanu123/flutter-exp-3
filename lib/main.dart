import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

// Wishlist Item model
class WishlistItem {
  final String title;
  final String description;
  final String imageUrl;

  WishlistItem(
      {required this.title, required this.description, required this.imageUrl});
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Wishlist & Favourites',
      debugShowCheckedModeBanner: false,
      home: WishlistScreen(),
    );
  }
}

class WishlistScreen extends StatelessWidget {
  WishlistScreen({super.key});

  // List of Wishlist Items (Dynamic Data)
  final List<WishlistItem> wishlist = [
    WishlistItem(
      title: "MacBook Pro",
      description: "Powerful laptop for work & creativity",
      imageUrl: "https://images.pexels.com/photos/18105/pexels-photo.jpg",
    ),
    WishlistItem(
      title: "Gaming Console",
      description: "Next-gen gaming experience",
      imageUrl: "https://images.pexels.com/photos/275033/pexels-photo-275033.jpeg",
    ),
    WishlistItem(
      title: "Nike Shoes",
      description: "Comfortable running & casual wear",
      imageUrl:
          "https://images.pexels.com/photos/2529148/pexels-photo-2529148.jpeg",
    ),
    WishlistItem(
      title: "Self Help Book",
      description: "Grow with inspirational knowledge",
      imageUrl:
          "https://images.pexels.com/photos/415078/pexels-photo-415078.jpeg",
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          "Wishlist & Favourites ❤️",
          style: TextStyle(
            fontWeight: FontWeight.bold,
            letterSpacing: 1.5,
          ),
        ),
        backgroundColor: Colors.pinkAccent,
        centerTitle: true,
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(10),
        itemCount: wishlist.length,
        itemBuilder: (context, index) {
          final item = wishlist[index];
          return WishlistCard(
            title: item.title,
            description: item.description,
            imageUrl: item.imageUrl,
          );
        },
      ),
    );
  }
}

class WishlistCard extends StatelessWidget {
  final String title;
  final String description;
  final String imageUrl;

  const WishlistCard({
    super.key,
    required this.title,
    required this.description,
    required this.imageUrl,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      margin: const EdgeInsets.symmetric(vertical: 8),
      elevation: 4,
      child: Padding(
        padding: const EdgeInsets.all(12.0),
        child: Row(
          children: [
            // Wishlist Item Image
            ClipRRect(
              borderRadius: BorderRadius.circular(8),
              child: Image.network(
                imageUrl,
                width: 80,
                height: 80,
                fit: BoxFit.cover,
              ),
            ),
            const SizedBox(width: 15),

            // Wishlist Title + Description + Button
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    description,
                    style: const TextStyle(
                      fontSize: 14,
                      color: Colors.grey,
                    ),
                  ),
                  const SizedBox(height: 8),
                  ElevatedButton.icon(
                    onPressed: () {
                      // Show Dialog when item is added
                      showDialog(
                        context: context,
                        builder: (context) => AlertDialog(
                          title: const Text("Added to Favourites ❤️"),
                          content: Text("$title has been added successfully!"),
                          actions: [
                            TextButton(
                              onPressed: () => Navigator.pop(context),
                              child: const Text("OK"),
                            ),
                          ],
                        ),
                      );
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.pinkAccent,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(20),
                      ),
                      padding: const EdgeInsets.symmetric(
                          horizontal: 16, vertical: 8),
                    ),
                    icon: const Icon(Icons.favorite, size: 18),
                    label: const Text("Add to Favourites"),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}