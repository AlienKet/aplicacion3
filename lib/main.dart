import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
     
        colorScheme:ColorScheme.fromSeed(seedColor: const Color.fromARGB(255, 2, 234, 255)),
      ),
      home: const MyHomePage(title: 'Aplicacion 3'),
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.title});

  final String title;

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();//llave para el formulario
 
 

  @override
  Widget build(BuildContext context) {
   //1. Scaffold: Estructura de la aplicacion
    return Scaffold(
      
      appBar: AppBar(
       
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
      
        title: Text(widget.title),
      ),
      //////////////////
       //2. Texto
        body: SingleChildScrollView(//para que se pueda hacer scroll
          child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: <Widget>[//Widget es para crear elementos en la pantalla
                const Text(
                  'HOLA MUNDO',
                  style: TextStyle(
                    fontSize: 30,
                    color: Color.fromARGB(255, 7, 247, 15),
                     fontWeight: FontWeight.bold,
                  ),
                ),
                 const SizedBox(height: 20),//espacio

                 const Image(
                  image: NetworkImage('https://flutter.github.io/assets-for-api-docs/assets/widgets/owl.jpg'),
                  height: 150,                
                ),
              const SizedBox(height: 20),
                //4 Icono
                 const Icon(
      Icons.android,
      color: Color.fromARGB(255, 62, 3, 241),
      size: 30.0,
    ),
          const SizedBox(height: 20),//espacio
    //5 Formulario

     TextFormField(
            decoration: const InputDecoration(hintText: 'Escribe tu nombre'),
            validator: (String? value) {
              if (value == null || value.isEmpty) {
                return 'Por favor ingresa tu nombre';
              }
              return null;
            },
          ),
  
  Padding(
            padding: const .symmetric(vertical: 16.0),
            child: ElevatedButton(
              onPressed: () {
               
                if (_formKey.currentState!.validate()) {
                  //validacion
                }
              },
              child: const Text('Enviar'),
            ),//boton
          ),

const SizedBox(height: 20),//espacio


//6) Lista

ListView(
  shrinkWrap: true, // Permite que el ListView tome solo el espacio necesario
  physics: const NeverScrollableScrollPhysics(), // Evita conflicto de scroll
  children: <Widget>[
    Container(
      height: 50,
      color: Colors.amber[600],
      child: const Center(child: Text('Entry A')),
    ),
    Container(
      height: 50,
      color: Colors.amber[500],
      child: const Center(child: Text('Entry B')),
    ),
    Container(
      height: 50,
      color: Colors.amber[100],
      child: const Center(child: Text('Entry C')),
    ),
  ],
)//fin de la lista


              ],
        ),

        ),
       
    );
    
  }
}
