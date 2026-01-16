import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:sbvc/core/bloc/user_bloc.dart';
import 'package:sbvc/core/events/user_event.dart';
import 'package:sbvc/features/profile/presentation/widgets/profile_info_content_widget.dart';

class ProfileInfoScreen extends StatefulWidget {
  const ProfileInfoScreen({super.key});

  @override
  State<ProfileInfoScreen> createState() => _ProfileInfoScreenState();
}

class _ProfileInfoScreenState extends State<ProfileInfoScreen> {

  @override
  void initState() 
  {
    super.initState();
    context.read<UserBloc>().add(UserInitEvent());
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Perfil',
        ),
        centerTitle: true,
      ),
      body: ProfileInfoContentWidget()
    );
  }
}
