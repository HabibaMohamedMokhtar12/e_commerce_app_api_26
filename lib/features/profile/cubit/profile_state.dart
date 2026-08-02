import '../data/models/profile_model.dart';

abstract class ProfileStates {}

class ProfileInitialState extends ProfileStates {}

class ProfileLoadingState extends ProfileStates {}

class ProfileSuccessState extends ProfileStates {
  final ProfileModel profile;

  ProfileSuccessState({required this.profile});
}

class ProfileErrorState extends ProfileStates {
  final String errorMessage;

  ProfileErrorState({required this.errorMessage});
}
