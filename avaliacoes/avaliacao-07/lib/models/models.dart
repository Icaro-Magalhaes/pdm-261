class Name {
  const Name({
    required this.first,
    required this.last,
  });

  final String first;
  final String last;

  String get fullName => '$first $last';
}

class User {
  const User({
    required this.id,
    required this.name,
    required this.avatarUrl,
    required this.lastActive,
  });

  final int id;
  final Name name;
  final String avatarUrl;
  final DateTime lastActive;
}

class Attachment {
  const Attachment({
    required this.url,
    required this.name,
  });

  final String url;
  final String name;
}

class Email {
  const Email({
    required this.id,
    required this.sender,
    required this.subject,
    required this.body,
    this.attachments = const [],
    this.isRead = false,
    this.isStarred = false,
  });

  final int id;
  final User sender;
  final String subject;
  final String body;
  final List<Attachment> attachments;
  final bool isRead;
  final bool isStarred;
}