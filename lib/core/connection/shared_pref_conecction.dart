/// Nombre de la clase            : SharedPrefConecction
/// Descripción de la clase       : Wrapper (envoltorio) para gestionar el almacenamiento local con SharedPreferences. Permite guardar y leer objetos JSON, así como gestionar listas de IDs.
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

import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';

class SharedPrefConecction
{
  Future<void> save(String key, dynamic value) async 
  {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    await prefs.setString(key, json.encode(value));
  }

  Future<dynamic> read(String key) async 
  {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    
    if (prefs.getString(key) != null)
    {
      return json.decode(prefs.getString(key)!);
    }
    return null;
  }

  Future<bool> remove(String key) async 
  {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    return prefs.remove(key);
  }

  Future<bool> contains(String key) async 
  {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    return prefs.containsKey(key);
  }

  Future<void> saveIdToList(String key, String newId) async 
  {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    final List<String> currentList = prefs.getStringList(key) ?? [];
    
    if (!currentList.contains(newId)) 
    {
      currentList.add(newId);
      await prefs.setStringList(key, currentList);
    }
  }

  Future<List<String>> readAllIds(String key) async 
  {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    return prefs.getStringList(key) ?? [];
  }
}