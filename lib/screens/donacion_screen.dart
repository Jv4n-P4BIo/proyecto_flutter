
import 'package:flutter/material.dart';

class DonacionScreen extends StatefulWidget {
  final String nombreCampana;

  const DonacionScreen({
    super.key,
    required this.nombreCampana,
  });

  @override
  State<DonacionScreen> createState() => _DonacionScreenState();
}

class _DonacionScreenState extends State<DonacionScreen> {

  final _formKey = GlobalKey<FormState>();

  final nombreController = TextEditingController();
  final celularController = TextEditingController();
  final cantidadController = TextEditingController();
  final descripcionController = TextEditingController();

  String? tipoDonacion;

  @override
  void dispose() {
    nombreController.dispose();
    celularController.dispose();
    cantidadController.dispose();
    descripcionController.dispose();
    super.dispose();
  }

  void registrarDonacion() {
    if (_formKey.currentState!.validate()) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('¡Donación registrada correctamente!'),
          backgroundColor: Colors.green,
        ),
      );

      _formKey.currentState!.reset();

      nombreController.clear();
      celularController.clear();
      cantidadController.clear();
      descripcionController.clear();

      setState(() {
        tipoDonacion = null;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF1F5F9),

      appBar: AppBar(
        backgroundColor: const Color(0xFF102A43),
        foregroundColor: Colors.white,
        title: const Text('Realizar donación'),
        centerTitle: true,
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),

        child: Form(
          key: _formKey,

          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [

              const Text(
                '¡Tu aporte hace la diferencia!',
                style: TextStyle(
                  fontSize: 23,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF102A43),
                ),
              ),

              const SizedBox(height: 15),

              Text(
                'Campaña seleccionada: ${widget.nombreCampana}',
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF1C4261),
                ),
              ),

              const SizedBox(height: 8),

              const Text(
                'Completa el siguiente formulario para registrar tu donación.',
              ),

              const SizedBox(height: 25),

              const Text(
                'Datos del donante',
                style: TextStyle(
                  fontSize: 19,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF102A43),
                ),
              ),

              const SizedBox(height: 15),

              TextFormField(
                controller: nombreController,
                decoration: InputDecoration(
                  labelText: 'Nombre completo',
                  prefixIcon: const Icon(Icons.person),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(15),
                  ),
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(15),
                    borderSide: const BorderSide(
                      color: Colors.grey,
                    ),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(15),
                    borderSide: const BorderSide(
                      color: Color(0xFF102A43),
                      width: 2,
                    ),
                  ),
                  filled: true,
                  fillColor: Colors.white,
                ),
                validator: (valor) {
                  if (valor == null || valor.trim().isEmpty) {
                    return 'Ingrese su nombre completo';
                  }

                  if (valor.trim().length < 3) {
                    return 'El nombre debe tener al menos 3 caracteres';
                  }

                  return null;
                },
              ),

              const SizedBox(height: 15),

              TextFormField(
                controller: celularController,
                keyboardType: TextInputType.phone,
                decoration: InputDecoration(
                  labelText: 'Número de celular',
                  prefixIcon: const Icon(Icons.phone),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(15),
                  ),
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(15),
                    borderSide: const BorderSide(
                      color: Colors.grey,
                    ),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(15),
                    borderSide: const BorderSide(
                      color: Color(0xFF102A43),
                      width: 2,
                    ),
                  ),
                  filled: true,
                  fillColor: Colors.white,
                ),
                validator: (valor) {
                  if (valor == null || valor.trim().isEmpty) {
                    return 'Ingrese su número de celular';
                  }

                  if (!RegExp(r'^[0-9]{8}$').hasMatch(valor.trim())) {
                    return 'Ingrese un celular de 8 dígitos';
                  }

                  return null;
                },
              ),

              const SizedBox(height: 25),

              const Text(
                'Información de la donación',
                style: TextStyle(
                  fontSize: 19,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF102A43),
                ),
              ),

              const SizedBox(height: 15),

              TextFormField(
                controller: cantidadController,
                keyboardType: const TextInputType.numberWithOptions(
                  decimal: true,
                ),
                decoration: InputDecoration(
                  labelText: 'Monto o cantidad donada',
                  prefixIcon: const Icon(Icons.volunteer_activism),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(15),
                  ),
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(15),
                    borderSide: const BorderSide(
                      color: Colors.grey,
                    ),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(15),
                    borderSide: const BorderSide(
                      color: Color(0xFF102A43),
                      width: 2,
                    ),
                  ),
                  filled: true,
                  fillColor: Colors.white,
                ),
                validator: (valor) {
                  if (valor == null || valor.trim().isEmpty) {
                    return 'Ingrese una cantidad';
                  }

                  final cantidad = double.tryParse(valor.trim());

                  if (cantidad == null || cantidad <= 0) {
                    return 'Ingrese una cantidad válida mayor a cero';
                  }

                  return null;
                },
              ),

              const SizedBox(height: 15),

              DropdownButtonFormField<String>(
                value: tipoDonacion,
                decoration: InputDecoration(
                  labelText: 'Tipo de donación',
                  prefixIcon: const Icon(Icons.category),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(15),
                  ),
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(15),
                    borderSide: const BorderSide(
                      color: Colors.grey,
                    ),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(15),
                    borderSide: const BorderSide(
                      color: Color(0xFF102A43),
                      width: 2,
                    ),
                  ),
                  filled: true,
                  fillColor: Colors.white,
                ),
                items: const [
                  DropdownMenuItem(
                    value: 'Dinero',
                    child: Text('Dinero'),
                  ),
                  DropdownMenuItem(
                    value: 'Alimentos',
                    child: Text('Alimentos'),
                  ),
                  DropdownMenuItem(
                    value: 'Ropa',
                    child: Text('Ropa'),
                  ),
                  DropdownMenuItem(
                    value: 'Otros',
                    child: Text('Otros'),
                  ),
                ],
                onChanged: (valor) {
                  setState(() {
                    tipoDonacion = valor;
                  });
                },
                validator: (valor) {
                  if (valor == null) {
                    return 'Seleccione un tipo de donación';
                  }

                  return null;
                },
              ),

              const SizedBox(height: 15),

              const Text(
                'Realizar pago mediante QR',
                style: TextStyle(
                  fontSize: 19,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF102A43),
                ),
              ),

              const SizedBox(height: 10),

              const Text(
                'Escanea el siguiente código QR para realizar tu aporte.',
              ),

              const SizedBox(height: 15),

              Center(
                child: Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(15),
                  ),
                  child: Image.asset(
                    'assets/images/qr.png',
                    height: 220,
                    width: 220,
                    fit: BoxFit.contain,
                  ),
                ),
              ),

              TextFormField(
                controller: descripcionController,
                maxLines: 3,
                decoration: InputDecoration(
                  labelText: 'Descripción de la donación',
                  alignLabelWithHint: true,
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(15),
                  ),
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(15),
                    borderSide: const BorderSide(
                      color: Colors.grey,
                    ),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(15),
                    borderSide: const BorderSide(
                      color: Color(0xFF102A43),
                      width: 2,
                    ),
                  ),
                  filled: true,
                  fillColor: Colors.white,
                ),
                validator: (valor) {
                  if (valor == null || valor.trim().isEmpty) {
                    return 'Ingrese una descripción';
                  }

                  if (valor.trim().length < 5) {
                    return 'La descripción es demasiado corta';
                  }

                  return null;
                },
              ),

              const SizedBox(height: 25),

              SizedBox(
                width: double.infinity,
                height: 50,
                child: ElevatedButton.icon(
                  onPressed: registrarDonacion,
                  icon: const Icon(Icons.favorite),
                  label: const Text('Registrar donación'),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF102A43),
                    foregroundColor: Colors.white,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
