// abstract class BookStates {}

// class BookInitialState extends BookStates {}

// class BookLoadingState extends BookStates {}

// class BookSuccessState extends BookStates {}

// class BookErrorState extends BookStates {
//   final String error;
//   BookErrorState(this.error);
// }

abstract class BookStates {}

class BookInitialState extends BookStates {}

class BookLoadingState extends BookStates {}

class BookSuccessState extends BookStates {}

class BookErrorState extends BookStates {
  final String message;
  BookErrorState(this.message);
}

// حالات جلب الأحاديث
class HadithsLoadingState extends BookStates {}

class HadithsSuccessState extends BookStates {}

class HadithsErrorState extends BookStates {
  final String message;
  HadithsErrorState(this.message);
}

// حالات تفاصيل الحديث
class HadithDetailsLoadingState extends BookStates {}

class HadithDetailsSuccessState extends BookStates {}

class HadithDetailsErrorState extends BookStates {
  final String message;
  HadithDetailsErrorState(this.message);
}

// حالات التسجيل
class RecordingUploadingState extends BookStates {}

class RecordingUploadedState extends BookStates {
  final String transcription;
  RecordingUploadedState(this.transcription);
}

class RecordingErrorState extends BookStates {
  final String message;
  RecordingErrorState(this.message);
}
