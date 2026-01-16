import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:sbvc/core/bloc/user_bloc.dart';
import 'package:sbvc/core/core_exports.dart';
import 'package:sbvc/core/events/user_event.dart';
import 'package:sbvc/core/states/user_state.dart';
import 'package:sbvc/core/widgets/show_confirm_alert_widget.dart';
import 'package:sbvc/features/profile/business/bloc/profile_update_bloc.dart';
import 'package:sbvc/features/profile/business/bloc/profile_update_event.dart';
import 'package:sbvc/features/profile/business/bloc/profile_update_state.dart';
import 'package:sbvc/features/profile/presentation/widgets/gallery_or_photo_dialog_widget.dart';
import 'package:sbvc/main.dart';

class ProfileInfoContentWidget extends StatelessWidget {
  const ProfileInfoContentWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocListener<ProfileUpdateBloc, ProfileUpdateState>(
      listener: (context, state) 
      {
        if (state.image != null) 
        {
          mostrarDialogoConImagen(context, state.image!);  
        }

        if(state.response is Success)
        {
          context.read<UserBloc>().add(UserInitEvent());
          context.read<ProfileUpdateBloc>().add(ResetImage());
        }
      },
      child: BlocBuilder<UserBloc, UserState>(
        builder: (context, state) {
          return SafeArea(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(height: 30),
                Row(
                  children: [
                    SizedBox(width: 16),
                    GestureDetector(
                      onTap: () {
                        galleryOrPhotoDialogWidget(
                          context,
                          () {
                            context.read<ProfileUpdateBloc>().add(PickImage());
                          },
                          () {
                            context.read<ProfileUpdateBloc>().add(TakePhoto());
                          },
                        );
                      },
                      child: SizedBox(
                        width: 70,
                        height: 70,
                        child: Stack(
                          children: [
                            Positioned.fill(
                              child: AspectRatio(
                                aspectRatio: 1,
                                child: state.user.image != null
                                    ? ClipRRect(
                                      borderRadius: BorderRadiusGeometry.circular(100),
                                      child: Image.network(
                                          state.user.image!,
                                          fit: BoxFit.cover,
                                          loadingBuilder:
                                              (
                                                BuildContext context,
                                                Widget child,
                                                ImageChunkEvent? loadingProgress,
                                              ) {
                                                if (loadingProgress == null) {
                                                  return child;
                                                }
                                                return const Icon(
                                                  Icons.account_circle,
                                                  size: 70,
                                                );
                                              },
                                          errorBuilder:
                                              (context, error, stackTrace) {
                                                return const Icon(
                                                  Icons.account_circle,
                                                  size: 70,
                                                );
                                              },
                                        ),
                                    )
                                    : Icon(Icons.account_circle, size: 70),
                              ),
                            ),
                            Positioned(
                              bottom: 0,
                              right: 0,
                              child: Container(
                                padding: EdgeInsets.all(4),
                                decoration: BoxDecoration(
                                  color: Colors.white,
                                  boxShadow: [
                                    BoxShadow(
                                      color: Colors.black.withAlpha(77),
                                      blurRadius: 2,
                                    ),
                                  ],
                                  borderRadius: BorderRadius.circular(10),
                                ),
                                child: Icon(
                                  Icons.edit,
                                  size: 14,
                                  color: Colors.blue,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            '${context.read<UserBloc>().state.user.name} ${context.read<UserBloc>().state.user.lastname}',
                            style: const TextStyle(
                              fontWeight: FontWeight.bold,
                              color: Colors.black,
                              fontSize: 20,
                            ),
                            softWrap: true,
                          ),
                          const SizedBox(height: 4),
                          Text(
                            state.user.email ?? 'correo@example.com',
                            style: const TextStyle(
                              fontSize: 14,
                              color: Colors.grey,
                            ),
                            softWrap: true,
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 30),
                const Divider(),
                ListTile(
                  title: const Text("Cerrar sesión"),
                  trailing: const Icon(Icons.logout),
                  onTap: () async {
                    final confirm = await showConfirmAlertWidget(
                      context: context,
                      title: "Cerrar sesión",
                      message: "¿Seguro que deseas cerrar tu sesión?",
                    );
                    if (context.mounted && confirm == true) {
                      context.read<UserBloc>().add(Logout());
                      Navigator.pushAndRemoveUntil(
                        context,
                        MaterialPageRoute(builder: (context) => MyApp()),
                        (route) => false,
                      );
                    }
                  },
                ),
              ],
            ),
          );
        },
      ),
    );
  }

  void mostrarDialogoConImagen(BuildContext context, File imagenFile) {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (BuildContext context) {
        return Dialog(
          insetPadding: EdgeInsets.symmetric(horizontal: 16),
          backgroundColor: Colors.white,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(15),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Stack(
                alignment: Alignment.center,
                children: [
                  Image(
                    image: FileImage(imagenFile),
                    fit: BoxFit.cover,
                    height: 450,
                    width: double.infinity,
                  ),

                  Positioned.fill(
                    child: CustomPaint(painter: HoleOverlayPainter(radio: MediaQuery.sizeOf(context).width/2 -20)),
                  ),

                  Container(
                    width: MediaQuery.sizeOf(context).width-34,
                    height: MediaQuery.sizeOf(context).width -34,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      border: Border.all(color: Colors.white, width: 2),
                    ),
                  ),
                ],
              ),
              Padding(
                padding: const EdgeInsets.all(16.0),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    ElevatedButton(
                      onPressed: () {
                        Navigator.of(context).pop();
                        context.read<ProfileUpdateBloc>().add(FormSubmit(id: context.read<UserBloc>().state.user.id!));
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.green
                      ),
                      child: const Text(
                        "Aceptar",
                        style: TextStyle(
                          color: Colors.white
                        ),
                      ),
                    ),
                    ElevatedButton(
                      onPressed: () => Navigator.of(context).pop(),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.red,
                      ),
                      child: const Text(
                        "Cancelar",
                        style: TextStyle(color: Colors.white),
                      ),
                    ),
                    
                  ],
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}

class HoleOverlayPainter extends CustomPainter {
  final double radio; 

  HoleOverlayPainter({required this.radio});

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()..color = Colors.black.withAlpha(179);

    final backgroundPath = Path()
      ..addRect(Rect.fromLTWH(0, 0, size.width, size.height));
    final circlePath = Path()
      ..addOval(Rect.fromCircle(
        center: Offset(size.width / 2, size.height / 2),
        radius: radio, 
      ));

    final finalPath = Path.combine(
      PathOperation.difference,
      backgroundPath,
      circlePath,
    );

    canvas.drawPath(finalPath, paint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => true; 
}
