class AutomaticCheck {
  final String title;
  final String? subtitle;
  final bool isCompleted;

  const AutomaticCheck({
    required this.title,
    this.subtitle,
    this.isCompleted = false,
  });
}
