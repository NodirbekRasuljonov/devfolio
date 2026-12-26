class Project {
  const Project({
    required this.title,
    required this.desc,
    required this.tools,
    required this.repo,
  });

  final String title;
  final String desc;
  final List<String> tools;

  /// The name of the repository on GitHub.
  final String repo;

  Uri get url => Uri.parse('https://github.com/NodirbekRasuljonov/$repo');
}

/// The projects shown on the Projects page, in this order.
const List<Project> projectList = [
  Project(
    title: "DevFolio",
    desc:
        "This app. One Flutter project that runs on Android and on the web, with a contact form on Firebase Cloud Functions and automatic releases to Google Play.",
    tools: ["Flutter", "Firebase", "GitHub Actions"],
    repo: "devfolio",
  ),
  Project(
    title: "Pokémon App",
    desc:
        "Shows Pokémon from the public PokéAPI with their picture, height, weight and type. The data is saved on the phone, and the app switches to offline mode by itself when the connection drops.",
    tools: ["Flutter", "Bloc", "Dio", "Hive"],
    repo: "pokemon",
  ),
  Project(
    title: "Currency Exchange",
    desc:
        "Live exchange rates from the National Bank of Uzbekistan. The latest rates are saved on the phone, so they are still there without internet.",
    tools: ["Flutter", "Dio", "Hive"],
    repo: "exchange",
  ),
  Project(
    title: "Study App",
    desc:
        "A learning app with sign-up, sign-in and password reset. New users go through a short introduction and choose the subjects they are interested in.",
    tools: ["Flutter", "Firebase Auth", "Firestore", "Provider"],
    repo: "Study-App-With-Firebase",
  ),
  Project(
    title: "Grocery Store",
    desc:
        "The interface of a shopping app with more than 20 screens, including sign-in, categories, product pages, coupons, orders, addresses and payment methods.",
    tools: ["Flutter", "Bloc", "SVG"],
    repo: "exam",
  ),
  Project(
    title: "Telegram UI",
    desc:
        "The Telegram interface rebuilt in Flutter: a chat list with swipe actions to pin, mute, archive or delete, private chats, user profiles and dark mode.",
    tools: ["Flutter", "Bloc", "SVG"],
    repo: "telegramui",
  ),
  Project(
    title: "Credit Card UI",
    desc:
        "A form for adding a bank card. The card on the screen fills in while you type, and an animation confirms when it is saved.",
    tools: ["Flutter", "Lottie"],
    repo: "creditcardui",
  ),
];
