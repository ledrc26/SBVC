/// Nombre de la clase            : BlocFormItem
/// Descripción de la clase       : Objeto genérico para manejar el estado de un campo de formulario. Contiene el valor actual y el mensaje de error (si existe).
/// Fecha de creación             : 06/11/2025
/// Elaboró                       : Eduardo de Rosas Carlos
/// Fecha de liberación           : 06/11/2025
/// Autorizó                      : Josué Sánchez Domínguez
/// Versión                       : 1.0
/// Fecha de mantenimiento        :
/// Folio de mantenimiento        :
/// Tipo de mantenimiento         :
/// Descripción del mantenimiento :
/// Responsable                   :
/// Revisor                       :

class BlocFormItem 
{
  final dynamic value;
  final String? error;

  const BlocFormItem({
    this.value = '', 
    this.error
  });

  BlocFormItem copyWith({
    dynamic value, 
    String? error
  })
  {
    return BlocFormItem(
      value: value ?? this.value,
      error: error ?? this.error,
    );
  }
}