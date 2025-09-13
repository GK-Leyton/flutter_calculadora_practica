
import 'dart:convert';

import 'package:calculadora/results_data/results_pojo.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';

class ResultsData{
  static final ResultsData _resultados = ResultsData._constructorPrivado();

  factory ResultsData(){
    return _resultados;
  }

  ResultsData._constructorPrivado();
  String currentOperation ="";
  String currentResult ="";
  final FlutterSecureStorage _storage = const FlutterSecureStorage();
  final List<ResultsPojo> operations = [];


  Future <void> saveData() async{
    //se debe convertir la lista de historial a un JSON
    String operationsJson = jsonEncode(
      operations.map((item) => {
        "operation" : item.operation,
        "result" : item.result
      }).toList()
    );

    await _storage.write(key: "currentOperation" , value: currentOperation);
    await _storage.write(key: "currentResult" , value: currentResult);
    await _storage.write(key: "operations" , value: operationsJson); 
  }

  Future <void> loadData () async{
    currentOperation = await _storage.read(key: "currentOperation") ?? "";
    currentResult = await _storage.read(key: "currentResult") ?? "";

    String? operationsJson = await _storage.read(key: "operations");

    if(operationsJson != null){
      List decoded = jsonDecode(operationsJson);
      operations.clear();
      operations.addAll(
        decoded.map((item) => ResultsPojo(
          operation: item["operation"],
          result: item["result"],
        )),
      );

  }

  }
}