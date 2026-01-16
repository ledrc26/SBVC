/// Nombre de la clase            : DefaultTextFieldWidget
/// Descripción de la clase       : Componente de entrada de texto personalizado. Incluye lógica de validación manual y diseño estandarizado según manual.
/// Fecha de creación             : 04/11/2025
/// Elaboró                       : Eduardo de Rosas Carlos
/// Fecha de liberación           : 04/11/2025
/// Autorizó                      : Josué Sánchez Domínguez
/// Versión                       : 1.0
/// Fecha de mantenimiento        :
/// Folio de mantenimiento        :
/// Tipo de mantenimiento         :
/// Descripción del mantenimiento :
/// Responsable                   :
/// Revisor                       :

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class DefaultTextFieldWidget extends StatefulWidget 
{

  final String text;
  final String value;
  final Function(String text) onChanged;
  final IconData icon;
  final EdgeInsetsGeometry margin;
  final String? validator;
  final bool isPassword;
  final TextInputType? keyboardType;
  final List<TextInputFormatter>? inputFormatters;

  const DefaultTextFieldWidget({super.key, required this.text, required this.value, required this.icon, required this.onChanged, this.margin = const EdgeInsets.only(top: 25, left: 20, right: 20), this.validator, this.isPassword = false, this.keyboardType = TextInputType.text, this.inputFormatters});

  @override
  State<DefaultTextFieldWidget> createState() => _DefaultTextFieldWidgetState();
}

class _DefaultTextFieldWidgetState extends State<DefaultTextFieldWidget> 
{
  bool existError = false;
  String menError = "";
  bool _isObscure = true;

  

  @override
  void dispose() {
    super.dispose();
  }

  @override
  Widget build(BuildContext context) 
  {
    return Container(
      margin: widget.margin,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            height: 55,
            decoration: BoxDecoration(
              color: Colors.white,
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withAlpha(51), 
                  spreadRadius: 3,
                  blurRadius: 5, 
                  offset: Offset(-5, 5), 
                ),
              ],
            ),
            child: TextFormField(
              keyboardType: widget.keyboardType,
              inputFormatters: widget.inputFormatters,
              obscureText: widget.isPassword? _isObscure: false,
              initialValue: widget.value,
              validator: (value) {
                setState(() 
                {
                  menError = widget.validator ?? "";
                  existError = widget.validator != null && widget.validator!.isNotEmpty;
                });
                return widget.validator;
              },
              onChanged: (value) 
              {
                widget.onChanged(value);
              },
              decoration: InputDecoration(
                errorStyle: TextStyle(height: -1, fontSize: 0),
                focusedBorder: OutlineInputBorder(
                  borderSide: BorderSide(
                    color: Color(0xff494949),
                    width: 1,
                  ),
                ),
                focusedErrorBorder: OutlineInputBorder(
                  borderSide: BorderSide(
                    color: Colors.red,
                    width: 1,
                  ),
                ),
                errorBorder: OutlineInputBorder(
                  borderSide: BorderSide(
                    color: Colors.red,
                    width: 1,
                  ),
                ),
                enabledBorder: OutlineInputBorder(
                  borderSide: BorderSide(
                    color: Colors.black,
                    width: 1,
                  ),
                ),
                labelText: widget.text,
                labelStyle: TextStyle(
                  color: Colors.grey,
                ), 
                floatingLabelStyle: TextStyle(
                  color: Color(0xff494949),
                ),
                prefixIcon: Container(
                  margin: EdgeInsets.only(top: 10),
                  child: Wrap(
                    alignment: WrapAlignment.spaceEvenly,
                    children: [
                      Icon(widget.icon),
                      Container(
                        height: 30, 
                        width: 1, 
                        color: Colors.grey,
                      ),
                    ],
                  ),
                ),
                suffixIcon: widget.isPassword? IconButton(
                  icon: Icon(_isObscure? Icons.visibility: Icons.visibility_off),
                  onPressed: ()
                  {
                    setState(() 
                    {
                      _isObscure = !_isObscure;
                    });
                  }
                )
                : null,
              ),
            ),
          ),
          Padding(
            padding: EdgeInsets.only(
              top: 1, 
              left: 8,
            ),
            child: Text(
              menError,
              style: TextStyle(
                color: Colors.red,
                fontSize: 12,
                fontWeight: FontWeight.w500
              ),
            ),
          ),
        ],
      ),
    );
  }
}
