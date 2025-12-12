/// Nombre de la clase            : FilterContentWidget
/// Descripción de la clase       : Widget de entrada de texto personalizado. Incluye lógica de validación manual y diseño estandarizado según manual.
/// Fecha de creación             : 17/11/2025
/// Elaboró                       : Eduardo de Rosas Carlos
/// Fecha de liberación           : 17/11/2025
/// Autorizó                      : Josué Sánchez Domínguez
/// Versión                       : 1.0
/// Fecha de mantenimiento        :
/// Folio de mantenimiento        :
/// Tipo de mantenimiento         :
/// Descripción del mantenimiento :
/// Responsable                   :
/// Revisor                       :

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:sbvc/core/core_exports.dart';
import 'package:sbvc/features/map/business/blocs/filter_bloc.dart';
import 'package:sbvc/features/map/business/events/filter_event.dart';
import 'package:sbvc/features/map/business/states/filter_state.dart';
import 'package:sbvc/features/map/business/blocs/payment_type_bloc.dart';
import 'package:sbvc/features/map/business/states/payment_type_state.dart';
import 'package:sbvc/features/map/data/models/payment_type_model.dart';

class FilterContentWidget extends StatefulWidget {
  final ScrollController scrollController;
  final FilterState state;

  const FilterContentWidget({
    super.key,
    required this.scrollController,
    required this.state,
  });

  @override
  State<FilterContentWidget> createState() => _FilterContentWidgetState();
}

class _FilterContentWidgetState extends State<FilterContentWidget> 
{
  double _grade = 0;
  String _typeOfBusiness = 'todos';
  bool _onlyOpen = false;
  bool _billing = false;
  String _paymentMetod = 'todos';

  final Map<String, String> _businessTypes = {
    'todos': 'Todos los tipos',
    'formal': 'Negocio Formal',
    'informal': 'Negocio Informal',
  };


  @override
  void initState() {
    super.initState();
    _grade = widget.state.grade ?? 0;
    _typeOfBusiness = widget.state.typeOfBusiness ?? 'todos';
    _onlyOpen = widget.state.onlyOpen ?? false;
    _billing = widget.state.billing ?? false;
    _paymentMetod = widget.state.paymentMetod ?? 'todos';
  }

  @override
  Widget build(BuildContext context) {
    return ListView(
      controller: widget.scrollController,
      padding: EdgeInsets.only(right: 10, bottom: 20),
      children: [
        _buildRatingFilter(context),
        SizedBox(height: 20),
        _buildBusinessTypeFilter(context),
        SizedBox(height: 20),
        _buildpaymentMetod(context),
        SizedBox(height: 20),
        _buildBilling(context),
        SizedBox(height: 20),
        _buildOpenNowFilter(context),
        SizedBox(height: 20),
        _buildActionButtons(),
      ],
    );
  }

