class Story {
  const Story({
    required this.storyTitle,
    required this.choice1,
    required this.nextStory1,
    required String this.choice2,
    required int this.nextStory2,
  });

  const Story.ending(this.storyTitle)
    : choice1 = 'Bắt đầu lại',
      nextStory1 = 0,
      choice2 = null,
      nextStory2 = null;

  final String storyTitle;
  final String choice1;
  final int nextStory1;
  final String? choice2;
  final int? nextStory2;
}
