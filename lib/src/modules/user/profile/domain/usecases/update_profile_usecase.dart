
import 'package:edriver_updated/src/modules/user/profile/data/dtos/update_profile_dto.dart';
import 'package:edriver_updated/src/modules/user/profile/domain/entities/update_profile_entity.dart';
import 'package:edriver_updated/src/modules/user/profile/domain/repository/profile_repo.dart';


class UpdateProfileUsecase {
  final ProfileRepository _profileRepo;

  UpdateProfileUsecase(this._profileRepo);

  Future<UpdateProfileModel> execute(UpdateProfileEntity entity, String imagePath) {
    return _profileRepo.updateProfile(entity, imagePath);
  }
}
