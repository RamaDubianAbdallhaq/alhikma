




abstract class AppSates {}

class AppInitialState extends AppSates {}

class LoadingState extends AppSates {}




class LoginSuccess extends AppSates {
  final String token;
  LoginSuccess(this.token);
}

class LoginError extends AppSates {
  final String message;
  LoginError(this.message);
}



class TeacherSuccess extends AppSates {}

class TeacherError extends AppSates {
  final String message;
  TeacherError(this.message);
}



class ParentSuccess extends AppSates {}

class ParentError extends AppSates {
  final String message;
  ParentError(this.message);
}



class CreateBusMentorSuccess extends AppSates {}

class CreateBusMentorError extends AppSates {
  final String message;
  CreateBusMentorError(this.message);
}




class CreateClassSuccess extends AppSates {}

class CreateClassError extends AppSates {
  final String message;
  CreateClassError(this.message);
}



class StudentSuccess extends AppSates {}

class StudentError extends AppSates {
  final String message;
  StudentError(this.message);
}