class OnboardingModel {
  final String image;
final String title;
final String desc;

  const OnboardingModel({
    required this.image,
    required this.title,
    required this.desc,
});
}
const List<OnboardingModel> onboardingPages = [
  OnboardingModel(
    image: 'assets/images/onboarding_1.svg',
    title: 'Explore the Cosmos',
    desc:
    'Journey through the universe\nwith daily stunning images\nand discoveries.',
  ),
  OnboardingModel(
    image: 'assets/images/onboarding_2.svg',
    title: 'Discover the Universe',
    desc:
    'Explore fascinating galaxies, stars and mysteries of space.',
  ),
  OnboardingModel(
    image: 'assets/images/onboarding_3.svg',
    title: 'Start Your Journey',
    desc:
    'Discover the wonders of the universe with NASA.',
  ),
];