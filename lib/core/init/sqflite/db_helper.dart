import 'dart:io';
import 'package:flutter/services.dart';
import 'package:matchup/core/base/model/words_model.dart';
import 'package:matchup/core/extension/db_table_extension.dart';
import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';


class DatabaseHelper {
  static const String _dbName ="matchup.db";
  static const String _dbUserName ="fitnessUser.db";
  static const String _UserTableWorkouts ="workouts";
  static const String _UserTableExercise="exercise";
  static const String _UserId ="id";

  static final DatabaseHelper _instance = DatabaseHelper._internal();
  static DatabaseHelper get instance => _instance;

  Database? database;
  Database? databaseUser;


  DatabaseHelper._internal();

  Future<Database> getDatabase() async{
    if(database == null){
      database = await _initializeDatabase();

      return database!;
    }else{
      return database!;
    }
  }

  Future<Database> _initializeDatabase() async {

    var databasesPath = await getDatabasesPath();
    var path = join(databasesPath, _dbName);

    var exists = await databaseExists(path);

    if (!exists) {
      try {
        await Directory(dirname(path)).create(recursive: true);
      } catch (_) {}

      ByteData data = await rootBundle.load(join("assets/data",_dbName));
      List<int> bytes = data.buffer.asUint8List(data.offsetInBytes, data.lengthInBytes);

      await File(path).writeAsBytes(bytes, flush: true);
    }
    else {
    }


    return await openDatabase(path, readOnly: false,version: 2);
  }

  Future<List<Map<String,dynamic>>> fetchTable({required TableName tableName}) async{
    return await database!.query(tableName.rawValue);
  }

  Future<List<Words?>?> getWordsForLevel(int level) async {
    final results = await database!.query(
      TableName.WORDS.rawValue,
      where: 'level IN ($level)',
    );

    return results.map((wordMap) {
      return Words.fromMap(wordMap);
    }).toList();

  }

 /* Future<List<Exercises>> getExercisesByIds(String ids) async {
    final results = await database!.query(
      TableName.EXERCISE.rawValue,
      where: 'id IN ($ids)',
    );

    return results.map((exerciseMap) {
      return Exercises.fromMap(exerciseMap);
    }).toList();
  }

  Future<WorkOuts> fetchWorkoutsProgramById(String id) async {
    final results = await database!.query(
      TableName.WORKOUTS.rawValue,
      where: 'id = $id',
    );

    if (results.isNotEmpty) {
      return WorkOuts.fromMap(results.first);
    } else {
      throw Exception("Veri bulunamadı");
    }
  }


/// DATABASE USER LOCAL
  Future<Database> getDatabaseUser() async{
    if(databaseUser == null){
      databaseUser = await _initializeDatabaseUser();
      return databaseUser!;
    }else{
      return databaseUser!;
    }
  }

  Future<Database> _initializeDatabaseUser() async {
    Directory paths = await getApplicationDocumentsDirectory();
    String dbPath = join(paths.path, _dbUserName);
    return openDatabase(dbPath, version: 1, onCreate: _createDB);
  }

  Future<void> _createDB(Database db, int version) async {
    await db.execute("CREATE TABLE $_UserTableWorkouts ($_UserId INTEGER )");
    await db.execute("CREATE TABLE $_UserTableExercise ($_UserId INTEGER )");
  }

  Future<List<WorkOuts>> fetchWorkouts() async{
    var dblist= await databaseUser!.query(_UserTableWorkouts);
    var list = List<WorkOuts>.empty(growable: true);
    var list1 = List<int>.empty(growable: true);
    for(Map map in dblist){
      list1.add(json.decode(json.encode(map))['id']);
    }
    var futures = list1.map((element) {
      return fetchWorkoutsProgramById(element.toString());
    });

    list = await Future.wait(futures);

    return list;
  }

  Future<int> addWorkouts(WorkOuts value) async{
    return await databaseUser!.insert(_UserTableWorkouts,{"id":value.id},);
  }

  Future<int> deleteWorkouts(WorkOuts value) async{
   return await databaseUser!.delete(_UserTableWorkouts, where: '$_UserId = ? ', whereArgs: [value.id]);
  }

  Future<bool> checkFavorite(WorkOuts value) async{

    var list = await databaseUser!.query(_UserTableWorkouts, where: '$_UserId = ? ', whereArgs: [value.id]);

    return list.isEmpty ? false : true;
  }

  /// Exercise

  Future<List<Exercises>> fetchExercises() async{
    var dblist= await databaseUser!.query(_UserTableExercise);

    var list = List<Exercises>.empty(growable: true);
    var list1 = List<int>.empty(growable: true);
    for(Map map in dblist){
      list1.add(json.decode(json.encode(map))['id']);
    }
      list = await getExercisesByIds(list1.join(","));

    return list;
  }

  Future<int> addExercises(Exercises value) async{
    return await databaseUser!.insert(_UserTableExercise,{"id":value.id},);
  }

  Future<int> deleteExercises(Exercises value) async{
    return await databaseUser!.delete(_UserTableExercise, where: '$_UserId = ? ', whereArgs: [value.id]);
  }

  Future<bool> checkExercises(Exercises value) async{

    var list = await databaseUser!.query(_UserTableExercise, where: '$_UserId = ? ', whereArgs: [value.id]);

    return list.isEmpty ? false : true;
  }


*/



}
