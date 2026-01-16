import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:sbvc/core/bloc/user_bloc.dart';
import 'package:sbvc/core/core_exports.dart';
import 'package:sbvc/core/events/user_event.dart';
import 'package:sbvc/core/states/user_state.dart';
import 'package:sbvc/features/home/business/blocs/home_bloc.dart';
import 'package:sbvc/features/home/business/events/home_event.dart';
import 'package:sbvc/features/home/business/states/home_state.dart';
import 'package:sbvc/features/map/presentation/screen/map_screen.dart';
import 'package:sbvc/features/profile/presentation/screens/profile_info_screen.dart';
import 'package:sbvc/features/subscription/presentation/screen/subscription_screen.dart';
import 'package:sbvc/main.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  List<Widget> pageList = <Widget>[
    MapScreen(),
    SubscriptionScreen(),
    ProfileInfoScreen(),
  ];

  @override
  void initState() {
    super.initState();
    context.read<UserBloc>().add(UserInitEvent());
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Menu de opciones")),
      body: BlocListener<UserBloc, UserState>(
        listener: (context, state) async {
          final response = state.response;
          if (response is Unauthorized) {
            await showErrorAlertWidget(
              context: context,
              message: response.message,
            );
            if (context.mounted) {
              context.read<UserBloc>().add(Logout());
              Navigator.pushAndRemoveUntil(
                context,
                MaterialPageRoute(builder: (context) => MyApp()),
                (route) => false,
              );
            }
          }
        },
        child: BlocBuilder<HomeBloc, HomeState>(
          builder: (context, state) {
            return pageList[state.pageIndex];
          },
        ),
      ),
      drawer: BlocBuilder<HomeBloc, HomeState>(
        builder: (context, state) {
          return Drawer(
            backgroundColor: Color(0xFFF2F2F2),
            child: SafeArea(
              top: false,
              child: Column(
                children: [
                  BlocBuilder<UserBloc, UserState>(
                    builder: (context, stateUser) {
                      return GestureDetector(
                        onTap: () {
                          Navigator.pushNamed(context, AppRoutes.viewProfile);
                        },
                        child: Container(
                          width: double.infinity,
                          padding: const EdgeInsets.fromLTRB(16, 46, 16, 12),
                          child: Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              SizedBox(
                                width: 52,
                                child: AspectRatio(
                                  aspectRatio: 1,
                                  child:
                                      stateUser.user.image != null
                                      ? ClipRRect(
                                          borderRadius:
                                              BorderRadiusGeometry.circular(
                                                100,
                                              ),
                                          child: Image.network(
                                            stateUser.user.image!,
                                            fit: BoxFit.cover,
                                            loadingBuilder:
                                                (
                                                  BuildContext context,
                                                  Widget child,
                                                  ImageChunkEvent?
                                                  loadingProgress,
                                                ) {
                                                  if (loadingProgress == null) {
                                                    return child;
                                                  }
                                                  return const Icon(
                                                    Icons.account_circle,
                                                    size: 52,
                                                  );
                                                },
                                            errorBuilder:
                                                (context, error, stackTrace) {
                                                  return const Icon(
                                                    Icons.account_circle,
                                                    size: 52,
                                                  );
                                                },
                                          ),
                                        )
                                      : Icon(Icons.account_circle, size: 52),
                                ),
                              ),
                              const SizedBox(width: 8),
                              Expanded(
                                child: Padding(
                                  padding: EdgeInsetsGeometry.only(top: 5),
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        '${stateUser.user.name} ${stateUser.user.lastname}',
                                        style: const TextStyle(
                                          fontWeight: FontWeight.bold,
                                          color: Colors.black,
                                          fontSize: 16,
                                        ),
                                        maxLines: 2,
                                        overflow: TextOverflow.ellipsis,
                                        softWrap: true,
                                      ),
                                      SizedBox(height: 2),
                                      Text(
                                        'Ver perfil',
                                        style: TextStyle(
                                          fontWeight: FontWeight.normal,
                                          color: Colors.grey,
                                          fontSize: 12,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      );
                    },
                  ),
                  Divider(
                    indent: 13,
                    endIndent: 13,
                    thickness: 1,
                    color: Color(0xFF9E9E9E),
                  ),
                  Padding(
                    padding: EdgeInsets.fromLTRB(16, 10, 16, 0),
                    child: Align(
                      alignment: Alignment.centerLeft,
                      child: Text(
                        'Menú',
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          color: Color(0xFF9E9E9E),
                          fontSize: 15,
                        ),
                      ),
                    ),
                  ),
                  Expanded(
                    child: ListView(
                      padding: EdgeInsets.only(top: 8),
                      children: [
                        Container(
                          decoration: BoxDecoration(
                            color: state.pageIndex == 0
                                ? Colors.white
                                : Colors.transparent,
                            borderRadius: BorderRadius.circular(8),
                          ),
                          margin: const EdgeInsets.symmetric(
                            horizontal: 8,
                            vertical: 4,
                          ),
                          child: ListTile(
                            leading: Icon(
                              Icons.map_rounded,
                              color: state.pageIndex == 0
                                  ? Colors.black
                                  : Colors.grey[700],
                            ),
                            title: Text(
                              "Mapa",
                              style: TextStyle(
                                fontWeight: FontWeight.bold,
                                color: state.pageIndex == 0
                                    ? Colors.black
                                    : Colors.grey[700],
                              ),
                            ),
                            selected: state.pageIndex == 0,
                            onTap: () {
                              context.read<HomeBloc>().add(
                                ChangeDrawerPageHome(pageIndex: 0),
                              );
                              Navigator.pop(context);
                            },
                          ),
                        ),
                        Container(
                          decoration: BoxDecoration(
                            color: state.pageIndex == 1
                                ? Colors.white
                                : Colors.transparent,
                            borderRadius: BorderRadius.circular(8),
                          ),
                          margin: const EdgeInsets.symmetric(
                            horizontal: 8,
                            vertical: 4,
                          ),
                          child: ListTile(
                            leading: Icon(
                              Icons.workspace_premium,
                              color: state.pageIndex == 1
                                  ? Colors.black
                                  : Colors.grey[700],
                            ),
                            title: Text(
                              "Suscripción",
                              style: TextStyle(
                                fontWeight: FontWeight.bold,
                                color: state.pageIndex == 1
                                    ? Colors.black
                                    : Colors.grey[700],
                              ),
                            ),
                            selected: state.pageIndex == 1,
                            onTap: () {
                              context.read<HomeBloc>().add(
                                ChangeDrawerPageHome(pageIndex: 1),
                              );
                              Navigator.pop(context);
                            },
                          ),
                        ),
                      ],
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.all(16),
                    child: Row(
                      children: [
                        Image.asset('assets/logo_comidas_png_2.png', width: 20),
                        SizedBox(width: 10),
                        Text(
                          'SBVC',
                          style: TextStyle(
                            color: Colors.black,
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
