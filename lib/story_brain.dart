import 'story.dart';

class StoryBrain {
  static const _storyData = [
    Story(
      storyTitle: 'Trời tối dần trên đèo. Sau màn sương, bạn thấy một trạm khí tượng bỏ trống. Dưới thung lũng, một ngọn đèn xanh chớp ba lần.',
      choice1: 'Vào trạm khí tượng',
      nextStory1: 1,
      choice2: 'Đi theo ánh đèn',
      nextStory2: 2,
    ),
    Story(
      storyTitle: 'Trong trạm, một chiếc radio vẫn sáng đèn. Bên cạnh là bản đồ có ký hiệu lạ dưới một nếp gấp.',
      choice1: 'Phát tín hiệu cứu hộ',
      nextStory1: 3,
      choice2: 'Xem kỹ bản đồ',
      nextStory2: 4,
    ),
    Story(
      storyTitle: 'Ánh đèn xanh dẫn bạn đến một cây cầu gỗ. Ở đầu cầu có công tắc đèn hiệu. Một căn chòi nhỏ nằm khuất sau rặng thông.',
      choice1: 'Bật đèn hiệu ở đầu cầu',
      nextStory1: 5,
      choice2: 'Tìm manh mối trong chòi',
      nextStory2: 4,
    ),
    Story.ending(
      'Một kiểm lâm trả lời tín hiệu và đến đón bạn. Khi mưa ngớt, hai người cùng quay lại trạm để sửa chiếc radio.',
    ),
    Story(
      storyTitle: 'Ký hiệu trên bản đồ đánh dấu lối mòn xuyên rừng và đường về trạm radio. Bạn còn đủ pin để đi theo một trong hai đường.',
      choice1: 'Đi theo lối mòn xuyên rừng',
      nextStory1: 6,
      choice2: 'Quay về trạm radio',
      nextStory2: 3,
    ),
    Story.ending(
      'Đèn hiệu bật sáng. Một người giữ cầu nhận ra tín hiệu, đưa bạn qua sông và mời bạn trú mưa bên bếp lửa.',
    ),
    Story.ending(
      'Lối mòn đưa bạn đến một ngôi làng nhỏ. Người dân nhận ra ký hiệu trên bản đồ và nhờ bạn đánh dấu lại con đường cho khách đi sau.',
    ),
  ];

  int _storyIndex = 0;

  Story get currentStory => _storyData[_storyIndex];

  void nextStory(int choice) {
    final nextIndex = switch (choice) {
      1 => currentStory.nextStory1,
      2 => currentStory.nextStory2,
      _ => null,
    };

    if (nextIndex != null) {
      _storyIndex = nextIndex;
    }
  }
}
