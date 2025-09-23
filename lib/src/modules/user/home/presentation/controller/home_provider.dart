import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';


final homePageProvider = ChangeNotifierProvider.autoDispose<HomePageNotifier>(
      (ref) => HomePageNotifier(),
);

class HomePageState extends ChangeNotifier {
  bool showFirstImage;

  HomePageState({this.showFirstImage = true});

  void toggleImage() {
    showFirstImage = !showFirstImage;
    notifyListeners();
  }

  HomePageState copyWith({bool? showFirstImage}) {
    return HomePageState(
      showFirstImage: showFirstImage ?? this.showFirstImage,
    );
  }
}

class HomePageNotifier extends ChangeNotifier {
  final HomePageState _state;

  HomePageNotifier() : _state = HomePageState() {
    _startImageSwitching();
  }

  HomePageState get state => _state;

  void _startImageSwitching() {
    Future.delayed(const Duration(seconds: 3), () {
      _state.toggleImage();
      notifyListeners();
      _startImageSwitching();
    });
  }

  
}