  Widget _buildRatingFilter(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Calificación Mínima',
          style: TextStyle(
            fontWeight: FontWeight.bold,
            color: Color(0xFF272800),
          ),
        ),
        const SizedBox(height: 8),
        Row(
          children: [
            Icon(Icons.star, color: Colors.amber, size: 20),
            const SizedBox(width: 8),
            Text(
              '$_grade+ estrellas',
              style: const TextStyle(
                color: Colors.black,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
        const SizedBox(height: 8),
        Slider(
          value: _grade,
          min: 0,
          max: 5,
          divisions: 5,
          label: _grade == 0.0 ? 'Cualquier calificación' : '$_grade+',
          onChanged: (value) {
            setState(() {
              _grade = value;
            });
          },
          activeColor: const Color(0xFF3a3a3a),
          inactiveColor: const Color(0xFF3a3a3a).withAlpha(77),
        ),
      ],
    );
  }

  Widget _buildBusinessTypeFilter(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Tipo de Negocio',
          style: TextStyle(
            fontWeight: FontWeight.bold,
            color: Color(0xFF272800),
          ),
        ),
        const SizedBox(height: 8),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: _businessTypes.entries.map((entry) {
            final isSelected = _typeOfBusiness == entry.key;
            return FilterChip(
              label: Text(entry.value),
              selected: isSelected,
              onSelected: (selected) {
                setState(() {
                  _typeOfBusiness = selected ? entry.key : 'todos';
                });
              },
              selectedColor: const Color(0xFF3a3a3a),
              checkmarkColor: Colors.white,
              backgroundColor: Colors.grey[200],
              labelStyle: TextStyle(
                color: isSelected ? Colors.white : const Color(0xFF3a3a3a),
              ),
            );
          }).toList(),
        ),
      ],
    );
  }

  Widget _buildBilling(BuildContext context) {
    return Row(
      children: [
        Switch(
          value: _billing,
          onChanged: (value) {
            setState(() {
              _billing = value;
            });
          },
          thumbColor: WidgetStateProperty.resolveWith<Color?>((states) {
            if (states.contains(WidgetState.selected)) {
              return const Color(0xFF3a3a3a);
            }
            return null;
          }),
          trackColor: WidgetStateProperty.resolveWith<Color?>((states) {
            if (states.contains(WidgetState.selected)) {
              return const Color(0x443a3a3a);
            }
            return null;
          }),
        ),
        const SizedBox(width: 8),
        const Text(
          'Con facturacion',
          style: TextStyle(
            color: Color(0xFF272800),
            fontWeight: FontWeight.w500,
          ),
        ),
      ],
    );
  }

  Widget _buildpaymentMetod(BuildContext context) {
    return BlocBuilder<PaymentTypeBloc, PaymentTypeState>(
      builder: (context, state) {
        List<PaymentTypeModel> paymentTypes = [];
        final response = state.response;
        if(response is Success)
        {
          paymentTypes = state.paymentTypes!;
        }
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Métodos de pago',
              style: TextStyle(
                fontWeight: FontWeight.bold,
                color: Color(0xFF272800),
              ),
            ),
            const SizedBox(height: 8),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: paymentTypes.map((entry) {
                final isSelected = _paymentMetod == entry.type;
                return FilterChip(
                  label: Text(entry.type),
                  selected: isSelected,
                  onSelected: (selected) {
                    setState(() {
                      _paymentMetod = selected ? entry.type : 'todos';
                    });
                  },
                  selectedColor: const Color(0xFF3a3a3a),
                  checkmarkColor: Colors.white,
                  backgroundColor: Colors.grey[200],
                  labelStyle: TextStyle(
                    color: isSelected ? Colors.white : const Color(0xFF3a3a3a),
                  ),
                );
              }).toList(),
            ),
          ],
        );
      },
    );
  }

  Widget _buildOpenNowFilter(BuildContext context) {
    return Row(
      children: [
        Switch(
          value: _onlyOpen,
          onChanged: (value) {
            setState(() {
              _onlyOpen = value;
            });
          },
          thumbColor: WidgetStateProperty.resolveWith<Color?>((states) {
            if (states.contains(WidgetState.selected)) {
              return const Color(0xFF3a3a3a);
            }
            return null;
          }),
          trackColor: WidgetStateProperty.resolveWith<Color?>((states) {
            if (states.contains(WidgetState.selected)) {
              return const Color(0x443a3a3a);
            }
            return null;
          }),
        ),
        const SizedBox(width: 8),
        const Text(
          'Solo abiertos ahora',
          style: TextStyle(
            color: Color(0xFF272800),
            fontWeight: FontWeight.w500,
          ),
        ),
      ],
    );
  }

  Widget _buildActionButtons() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        OutlinedButton.icon(
          onPressed: () {
            context.read<FilterBloc>().add(FilterReset());
            _grade = 0;
            _typeOfBusiness = 'todos';
            _onlyOpen = false;
            _billing = false;
            _paymentMetod = 'todos';
          },
          style: OutlinedButton.styleFrom(
            foregroundColor: const Color(0xFF000000),
            side: const BorderSide(color: Color(0xFF9e9e9e)),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(8),
            ),
          ),
          icon: const Icon(Icons.cleaning_services_outlined),
          label: const Text('Limpiar Filtros'),
        ),
        SizedBox(height: 12),
        ElevatedButton.icon(
          
          onPressed: () {
            context.read<FilterBloc>().add(
              LoadData(
                grade: _grade,
                typeOfBusiness: _typeOfBusiness,
                onlyOpen: _onlyOpen,
                billing: _billing,
                paymentMetod: _paymentMetod,
              ),
            );
            context.read<FilterBloc>().add(SearchStores(false));
            Navigator.pop(context);
          },
          style: ElevatedButton.styleFrom(
            
            backgroundColor: const Color(0xff42a958),
            foregroundColor: Colors.white,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(8),
            ),
          ),
          label: const Text('Aplicar Filtros'),
          icon: const Icon(Icons.check_circle_outline),
        ),
      ],
    );
  }
}
