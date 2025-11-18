import 'package:flutter/foundation.dart';
import '../models/profile_model.dart';

class ProfileProvider extends ChangeNotifier {
  Profile? _profile;
  
  Profile? get profile => _profile;
  
  bool get hasProfile => _profile != null;

  void updateProfile(Profile newProfile) {
    _profile = newProfile;
    notifyListeners();
  }

  void deleteProfile() {
    _profile = null;
    notifyListeners();
  }
}
