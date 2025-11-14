/// Nombre de la clase            : listToString
/// Descripción de la clase       : Se encarga de checar que respuesta trae el servidor si un String o una lista de Strings y retorna un solo String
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

String listToString(dynamic data)
{
  String message = '';
  if (data is List<dynamic>) 
  {
    message = data.join(" ");
  }else if(data is String)
  {
    message = data;
  }
  return message;
}