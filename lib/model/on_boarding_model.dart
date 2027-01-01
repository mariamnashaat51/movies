import 'package:movies/core/app_assets.dart';

class OnBoardingModel {
  final String imagePath;
  final String title;
  final String? description;

  const OnBoardingModel({
    required this.imagePath,
    required this.title,
    this.description,
  });
  static const List<OnBoardingModel> onBoardingPages = [
    OnBoardingModel(
      imagePath: AppAssets.onBoarding1Image,
      title: 'Find Your Next Favorite Movie Here',
      description: 'Get access to a huge library of movies to suit all tastes. You will surely like it.',
    ),

    OnBoardingModel(
      imagePath: AppAssets.onBoarding2Image,
      title: 'Discover Movies',
      description: 'Explore a vast collection of movies in all qualities and genres. Find your next favorite film with ease.',
    ),

    OnBoardingModel(
      imagePath: AppAssets.onBoarding3Image,
      title: 'Explore All Genres',
      description: 'Discover movies from every genre, in all available qualities. Find something new and exciting to watch every day.',
    ),

    OnBoardingModel(
      imagePath: AppAssets.onBoarding4Image,
      title: 'Create Watchlists',
      description: 'Save movies to your watchlist to keep track of what you want to watch next. Enjoy films in various qualities and genres.',
    ),

    OnBoardingModel(
      imagePath: AppAssets.onBoarding5Image,
      title: 'Rate, Review, and Learn',
      description: "Share your thoughts on the movies you've watched. Dive deep into film details and help others discover great movies with your reviews.",
    ),

    OnBoardingModel(
      imagePath: AppAssets.onBoarding6Image,
      title: 'Start Watching Now',
    ),
  ];
}
