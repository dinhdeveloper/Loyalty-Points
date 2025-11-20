import 'package:flutter/material.dart';
import 'package:shimmer/shimmer.dart';

class FacebookLikeStories extends StatefulWidget {
  const FacebookLikeStories({super.key});

  @override
  _FacebookLikeStoriesState createState() => _FacebookLikeStoriesState();
}

class _FacebookLikeStoriesState extends State<FacebookLikeStories> {
  final PageController _pageController = PageController();
  int _currentStoryIndex = 0;

  final List<Story> stories = [
    Story(
      imageUrl: 'https://images.unsplash.com/photo-1473186505569-9c61870c11f9?w=800',
      userName: 'Book on Table',
    ),
    Story(
      imageUrl: 'https://images.unsplash.com/photo-1512820790803-83ca734da794?w=800',
      userName: 'Hardcover Book',
    ),
    Story(
      imageUrl: 'https://images.unsplash.com/photo-1524995997946-a1c2e315a42f?w=800',
      userName: 'Open Book',
    ),
    Story(
      imageUrl: 'https://images.unsplash.com/photo-1509021436665-8f07dbf5bf1d?w=800',
      userName: 'Stack of Books',
    ),
    Story(
      imageUrl: 'https://images.unsplash.com/photo-1491841573634-28140fc7ced7?w=800',
      userName: 'Vintage Books',
    ),
    Story(
      imageUrl: 'https://images.unsplash.com/photo-1481627834876-b7833e8f5570?w=800',
      userName: 'Bookshelf',
    ),
    Story(
      imageUrl: 'https://images.unsplash.com/photo-1524578271613-d550eacf6090?w=800',
      userName: 'Journal Writing',
    ),
    Story(
      imageUrl: 'https://images.unsplash.com/photo-1507842217343-583bb7270b66?w=800',
      userName: 'Classic Literature',
    ),
  ];

  void _goToNextStory() {
    if (_currentStoryIndex < stories.length - 1) {
      _pageController.nextPage(
        duration: Duration(milliseconds: 300),
        curve: Curves.easeInOut,
      );
    }
  }

  void _goToPreviousStory() {
    if (_currentStoryIndex > 0) {
      _pageController.previousPage(
        duration: Duration(milliseconds: 300),
        curve: Curves.easeInOut,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(10),
      child: GestureDetector(
        onTapDown: (details) {
          double screenWidth = MediaQuery.of(context).size.width;
          if (details.localPosition.dx > screenWidth / 2) {
            _goToNextStory();
          } else {
            _goToPreviousStory();
          }
        },
        child: Stack(
          children: [
            // Story content
            PageView.builder(
              controller: _pageController,
              itemCount: stories.length,
              onPageChanged: (index) {
                setState(() {
                  _currentStoryIndex = index;
                });
              },
              itemBuilder: (context, index) {
                return SizedBox(
                  width: MediaQuery.of(context).size.width,
                  height: 100,
                  child: Image.network(
                    stories[index].imageUrl,
                    fit: BoxFit.cover,
                    loadingBuilder: (context, child, loadingProgress) {
                      if (loadingProgress == null) return child;
                      return Shimmer.fromColors(
                        baseColor: Colors.grey.shade300,
                        highlightColor: Colors.grey.shade100,
                        child: Container(
                          color: Colors.grey.shade300,
                        ),
                      );
                    },
                    errorBuilder: (context, error, stackTrace) {
                      return Center(
                        child: Icon(Icons.error, color: Colors.red),
                      );
                    },
                  ),
                );
              },
            ),

            // Progress indicators
            Positioned(
              top: 20,
              left: 16, // Tăng khoảng cách từ cạnh
              right: 16,
              child: Row(
                children: List.generate(stories.length, (index) {
                  return Expanded(
                    child: Container(
                      height: 3,
                      margin: EdgeInsets.symmetric(horizontal: 2),
                      decoration: BoxDecoration(
                        color: _currentStoryIndex == index
                            ? Colors.white
                            : Colors.white.withOpacity(0.5),
                        borderRadius: BorderRadius.circular(2),
                      ),
                    ),
                  );
                }),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class Story {
  final String imageUrl;
  final String userName;

  Story({required this.imageUrl, required this.userName});
}