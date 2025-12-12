/// Nombre de la clase            : SearchBarWidget
/// Descripción de la clase       : Componente de barra de búsqueda personalizada. Permite la entrada de texto con un ícono y funcionalidad para limpiar el campo.
/// Fecha de creación             : 01/12/2025
/// Elaboró                       : Eduardo de Rosas Carlos
/// Fecha de liberación           : 01/12/2025
/// Autorizó                      : Josué Sánchez Domínguez
/// Versión                       : 1.0
/// Fecha de mantenimiento        :
/// Folio de mantenimiento        :
/// Tipo de mantenimiento         :
/// Descripción del mantenimiento :
/// Responsable                   :
/// Revisor                       :

import 'package:flutter/material.dart';

class SearchBarWidget extends StatefulWidget 
{
  final String text;
  final Function(String text) onChanged;
  final Function()? onTap;
  final IconData icon;
  final EdgeInsetsGeometry? margin;
  final String? initValue;
  const SearchBarWidget({
    super.key, 
    required this.text, 
    required this.icon, 
    required this.onChanged, 
    this.margin, 
    this.initValue = '', 
    this.onTap
  });

  @override
  State<SearchBarWidget> createState() => _SearchBarWidgetState();
}

class _SearchBarWidgetState extends State<SearchBarWidget> 
{
  late final TextEditingController _controller = TextEditingController(text: widget.initValue);
  bool _showSuffix = false;

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }  

  @override
  Widget build(BuildContext context) 
  {
    return Container(
      margin: widget.margin,
      height: 50,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(30),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withAlpha(51),
            spreadRadius: 1,
            blurRadius: 5,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: TextFormField(
        onTap: (){
          widget.onTap?.call();
        },
        controller: _controller,
        onChanged: (value) 
        {
          setState(() 
          {
            _showSuffix = value.isNotEmpty;
          });
          widget.onChanged(value);
        },
        textAlignVertical: TextAlignVertical.center,
        decoration: InputDecoration(
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(30),
            borderSide: BorderSide(
              color: Colors.grey.shade400,
              width: 1.5
            ),
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(30),
            borderSide: BorderSide(
              color: Colors.grey.shade300,
              width: 1.5
            ),
          ),
          hintText: widget.text, 
          hintStyle: TextStyle(
            color: Colors.grey.shade500,
            fontSize: 16,
          ),
          prefixIcon: Icon(
            widget.icon,
            color: Colors.grey.shade500,
            size: 24,
          ),
          suffixIcon: _showSuffix? 
          IconButton(
            icon: const Icon(
              Icons.close, 
              color: Colors.grey
            ),
            onPressed: () 
            {
              _controller.clear();
              setState(() 
              {
                _showSuffix = false;
              });
              widget.onChanged(''); 
            },
          )
          : null,
        ),
      ),
    );
  }
}