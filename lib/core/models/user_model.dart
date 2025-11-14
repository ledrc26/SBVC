/// Nombre de la clase            : UserModel
/// Descripción de la clase       : Modelo de datos que representa a un usuario en el sistema. Contiene métodos para serialización y deserialización (JSON).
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

class UserModel 
{ 
  final int? id;
  final String name;
  final String lastname;
  final String? email;
  final String? phone;
  final String? password;
  final String? type;
  final String? image;

  const UserModel({
    this.id,
    required this.name,
    required this.lastname,
    this.email,
    this.phone,
    this.password,
    this.type,
    this.image,
  });

  factory UserModel.fromJson(Map<String, dynamic> json) 
  {
    return UserModel(
      id: json["id"],
      name: json["name"],
      lastname: json["lastname"],
      email: json["email"],
      phone: json["phone"],
      type: json["type"],
      image: json["image"],
    );
  }

  Map<String, dynamic> toJson() 
  {
    return 
    {
      "id": id,
      "name": name,
      "lastname": lastname,
      "email": email,
      "phone": phone,
      "password": password,
      "type": type,
      "image": image,
    };
  }
}