import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class ConverterTemperatura  extends StatefulWidget {
  const ConverterTemperatura({super.key});
  @override
  _ConverterTemperaturaState createState() => _ConverterTemperaturaState();
}

class _ConverterTemperaturaState extends State<ConverterTemperatura>{
  final celsius = TextEditingController();
  String fahrenheit = '';

 void converterTemperarura() {
  var valor = double.parse(celsius.text);
  var calculo = (valor * 9) / 5 + 32;

  setState(() {
  fahrenheit = calculo.toString();
});
}



  
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Center( child: Text('Conversor de Temperatura', style: TextStyle(color: Colors.white, fontSize: 25) ),
        ),
        backgroundColor: Colors.lightBlue,
      ),
      body: Center(
        child: Padding(
          padding: EdgeInsets.all(30.0),
          child: Column(
            children: [
              Text('Converter Celsius para Fahrenheit', style: TextStyle(fontSize: 18),),
              SizedBox(height: 25),
              TextField(
                controller: celsius,
                keyboardType: TextInputType.number,
                decoration: InputDecoration(
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(5),
                    
                  ),
                ),
              ),
              SizedBox(height: 20),
              ElevatedButton(
                
                onPressed: () => converterTemperarura(),
                child: Text('Converter'),
              ),
              SizedBox(height: 10),
              Text('Resultado: '),
              SizedBox(height: 5),
              
              Text(fahrenheit),
            ],
          ),
        ),
      ),
    );
  }
}

