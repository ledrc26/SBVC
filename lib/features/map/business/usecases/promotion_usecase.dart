/// Nombre de la clase            : PromotionUsecase
/// Descripción de la clase       : Usecase para obtener las promociones.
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

import 'package:sbvc/features/map/data/repositories/map_repository.dart';

class PromotionUsecase 
{
  MapRepository mapRepository;
  PromotionUsecase(this.mapRepository);
  read(String nameUser) => mapRepository.readPromotions(nameUser);
  save(int idPromotion, String nameUser) => mapRepository.savePromotions(idPromotion, nameUser);
}