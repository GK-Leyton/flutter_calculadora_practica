
import 'package:calculadora/funciones_utiles/operaciones.dart';
import 'package:calculadora/results_data/results_data.dart';
import 'package:calculadora/results_data/results_pojo.dart';
import 'package:flutter/material.dart';

class Buttons {
        
  Buttons(){
    asignarFuncionesBotones();
  }
  
  static final Operaciones op =  Operaciones();

  Map<String, ButtonDetail> botones = {    
    "ej": ButtonDetail(proceso: (){} , buttonColor: Colors.blue),
    "88": ButtonDetail(proceso: (){} , buttonColor: null),
    "77": ButtonDetail(proceso: (){} , buttonColor: null),
    "66": ButtonDetail(proceso: (){} , buttonColor: null),
    "55": ButtonDetail(proceso: (){} , buttonColor: null),
    "44": ButtonDetail(proceso: (){} , buttonColor: null),
    "33": ButtonDetail(proceso: (){} , buttonColor: null),
    "22": ButtonDetail(proceso: (){} , buttonColor: null),
    "11": ButtonDetail(proceso: (){} , buttonColor: null),
    "AC": ButtonDetail(proceso: (){} , buttonColor: Colors.green),
    "C": ButtonDetail(proceso: (){} , buttonColor: Colors.red),
    "%": ButtonDetail(proceso: (){} , buttonColor: null),
    "/": ButtonDetail(proceso: (){} , buttonColor: null),
    "7": ButtonDetail(proceso: (){} , buttonColor: null),
    "8": ButtonDetail(proceso: (){} , buttonColor: null),
    "9": ButtonDetail(proceso: (){} , buttonColor: null),
    "*": ButtonDetail(proceso: (){} , buttonColor: null),
    "4": ButtonDetail(proceso: (){} , buttonColor: null),
    "5": ButtonDetail(proceso: (){} , buttonColor: null),
    "6": ButtonDetail(proceso: (){} , buttonColor: null),
    "-": ButtonDetail(proceso: (){} , buttonColor: null),
    "1": ButtonDetail(proceso: (){} , buttonColor: null),
    "2": ButtonDetail(proceso: (){} , buttonColor: null),
    "3": ButtonDetail(proceso: (){} , buttonColor: null),
    "+": ButtonDetail(proceso: (){} , buttonColor: null),
    "e": ButtonDetail(proceso: (){} , buttonColor: null),
    "0": ButtonDetail(proceso: (){} , buttonColor: null),
    ".": ButtonDetail(proceso: (){} , buttonColor: null),
    "=": ButtonDetail(proceso: (){} , buttonColor: null),
  };


  void asignarFuncionesBotones (){
    List<String> operadores = ["%" , "/" , "*" , "-" , "+" , "."];
    botones.forEach((key, value) {
  // Aquí puedes usar 'key' y 'value'
      int? aux = int.tryParse(key);
      
      if(aux != null || key == "e"){        
        value.proceso = (){
          if(ResultsData().currentResult.isNotEmpty){
            ResultsData().currentResult = "";
            ResultsData().currentOperation = key;  
          }else{
            ResultsData().currentOperation += key; 
          }
          
          
          };
      }else if (operadores.contains(key)){
        value.proceso = (){
          if(ResultsData().currentResult.isNotEmpty){
            ResultsData().currentOperation = ResultsData().currentResult + key;
            ResultsData().currentResult = "";
          }else{
            op.validarUltimoCaracter(key);
          }          
          };
      }else if(key == "AC"){
        value.proceso = () {
          ResultsData().currentOperation = "" ;
          ResultsData().currentResult = "" ;
          };        
      }else if(key == "C"){
        value.proceso = () {if(ResultsData().currentOperation.isNotEmpty){ResultsData().currentOperation = ResultsData().currentOperation.substring(0 , ResultsData().currentOperation.length-1);}};
      }else if(key == "="){

        value.proceso = () {          
          if(ResultsData().currentOperation.isNotEmpty){
            
            if(!operadores.contains(ResultsData().currentOperation.substring(ResultsData().currentOperation.length-1))){
              op.evaluar();
              evaluarDecimales();
              ResultsData().operations.add(ResultsPojo(operation: ResultsData().currentOperation , result: ResultsData().currentResult) );
              ResultsData().saveData();
            }else{
              ResultsData().currentOperation = ResultsData().currentOperation.substring(0 , ResultsData().currentOperation.length -1);
              op.evaluar();
              evaluarDecimales();
              ResultsData().operations.add(ResultsPojo(operation: ResultsData().currentOperation , result: ResultsData().currentResult) );
              ResultsData().saveData();
            }
          }
          
          };
        
      }

      
    });
  }

  void evaluarDecimales(){
          
    if(ResultsData().currentResult.endsWith(".0")){
      ResultsData().currentResult = ResultsData().currentResult.substring(0 , ResultsData().currentResult.length-2);
    }
    }
    

}


class ButtonDetail{
   Function proceso;
   final Color? buttonColor;

  ButtonDetail({required this.proceso, this.buttonColor});
}
