
import 'package:calculadora/results_data/results_data.dart';
import 'package:math_expressions/math_expressions.dart';


class Operaciones{
  
  void validarUltimoCaracter(String value){
    
    
    List<String> operadores = ["%" , "/" , "*" , "-" , "+" , "."];

    if(ResultsData().currentOperation == ""){
      ResultsData().currentOperation = "0$value";
    }else{
      String lastChar = ResultsData().currentOperation[ResultsData().currentOperation.length -1 ];
      if(!operadores.contains(lastChar)){
      ResultsData().currentOperation = ResultsData().currentOperation + value; 
      //print("Ingresando 1");
    }
    else if(operadores.contains(lastChar) && lastChar != value){
      ResultsData().currentOperation = ResultsData().currentOperation.substring(0 , ResultsData().currentOperation.length-1) + value; 
      //print("Ingresando 2");
    }else if(operadores.contains(lastChar) && lastChar != value){
      ResultsData().currentOperation = ResultsData().currentOperation + value;
      //print("Ingresando 3");
    }
    
  }
    }

    void evaluar(){      
      Parser p = Parser();
      String aux = ResultsData().currentOperation.replaceAll("e", "2.71828");
      Expression exp = p.parse(aux);
      ContextModel cm = ContextModel();
      ResultsData().currentResult = exp.evaluate(EvaluationType.REAL, cm).toString();      
    }

    
}