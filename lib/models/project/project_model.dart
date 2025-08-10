class ProjectModel {
  final String title;
  final String image;
  final String imageGoal;
  final String imageChallenge;
  final String imageResult;
  final String titleDescription;
  final String service;
  final String? descriptionGoal;
  final String? descriptionChallenge;
  final String? descriptionResult;
  final DateTime? timeDate;
  final String? githubUrl;

  ProjectModel({
    required this.title,
    required this.image,
    required this.imageGoal,
    required this.imageChallenge,
    required this.imageResult,
    required this.titleDescription,
    required this.service,
    required this.descriptionGoal,
    required this.descriptionChallenge,
    required this.descriptionResult,
    required this.githubUrl,
    this.timeDate,
  });
}

final projectList = [
  ProjectModel(
    title: 'Waves Of Food',
    titleDescription:
        'Waves of Food evokes the image of cuisine spreading like waves, which can refer to cultural exchange, culinary trends, or diverse experiences from dishes, especially related to the sea or artistic creation in cuisine.',
    service: 'Android Developer | UX/UI | Jetpack Compose',
    descriptionGoal:
        'Android app powered by Kotlin and Jetpack Compose, for multicultural food discovery, ordering, and community engagement. The core goal is to deliver personalized, creative dining experiences inspired by the ripples of trends and cultures. Key features include food recommendations, ordering, and experience sharing.',
    descriptionChallenge:
        'Waves Of Food (Kotlin/Android) is built to make it easy for businesses to deploy powerful applications. This modern template combines innovation with elegant design, data fields or interface elements, containing detailed descriptions of culinary challenges to engage users. With the Waves Of Food app, building a world-class online presence has never been easier.',
    descriptionResult:
        'In short, Waves Of Food is the ultimate solution for food startups and businesses looking for a modern, professional, and feature-rich SaaS template. With its intuitive design, seamless functionality, and flexibility, Waves Of Food enables users to create impressive, high-performance applications that engage users and drive growth.',
    image: 'assets/images/foodproj.png',
    imageGoal: 'assets/images/food1.jpg',
    imageChallenge: 'assets/images/food2.png',
    imageResult: 'assets/images/food3.png',
    timeDate: DateTime(2024, 10),
    githubUrl: 'https://github.com/MyRice25/WFood_app',
  ),
  ProjectModel(
    title: 'Ticket App Hotel',
    titleDescription:
        'Ticket App Hotel is a convenient hotel booking application, providing a variety of options from budget to luxury. Users can easily search, compare prices and book quickly. The application supports secure payment and often has attractive promotions.',
    service: 'Mobile Developer | UX/UI | Flutter/Dart',
    descriptionGoal:
        'Convenient hotel booking application, providing a smooth experience, helping users search, compare prices and book rooms quickly with secure payment. The goal is to build a stable system, friendly interface, attracting loyal users. Using Flutter/Dart, the application ensures cross-platform development, high performance, smooth interface and easy integration and maintenance.',
    descriptionChallenge:
        'Developing a Hotel Ticket App with Flutter/Dart faced many challenges such as integrating APIs from hotel providers to ensure data synchronization and accuracy, optimizing application performance to handle a large number of search and booking requests. In addition, designing a user-friendly interface, supporting multiple languages on both iOS and Android, and ensuring security for payments and user data were key issues to address to provide a smooth and reliable experience.',
    descriptionResult:
        'In conclusion, The Ticket App Hotel application achieves a smooth, user-friendly interface on both iOS and Android thanks to Flutter/Dart. The integrated API system is stable, providing accurate hotel data, supporting quick search and booking. Secure payment and attractive offers help attract a large number of loyal users. Performance optimization ensures a seamless experience even with high traffic.',
    image: 'assets/images/ticketproj.png',
    imageGoal: 'assets/images/ticket1.png',
    imageChallenge: 'assets/images/ticket2.png',
    imageResult: 'assets/images/ticket3.png',
    timeDate: DateTime(2024, 01),
    githubUrl: 'https://github.com/MyRice25/ticket_app',
  ),
  ProjectModel(
    title: 'Phone Store',
    titleDescription:
        'Phone Store is an e-commerce application specializing in selling mobile phones, providing a variety of products from many brands. Users can easily search, compare prices and order quickly. The application supports secure payment, fast delivery and often has attractive promotions.',
    service: 'Android Developer | Java/Kotlin ',
    descriptionGoal:
        'The Phone Store application aims to provide a convenient phone shopping experience, with a friendly interface, supporting search, price comparison and secure payment, aiming to build a loyal customer community through promotions and fast delivery services. Developed in Java/Android, the application ensures smooth running on Android devices, integrates efficient APIs, leverages Android libraries to optimize performance and provides a customizable, easy-to-maintain interface.',
    descriptionChallenge:
        'Developing a Phone Store with Java/Android faces challenges such as integrating APIs to connect with backends from multiple vendors to ensure accurate and synchronized product data, optimizing application performance to handle large amounts of data and transactions. In addition, designing a responsive, smooth interface on a variety of Android devices, along with ensuring security for payments and user data in the complex Android environment are important issues to overcome to provide a seamless and secure shopping experience.',
    descriptionResult:
        'Phone Store app achieves smooth, responsive interface on various Android devices thanks to Java. Stable PHP backend connection system, providing accurate product information and fast transaction processing. Secure payment and fast delivery help attract loyal customers. Performance optimization ensures seamless shopping experience.',
    image: 'assets/images/storeproj.png',
    imageGoal: 'assets/images/store1.png',
    imageChallenge: 'assets/images/store2.png',
    imageResult: 'assets/images/store3.png',
    timeDate: DateTime(2022, 8),
    githubUrl: 'https://github.com/MyRice25/store_phone',
  ),
  ProjectModel(
    title: 'Music App',
    titleDescription:
        'Music App is an online music listening application, providing a diverse music library from many genres and artists. Users can easily search, create playlists and enjoy high-quality music. The application supports offline mode, has a friendly interface and regularly updates new songs.',
    service: 'Mobile Developer | Flutter/Dart | RestfulApi',
    descriptionGoal:
        'Music App aims to provide a smooth music listening experience with a diverse music library, quick search support, personalized playlist creation, offline mode and high sound quality, and regular updates of new songs to attract loyal users on both iOS and Android. Developed with Flutter/Dart, the application ensures smooth operation on multiple platforms, with a friendly interface, effective music API integration, hot reload and rich library for optimal performance, fast development and easy maintenance.',
    descriptionChallenge:
        'The biggest challenge in developing the Music App was optimizing performance when handling large playlists and playing music smoothly. At the same time, designing a friendly interface across multiple devices also required careful adjustments. Integrating the music API and managing offline data also caused some synchronization issues.',
    descriptionResult:
        'The application is complete with full functionality: music playback, search, save favorite songs and offline support. Modern interface, compatible with both Android and iOS. The project is built with Flutter/Dart, saving development time and easy to expand in the future.',
    image: 'assets/images/musicproj.png',
    imageGoal: 'assets/images/music1.png',
    imageChallenge: 'assets/images/music2.png',
    imageResult: 'assets/images/music3.png',
    timeDate: DateTime(2024, 03),
    githubUrl: 'https://github.com/MyRice25/music_app',
  ),
];
