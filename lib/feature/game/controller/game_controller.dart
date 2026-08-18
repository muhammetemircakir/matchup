import 'dart:async';
import 'package:flutter/animation.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:just_audio/just_audio.dart';
import 'package:matchup/core/base/model/words_model.dart';
import 'package:matchup/core/constants/routes/navigation_constants.dart';
import 'package:matchup/core/init/sqflite/db_helper.dart';
import '../../../core/constants/sounds/sounds.dart';
import '../../../core/init/settingsService/settings_service.dart';


class GameController extends GetxController with GetTickerProviderStateMixin{
  late AnimationController _controller;
  late List<Animation<Offset>> animationQuestions;
  late List<Animation<Offset>> animationTargets;
  late List<Animation<Offset>> animationAnswers;
  late AudioPlayer audioPlace;
  late AudioPlayer audioTakeOut;
  late AudioPlayer audioTransition;
  late AudioPlayer audioTransition2;

  DatabaseHelper databaseHelper = DatabaseHelper.instance;
  final wordList = Rxn<List<Words?>?>();
  RxList<Words?> questionList = RxList.generate(5, (index) => null);
  RxList<Words?> answerList = RxList.generate(5, (index) => null);
  RxList<int?> dragList = RxList.generate(5, (index) => null);
  List<Words?> trueList = [];
  List<Words?> falseList = [];

  RxInt score = RxInt(0);
  RxInt counter = RxInt(0);
  RxBool ses = RxBool(false);

  RxInt secondsRemaining = RxInt(60);
  bool _isTimerRunning = true;
  late Timer _timer;

  Future<void> fetchWordList()async{
   wordList.value = await databaseHelper.getWordsForLevel(SettingsService.instance.level.value);
   wordList.value?.shuffle();

  }

  void questionListGenerate() {

    if(counter.value + 5 >= (wordList.value?.length??0))
    {
        wordList.value?.shuffle();
        counter.value = 0;
      }
    for(int i = 0;i<5;i++)
    {
      questionList[i] = wordList.value?[i + counter.value];
      answerList[i] = wordList.value?[i + counter.value];
    }

    answerList.shuffle();
  }

  @override
  void onInit() async{
    animationInit();
    await fetchWordList();
    questionListGenerate();
    _startTimer();
    audioPlace = AudioPlayer()..setAsset(AppSounds.place);
    audioTakeOut = AudioPlayer()..setAsset(AppSounds.takeOut);
    audioTransition = AudioPlayer()..setAsset(AppSounds.comingWords)..play();
    audioTransition2 = AudioPlayer()..setAsset(AppSounds.goingWords);
    super.onInit();
  }

  static Future<void> vibrate() async {
    if(SettingsService.instance.vibration.value)
      {
        await SystemChannels.platform.invokeMethod<void>(
          'HapticFeedback.vibrate',
          'HapticFeedbackType.lightImpact');
      }
  }

  Future<void> playSoundPlace() async {
    if(SettingsService.instance.sounds.value)
      {
        await audioPlace.load();
         await audioPlace.play();
      }
  }

  Future<void> playSoundTakeOut() async {
    if(SettingsService.instance.sounds.value)
      {
        await audioTakeOut.load();
         await audioTakeOut.play();
      }
  }

  Future<void> playSoundTransition() async {
    if(SettingsService.instance.sounds.value)
      {
        await audioTransition.load();
         await audioTransition.play();
      }
  }

  Future<void> playSoundTransition2() async {
    if(SettingsService.instance.sounds.value)
      {
        await audioTransition2.load();
         await audioTransition2.play();
      }
  }

  @override
  void onClose() {
    // TODO: implement onClose
    _controller.dispose();
    _timer.cancel();
    super.onClose();
  }

  @override
  void dispose() {
    _controller.dispose();
    _timer.cancel();
    // TODO: implement dispose
    super.dispose();
  }

  void changeMute()async{
     await SettingsService.instance.changeSound();
  }

  void removeDragList(int listIndex)async{
    if(dragList[listIndex]!=null)
      {
        dragList[listIndex] = null;
        await playSoundTakeOut();
      }
  }

  Future<void> addDragList({required int listIndex,required int index})async{
    dragList[listIndex] = index;
    vibrate();
    await playSoundPlace();

    if(!dragList.contains(null))
      {
        await nextQuestions();
      }
  }

  void animationInit(){
    _controller = AnimationController(duration: const Duration(milliseconds: 1000), vsync:this,)..repeat(reverse: true);
    animationQuestions = List.generate(5, (index) => Tween<Offset>(
      begin: Offset(-(1.2+(index%10).toDouble()),0),
      end: Offset(0,0),
    ).animate(CurvedAnimation(parent: _controller,curve: Curves.easeInOutCubic)));
    animationTargets = List.generate(5, (index) => Tween<Offset>(begin: Offset((1.2+(index%10).toDouble()),0),
      end: Offset(0,0),).animate(CurvedAnimation(parent: _controller,curve: Curves.easeInOutCubic)));
    animationAnswers = List.generate(5, (index) => Tween<Offset>(begin: Offset(0,(1+ index%10).toDouble()), end: Offset(0,0),).animate(CurvedAnimation(parent: _controller,curve: Curves.easeInOutCubic)));
    _controller.forward();
  }

  Future<void> nextQuestions()async{
    control();
    playSoundTransition2();
    await _controller.reverse().orCancel;
    playSoundTransition();
    dragList.value = List.generate(5, (index) => null);
    counter.value+=5;

    questionListGenerate();
    await _controller.forward().orCancel;
  }

  void _startTimer() {
    _timer = Timer.periodic(Duration(seconds: 1), (timer) {
      if (secondsRemaining.value > 0) {
        secondsRemaining.value--;
      } else {
          finishGame();
        _timer.cancel();
      }
    });
  }

  void pauseOrResumeTimer() {
    if (_isTimerRunning) {
      _timer.cancel();
    } else {
      _startTimer();
    }
    _isTimerRunning = !_isTimerRunning;
  }

  void control(){
    for(int i = 0 ; i < 5 ; i++)
      {
        if(questionList[i] == answerList[dragList[i]!])
        {
          trueList.add(questionList[i]);
          score += 10;
        }
        else
          {
            falseList.add(questionList[i]);
          }
    }
  }


  void finishGame()
  {
    goToResultScreen();
  }
  void goToResultScreen ()
  {
    Get.toNamed(Routes.RESULT,arguments:
      {
        "trueList": trueList,
        "falseList":falseList,
        "score":score
      }
    );
  }

}