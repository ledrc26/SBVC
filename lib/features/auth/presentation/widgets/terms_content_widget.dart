/// Nombre de la clase            : TermsContentWidget
/// Descripción de la clase       : Visualización del documento de Términos y Condiciones. Estructurado en secciones con diseño de tarjeta y texto justificado.
/// Fecha de creación             : 05/11/2025
/// Elaboró                       : Eduardo de Rosas Carlos
/// Fecha de liberación           : 05/11/2025
/// Autorizó                      : Josué Sánchez Domínguez
/// Versión                       : 1.0
/// Fecha de mantenimiento        :
/// Folio de mantenimiento        :
/// Tipo de mantenimiento         :
/// Descripción del mantenimiento :
/// Responsable                   :
/// Revisor                       :
import 'package:flutter/material.dart';

class TermsContentWidget extends StatelessWidget 
{
  const TermsContentWidget({super.key});

  static const Color primaryTextColor = Color(0xDD000000);
  static const Color secondaryTextColor = Color(0x99000000); 
  static const Color borderColor = Colors.black12;

  @override
  Widget build(BuildContext context) 
  {
    final width = MediaQuery.of(context).size.width;

    return SafeArea(
      child: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(
              child: Column(
                children: [
                  Image.asset(
                    'assets/logo_comidas_png_2.png',
                    width: width * 0.25,
                    fit: BoxFit.contain,
                  ),
                  const SizedBox(height: 10),
                  const Text(
                    "Términos y Condiciones",
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 28,
                      color: Colors.black,
                    ),
                  ),
                  const SizedBox(height: 6),
                  const Text("Última actualización: 09/01/2026", style: TextStyle(fontSize: 12, color: secondaryTextColor)),
                  const SizedBox(height: 20),
                ],
              ),
            ),
            
            _section(
              title: "1. ACEPTACIÓN DE LOS TÉRMINOS",
              content: "Al descargar, instalar, registrarse o utilizar la aplicación móvil SBVC, usted como usuario acepta estar legalmente vinculado por estos Términos y Condiciones. Si no está de acuerdo con alguno de estos términos, le solicitamos que no utilice la Aplicación.",
            ),
            
            _section(
              title: "2. DESCRIPCIÓN DEL SERVICIO",
              content: "La Aplicación funciona como un intermediario digital que permite a los Usuarios descubrir establecimientos de comida (\"Restaurantes\" o \"Establecimientos\") cercanos a su ubicación, consultar sus menús, horarios y promociones.",
              listItems:[
                "Rol de la App: La Aplicación no prepara, vende ni entrega alimentos. La información mostrada (menú, precios, si es formal/informal, métodos de pago) es proporcionada directamente por los Establecimientos a través de nuestra plataforma web.",
                "Exactitud de la Información: No garantizamos la exactitud total de los horarios o disponibilidad de platillos, ya que estos dependen de la actualización por parte del Establecimiento.",
              ],
            ),
            
            _section(
              title: "3. CUENTAS Y SEGURIDAD",
              content: "Para acceder a las funciones de la Aplicación, el Usuario debe crear una cuenta proporcionando información verídica.",
              extra: "Credenciales: El Usuario es responsable de mantener la confidencialidad de su contraseña. La Aplicación cuenta con una función de \"Recuperar Contraseña\" en caso de olvido.",
            ),
            
            _section(
              title: "4. GEOLOCALIZACIÓN Y PERMISOS",
              content: "Para el funcionamiento principal de la Aplicación (mostrar lugares cercanos y promociones activas), se solicitará permiso para acceder a su ubicación en tiempo real.",
              listItems: [
                "Al otorgar este permiso, usted acepta que utilicemos sus datos de ubicación para filtrar resultados y mostrarle la distancia hacia los establecimientos.",
                "El Usuario puede buscar ubicaciones distintas a la actual manualmente a través de la interfaz de mapa.",
              ],
            ),
            
            _section(
              title: "5. USO DE LA APLICACIÓN Y BÚSQUEDA",
              content: "La Aplicación permite buscar Establecimientos por Nombre del lugar, ",
              listItems: [
                "Nombre del lugar.",
                "Platillos específicos: Al buscar por platillo, se mostrará una barra inferior con las coincidencias encontradas en los menús de los restaurantes cercanos y al seleccionar un lugar, el Usuario podrá visualizar en un panel deslizable Información general (horarios, ubicación, menu de alimentos, promociones y comentarios de otras personas al lugar).",
              ],
            ),

            _section(
              title: "6. PLAN PREMIUM Y PAGOS",
              content: "La Aplicación ofrece una modalidad de suscripción denominada \"Plan Premium\", la cual otorga acceso a Filtros Avanzados de búsqueda. ",
              listItems: [
                "Pago: El procesamiento del pago se realiza exclusivamente a través de PayPal. La Aplicación no almacena datos bancarios completos, estos son gestionados por la pasarela de pago.",
                "Vigencia: El Usuario puede consultar la vigencia de su plan, días restantes y beneficios en la sección \"Suscripción\" dentro del menú.", // Corregido: Subcripcion -> Suscripción
              ],
            ),
            
            _section(
              title: "7. CONTENIDO GENERADO POR EL USUARIO (RESEÑAS)",
              content: "Los Usuarios pueden calificar a los Establecimientos mediante un sistema de estrellas y dejar comentarios escritos.",
              listItems: [
                "Normas de Conducta: Queda prohibido publicar comentarios ofensivos, difamatorios, falsos, de odio o spam.",
                "Licencia: Al publicar un comentario, el Usuario otorga a la Aplicación el derecho no exclusivo de mostrar dicho contenido en la plataforma.",
                "Responsabilidad: La Aplicación no se hace responsable de las opiniones vertidas por los Usuarios, pero se reserva el derecho de eliminar aquellas que violen nuestras normas.",
              ],
            ),
            
            _section(
              title: "8. RESTRICCIONES Y BLOQUEO DE CUENTA",
              content: "La administración del sistema se reserva el derecho de bloquear o suspender temporal o definitivamente la cuenta de cualquier Usuario que haga un uso indebido del servicio (ej. fraude, lenguaje ofensivo, spam).",
              extra: "Efecto del bloqueo",
              listItems: [
                "Si el Usuario tiene la sesión iniciada, el sistema cerrará la sesión automáticamente.",
                "Si intenta ingresar nuevamente, la Aplicación mostrará una alerta indicando que la cuenta ha sido bloqueada.",
                "No habrá reembolso de la suscripción Premium si la cuenta es bloqueada por violación de estos términos.",
              ],
            ),
            
            _section(
              title: "9. LIMITACIÓN DE RESPONSABILIDAD",
              content: "La Aplicación NO se hace responsable por:",
              listItems: [
                "La calidad, estado o seguridad de los alimentos consumidos en los Establecimientos.",
                "Discrepancias entre el menú digital y el real (precios o disponibilidad).",
                "Servicios de entrega a domicilio (estos son gestionados por plataformas externas o el propio restaurante).",
                "El estatus legal (formal o informal) del Establecimiento, más allá de la verificación básica realizada por el sistema.",
              ],
            ),
            
            _section(
              title: "10. PROPIEDAD INTELECTUAL",
              content: "El diseño, código fuente, logotipos y funcionalidades de la Aplicación son propiedad exclusiva de SBVC y están protegidos por las leyes de propiedad intelectual.",
            ),
            
            _section(
              title: "11. CONTACTO",
              content: "Para soporte técnico, aclaraciones sobre su cuenta o reportes, puede contactarnos en: ederc2623@gmail.com",
            ),

            const SizedBox(height: 25),
            Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Divider(color: Colors.grey.shade300),
                const SizedBox(height: 10),
                Text(
                  "© ${DateTime.now().year} - SBVC",
                  style: const TextStyle(
                    fontSize: 12,
                    color: secondaryTextColor,
                  ),
                ),
                const SizedBox(height: 4),
                const Text(
                  "El logotipo y nombre \"SAT\" pertenecen a la SHCP; se incluyen con fines ilustrativos.",
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 11,
                    color: secondaryTextColor,
                  ),
                ),
              ],
            ),

            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }

  Widget _section({
    required String title,
    required String content,
    String? extra,
    List<String>? listItems,
  }) 
  {
    return Container(
      margin: const EdgeInsets.only(bottom: 18),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border.all(color: borderColor),
        borderRadius: BorderRadius.circular(12), 
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: const TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.w700,
              color: Colors.black, 
            ),
          ),
          const SizedBox(height: 8),
          Text(
            content,
            textAlign: TextAlign.justify,
            style: const TextStyle(
              fontSize: 14,
              color: primaryTextColor,
              height: 1.4,
            ),
          ),

          if (extra != null) ...[
            const SizedBox(height: 8),
            Text(
              extra,
              style: const TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w600, 
                color: primaryTextColor,
                height: 1.4,
              ),
            ),
          ],

          if (listItems != null) ...[
            const SizedBox(height: 10),
            Column(
              children: listItems.map((e){
                return Padding( 
                  padding: const EdgeInsets.only(bottom: 4),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text("• ", style: TextStyle(fontWeight: FontWeight.bold)),
                      Expanded(
                        child: Text(
                          e,
                          style: const TextStyle(
                            fontSize: 14,
                            color: primaryTextColor,
                            height: 1.4,
                          ),
                        ),
                      )
                    ],
                  ),
                );
              }).toList(),
            ),
          ],
        ],
      ),
    );
  }
}