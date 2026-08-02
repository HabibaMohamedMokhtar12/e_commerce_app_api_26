import 'package:ecommerce_app_api_26/features/profile/cubit/profile_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../data/profile_api/profile_api.dart';
import 'profile_state.dart';

class ProfileCubit extends Cubit<ProfileStates> {
  ProfileCubit() : super(ProfileInitialState());

  ProfileApi profileApi = ProfileApi();

  Future<void> getProfile() async {
    emit(ProfileLoadingState());

    try {
      final profile = await profileApi.getProfile();

      emit(ProfileSuccessState(profile: profile));
    } catch (e) {
      emit(ProfileErrorState(errorMessage: e.toString()));
    }
  }
}
