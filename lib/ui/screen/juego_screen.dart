import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:juego_parejas/models/carta_model.dart';
import 'package:juego_parejas/models/partida_model.dart';
import 'package:juego_parejas/ui/widgets/custom_text_form_field.dart';

class JuegoScreen extends StatelessWidget {
  


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _JuegoView(),
    );
  }
}

class _JuegoView extends StatefulWidget {
  @override
  State<_JuegoView> createState() => _JuegoViewState();
}

class _JuegoViewState extends State<_JuegoView> {
  List<Carta> cartas = [];
  String jugador = 'Sin nombre';
  bool bloqueado = false;  
  // mientras se ven dos cartas que no son pareja
  int intentos = 0;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.only(left: 10.0,top: 50,right: 10.0),
          child: Row(children: [
            Text('Intentos: ${intentos}'),
            Spacer(),
            Text(jugador)
          ],),
        ),
        Expanded(
          child: GridView.builder(
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 4,
              crossAxisSpacing: 8,
              mainAxisSpacing: 8,
              childAspectRatio: 0.75,   // más alta que ancha
            ),
            itemCount: cartas.length,
            itemBuilder: (context, i) => CartaWidget(
              carta: cartas[i],
              onTap: () => _pulsar(i),
            ),
          ),
        )
      ],
    );
  }

  Future<void> pideNombre(context) async{
    final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
    String nombrePuesto = '';
    await showDialog(
      barrierDismissible: false,
      context: context, builder: (context) => AlertDialog(
    title: Text('Datos del jugador'),
    content: Form(
      key: _formKey,
      child: Column(
        mainAxisSize: MainAxisSize.min,
      children: [
        SizedBox(height: 20,),
        CustomTextFormField(
          label: 'Nombre',
          onChange: (value) => nombrePuesto = value,
          hint: 'Ej: Mario',
          validator: (value) {
            if (value == null || value.trim().isEmpty ) return 'El nombre es obligatorio';
            return null;
          },
        )
      ],
    )),
    actions: [
      TextButton(onPressed: () => context.pop(), child: const Text('Jugar sin nombre')),
      TextButton(onPressed: () {
        bool isValid = _formKey.currentState!.validate();
        if (!isValid) return;
        jugador = nombrePuesto;
        setState(() {
          
        });
        context.pop();
      }, child: const Text('Aceptar')),
    ],
  ),);
  }

  @override
  void initState() {
    super.initState();
    cartas = [
    ...Carta.cartas.map((c) => Carta(c.imagen)),
    ...Carta.cartas.map((c) => Carta(c.imagen)),];
    cartas.shuffle();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      pideNombre(context);
    });
  }

  void _pulsar(int i) {
    ejecutaCambiosCartas(i);
  }

  Future<void> ejecutaCambiosCartas(int i) async{
    print('Entra en pulsar');
    if (bloqueado) return;
    bloqueado = true;
    if (cartas[i].bocaArriba){
      bloqueado = false;
       return;
    }
    if (cartasBocaArriba() == 0){
      print('misma carta boca arriba');
      cartas[i].bocaArriba = true;
      bloqueado = false;
      setState(() {
        
      });
      return;
    } else {
      if (cartas[i].imagen == cartaBocaArriba()!.imagen){
        cartas[i].bocaArriba = true;
        emparejarCartas();
        if (juegoAcabado()){
          finJuego();
        }
        bloqueado = false;
        setState(() {
          
        });
        return;
      } else {
        cartas[i].bocaArriba = true;
        intentos++;
        setState(() {
          
        });
        await Future.delayed(const Duration(milliseconds: 800));
        if (!mounted) return;   
        setState(() {
          cartasBocaAbajo();
          bloqueado = false;
        });
      }
    }
  }


  int cartasBocaArriba(){
    int bocaArriba = 0;
    int emparejadas = 0;
    cartas.forEach((carta){
      if (carta.bocaArriba) bocaArriba++;
      if (carta.emparejada) emparejadas++;
    });
    return bocaArriba - emparejadas;
  }

  Carta? cartaBocaArriba(){
    for (var carta in cartas) {
      if (carta.bocaArriba && carta.emparejada == false) return carta;
    }
    return null;
  }

  void emparejarCartas() => cartas.forEach((carta) => carta.bocaArriba ? carta.emparejada = true : '');
  void cartasBocaAbajo() => cartas.forEach((carta) => carta.bocaArriba && !carta.emparejada ? carta.bocaArriba = false : '');
  bool juegoAcabado(){
    for (var carta in cartas) {
      if (!carta.emparejada) return false;
    }
    return true;
  }
   void finJuego(){
    Partida.ranking.add(Partida(jugador, intentos));
    showDialog(context: context, builder: (context) => AlertDialog(
    title: Text('Felicidades completaste el juego'),
    content: (Text('Completaste el juego en ${intentos <= 5 ? 'tan solo ${intentos} que dominio' : intentos <= 10 ? 'solo ${intentos} bastante bien' : intentos <= 17 ? '$intentos no esta mal del todo' : '$intentos necesitas mejorar la memoria'}')),
    actions: [
      TextButton(onPressed: (){
        context.pop();
        context.pop();
      }, child: const Text('Salir'))
    ],
  ),);
  }
}
  

class CartaWidget extends StatelessWidget {
  final Carta carta;
  final GestureTapCallback onTap;
  CartaWidget({required this.carta, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return Card(
      color: Theme.of(context).colorScheme.secondary,
      clipBehavior: Clip.antiAlias,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      child: InkWell(
        onTap: onTap,
        child: Stack(
          children: [
            Positioned(child: Container(
              height: 200,
              width: 100,
            )),
            Positioned.fill(child: Center(
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  carta.bocaArriba ? Container(
                    width: 80,
                    child: Image.asset(carta.imagen, width: 80, fit: BoxFit.cover,),
                  ) : Text('?', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 20 ),),
                ],
              ),
            ) 
            ),
          ],
        ),
      ),
    );
  }
  
}