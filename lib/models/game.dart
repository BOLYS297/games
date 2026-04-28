class Game {
  late String bgImage;
  late String icon;
  late String name;
  late String type;
  late num score;
  late num download;
  late num review;
  late String description;
  List<String> images;

  Game(
    this.bgImage,
    this.icon,
    this.name,
    this.type,
    this.score,
    this.download,
    this.review,
    this.description,
    this.images,
  );

  static List<Game> games() {
    return [
      Game(
        'assets/images/images5.jpg',
        'assets/images/images11.jpg',
        'League of Legends',
        'Action, Shooter',
        4.5,
        5000000,
        1000000,
        "League of Legends: Modern Warfare II is a first-person shooter video game developed by Infinity Ward and published by Activision. It is the sequel to the 2019 reboot of Call of Duty: Modern Warfare and the nineteenth installment in the overall Call of Duty series. The game was released on October 28, 2022, for PlayStation 4, PlayStation 5, Windows, Xbox One, and Xbox Series X/S.",
        [
          'assets/images/images4.jpg',
          'assets/images/images7.jpg',
          'assets/images/images10.jpg',
          'assets/images/images11.jpg',
        ],
      ),
      Game(
        'assets/images/téléchargement.jpg',
        'assets/images/images14.jpg',
        'Super Mario:',
        'Action, Shooter',
        4.5,
        5000000,
        1000000,
        "Super Mario: Modern Warfare II is a first-person shooter video game developed by Infinity Ward and published by Activision. It is the sequel to the 2019 reboot of Call of Duty: Modern Warfare and the nineteenth installment in the overall Call of Duty series. The game was released on October 28, 2022, for PlayStation 4, PlayStation 5, Windows, Xbox One, and Xbox Series X/S.",
        [
          'assets/images/images1.jpg',
          'assets/images/images2.jpg',
          'assets/images/images3.jpg',
          'assets/images/images9.jpg',
        ],
      ),
    ];
  }
}
