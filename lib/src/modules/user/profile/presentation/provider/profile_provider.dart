import 'package:edriver_updated/src/components/prompts.dart';
import 'package:edriver_updated/src/core/handlers/auth_handler.dart';
import 'package:edriver_updated/src/core/services/network_service/routes/api_routes.dart';
import 'package:edriver_updated/src/core/services/registry_service/di.dart';
import 'package:edriver_updated/src/core/theme/app_colors.dart';
import 'package:edriver_updated/src/core/utils/app_helpers.dart';
import 'package:edriver_updated/src/core/utils/buffers.dart';
import 'package:edriver_updated/src/modules/user/profile/data/dtos/profile_dto.dart';
import 'package:edriver_updated/src/modules/user/profile/data/dtos/update_profile_dto.dart';
import 'package:edriver_updated/src/modules/user/profile/domain/entities/update_profile_entity.dart';
import 'package:edriver_updated/src/modules/user/profile/domain/repository/profile_repo.dart';
import 'package:edriver_updated/src/modules/user/profile/domain/usecases/get_profile_usecase.dart';
import 'package:edriver_updated/src/modules/user/profile/domain/usecases/update_profile_usecase.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:image_picker/image_picker.dart';

final userProfileProvider =
    ChangeNotifierProvider.autoDispose((_) => UserProfileProvider());

class UserProfileProvider extends ChangeNotifier with Buffers {
  XFile? image;
  String imagePath = '';

  void imageChanger() async {
    image = await AppHelpers.pick();
    imagePath = image?.path ?? '';
    notifyListeners();
  }

  final ProfileUsecase _profileUseCase =
      ProfileUsecase(locator<ProfileRepository>());

  final UpdateProfileUsecase _updateProfileUsecase =
      UpdateProfileUsecase(locator<ProfileRepository>());

  GetProfileModel? getProfileData;
  Future<void> getProfile() async {
    await executeAPI(
      apiEndPoint: ApiRoutes.profile,
      onSuccess: () async {
        getProfileData = await _profileUseCase.execute();
        Prompts.showSnackBar(
          getProfileData?.message ?? 'Profile fetched successfully',
        );
      },
    );
  }

  UpdateProfileModel? updateProfileData;
  Future<void> updateProfile(
      {required UpdateProfileEntity entity, required String imagePath}) async {
    await executeAPI(
      apiEndPoint: ApiRoutes.updateUserProfile,
      onSuccess: () async {
        updateProfileData =
            await _updateProfileUsecase.execute(entity, imagePath);
        AuthHandler.ref.user?.name = updateProfileData?.data?.name;
        AuthHandler.ref.user?.email = updateProfileData?.data?.email;
        AuthHandler.ref.user?.phone = updateProfileData?.data?.phone;
        Prompts.showSnackBar(
          'Profile updated successfully.',
          color: AppColors.appColor,
        );
        //AppRouterGo.back();
      },
    );
  }
}
