import 'package:calculadora/results_data/results_data.dart';
import 'package:calculadora/widgets/CalcButton.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'buttons/buttons.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await ResultsData().loadData();
  runApp(MyApp());
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  Buttons utiles = Buttons();

  late final keys = utiles.botones.keys.toList();
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: "Calculadora",
      home: Scaffold(        
        backgroundColor: Color(0xFF283637),
        body: SafeArea(
          child: Container(
            width: double.infinity,
            padding: EdgeInsets.only(left: 12, right: 12),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                Container(
                  padding: EdgeInsets.only(top: 5, bottom: 5),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(16),
                    color: Color(0xFF505E5F),
                  ),
                  height: 200,
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Column(
                        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                        children: [
                          Container(
                            height: 190,
                            width: 150,
                            margin: EdgeInsets.only(left: 5),
                            alignment: Alignment(0, 0),
                            decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(16),
                                  color: (ResultsData().operations.isNotEmpty) ? Color(0xFF283637) :Color(0xFF505E5F),
                                ),
                            child: SingleChildScrollView(                                                                                        
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.center,
                                  children: [...pintarHistorial()],
                                ),
                              
                            ),
                          ),
                        ],
                      ),
          
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.end,
                          mainAxisAlignment: MainAxisAlignment.end,
                          children: [
                            Container(
                              alignment: Alignment(1, 1),
                              child: Padding(
                                padding: EdgeInsetsGeometry.only(
                                  left: 12,
                                  right: 12,     
                                  bottom: 20                                                           
                                ),
                                child: SingleChildScrollView(
                                  scrollDirection: Axis.horizontal,
                                  child: Text(
                                    ResultsData().currentOperation,
                                    style: GoogleFonts.rubik(
                                      textStyle: TextStyle(
                                        fontSize: (ResultsData().currentResult != "" ) ? 20 : 28 ,
                                        color: Colors.white,
                                        height: 1.0
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                            ),
                            Container(
                              alignment: Alignment(1, 1),                            
                              child: Padding(
                                padding: EdgeInsetsGeometry.only(
                                  left: 12,
                                  right: 12,   
                                  bottom: 20                                                             
                                ),
                                child: SingleChildScrollView(
                                  scrollDirection: Axis.horizontal,
                                  child: Text(
                                    ResultsData().currentResult,
                                    style: GoogleFonts.rubik(
                                      textStyle: TextStyle(
                                        fontSize: 35,
                                        color: Colors.white,
                                        height: 1.0
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
                Expanded(
                  child: SingleChildScrollView(
                    child: Column(children: [...generarTeclado()]),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  List<Widget> generarTeclado() {
    int ini = 0;
    int fin = utiles.botones.length % 4;
    List<Widget> filas = [];
    do {
      filas.add(generarFila(ini, fin));
      ini = fin;
      fin += 4;
    } while (fin <= utiles.botones.length);
    return filas;
  }

  Widget generarFila(int ini, int fin) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      children: [
        for (int i = ini; i < fin; i++)
          Calcbutton(
            callback: () {
              setState(() {
                utiles.botones[keys[i]]!.proceso();
              });
            },
            value: keys[i],
            textSized: 20,
            buttonColor: utiles.botones[keys[i]]!.buttonColor,
          ),
      ],
    );
  }

  List<Widget> pintarHistorial() {
    List<Widget> historial = [];

    ResultsData().operations.forEach((item) {
      historial.add(itemHistorial(item.operation, item.result));
    });

    return historial;
  }

  Widget itemHistorial(String operacion, String resultado) {
    return Padding(
      padding: const EdgeInsets.only(left: 5 , right: 5, top: 5, bottom: 5),
      child: SizedBox(
        width: 150,
        child: SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                "$operacion ",
                style: GoogleFonts.rubik(
                  textStyle: TextStyle(
                    fontSize: 18, 
                    color: Colors.white,
                    height: 1.0),
                ),
              ),
              Text(
                "= $resultado",
                style: GoogleFonts.rubik(
                  textStyle: TextStyle(
                    fontSize: 15, 
                    color: Colors.white,),
                    height: 1.0,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
