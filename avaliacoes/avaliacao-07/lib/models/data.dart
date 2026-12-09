import 'models.dart';

final List<User> users = List.generate(
  7,
  (index) => User(
    id: index,
    name: const [
      Name(first: 'Alex', last: 'Morgan'),
      Name(first: 'Ali', last: 'Connors'),
      Name(first: 'Sam', last: 'Davis'),
      Name(first: 'Sandra', last: 'Adams'),
      Name(first: 'Trevor', last: 'Hansen'),
      Name(first: 'Sean', last: 'Holt'),
      Name(first: 'Julia', last: 'Miller'),
    ][index],
    avatarUrl: 'assets/avatar_${index + 1}.png',
    lastActive: DateTime.now().subtract(
      Duration(minutes: index * 15),
    ),
  ),
);

final List<Email> emails = [
  Email(
    id: 0,
    sender: users[1],
    subject: 'Dinner tonight?',
    body: 'Are you free for dinner tonight? '
        'Let me know what you think!',
    isStarred: true,
  ),
  Email(
    id: 1,
    sender: users[2],
    subject: 'New project',
    body: 'Here are some ideas for our new project. '
        'We can discuss them tomorrow.',
    isRead: true,
  ),
  Email(
    id: 2,
    sender: users[3],
    subject: 'Vacation photos',
    body: 'I wanted to share this beautiful photo '
        'from our vacation.',
    attachments: const [
      Attachment(
        url: 'assets/thumbnail_1.png',
        name: 'Vacation photo',
      ),
    ],
  ),
  Email(
    id: 3,
    sender: users[4],
    subject: 'Meeting tomorrow',
    body: 'Do not forget our meeting tomorrow morning.',
    isRead: true,
  ),
  Email(
    id: 4,
    sender: users[5],
    subject: 'Weekend plans',
    body: 'What are your plans for the weekend?',
  ),
  Email(
    id: 5,
    sender: users[6],
    subject: 'Hello!',
    body: 'It has been a while. Hope you are doing well!',
    isStarred: true,
  ),
];