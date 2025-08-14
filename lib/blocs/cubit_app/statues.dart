


import 'package:alhikma/Models/LoginModel.dart';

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



class registerSuccess extends AppSates {}

class registerError extends AppSates {
  final String message;
  registerError(this.message);
}



class LogoutSuccess extends AppSates {}



abstract class ProfileState {}

class ProfileInitial extends ProfileState {}

class ProfileLoading extends ProfileState {}

class ProfileLoaded extends ProfileState {
  final LoginModel profile;
  ProfileLoaded(this.profile);
}

class ProfileError extends ProfileState {
  final String message;
  ProfileError(this.message);
}