/// Nombre de la clase            : Resource
/// Descripción de la clase       : Clase sellada (wrapper) para gestionar los estados de las peticiones de datos (Carga, Éxito, Error, No Autorizado). Facilita el manejo de respuestas en la UI.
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

abstract class Resource<T> 
{
  const Resource();
}

class Loading<T> extends Resource<T>
{
  const Loading();
}

class Success<T> extends Resource<T>
{
  final T data;
  const Success(this.data);
}

class Error<T> extends Resource<T>
{
  final String message;
  const Error(this.message);
}

class Unauthorized<T> extends Resource<T>
{
  final String message;
  const Unauthorized({this.message = 'Tu sesión ha expirado'});
}