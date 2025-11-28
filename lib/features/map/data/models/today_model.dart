/// Nombre de la clase            : TodayModel
/// Descripción de la clase       : Modelo de datos para representar el horario de una store.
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

class TodayModel 
{
  String? day;
  String? openingTime;
  String? closingTime;

  TodayModel({
      this.day,
      this.openingTime,
      this.closingTime,
  });

  factory TodayModel.fromJson(Map<String, dynamic> json) => TodayModel(
      day: json["day"],
      openingTime: json["opening_time"],
      closingTime: json["closing_time"],
  );

  Map<String, dynamic> toJson() => {
      "day": day,
      "opening_time": openingTime,
      "closing_time": closingTime,
  };
}