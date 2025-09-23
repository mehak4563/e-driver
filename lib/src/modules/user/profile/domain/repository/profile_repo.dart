import 'package:edriver_updated/src/modules/user/profile/data/dtos/profile_dto.dart';
import 'package:edriver_updated/src/modules/user/profile/data/dtos/update_profile_dto.dart';
import 'package:edriver_updated/src/modules/user/profile/domain/entities/update_profile_entity.dart';

///
/// In domain repository we write abstract layer of API to manage it from implementation layer.
///
abstract interface class ProfileRepository {
  Future<GetProfileModel> getProfile();
  Future<UpdateProfileModel> updateProfile(UpdateProfileEntity entity, String imagePath);
  }
