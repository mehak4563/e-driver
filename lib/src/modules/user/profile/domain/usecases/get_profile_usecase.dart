
import 'package:edriver_updated/src/modules/user/profile/data/dtos/profile_dto.dart';
import 'package:edriver_updated/src/modules/user/profile/domain/repository/profile_repo.dart';


class ProfileUsecase {
  final ProfileRepository _profileRepo;

  ProfileUsecase(this._profileRepo);

  Future<GetProfileModel> execute() {
    return _profileRepo.getProfile();
  }
}
