import 'package:flutter/material.dart';
import 'package:flutter_application_7/core/widgets/field_custom.dart';
import 'package:flutter_application_7/core/widgets/loading_widget.dart';
import 'package:flutter_application_7/features/home/domain/entities/user_entity.dart';
import 'package:flutter_application_7/features/home/presentation/cubit/home_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_application_7/features/home/presentation/cubit/home_cubit.dart';
import 'package:flutter_hooks/flutter_hooks.dart';

class HomeFeatureScreen extends HookWidget {
  const HomeFeatureScreen({super.key});
  @override
  Widget build(BuildContext context) {
    final cubit = context.read<HomeCubit>();
    final titleController = useTextEditingController();
    final contentController = useTextEditingController();
    final selected = useState<List<String>?>(null);
    return Scaffold(
      appBar: AppBar(
        title: const Text('Home Feature Screen'),
        actions: [
          IconButton(
            onPressed: () {
              print(selected.value);
              cubit.sendNotification(
                title: "title",
                content: "content",
                externalUserIds: selected.value ?? [],
              );
            },
            icon: Icon(Icons.send, color: Colors.green),
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: SingleChildScrollView(
          child: BlocBuilder<HomeCubit, HomeState>(
            builder: (context, state) {
              switch (state) {
                case HomeInitialState _:
                  return LoadingWidget();
                case HomeSuccessState _:
                  return Column(
                    children: [
                      FieldCustom(
                        controller: titleController,
                        prefixIcon: Icon(Icons.title),
                        label: "Title",
                        hintText: "title",
                      ),
                      FieldCustom(
                        controller: contentController,
                        prefixIcon: Icon(Icons.connected_tv_outlined),
                        label: "Content",
                        hintText: "content",
                        isBoxField: true,
                        activeOnTapShowPassword: true,
                      ),

                      StreamBuilder(
                        stream: cubit.testStream(),
                        builder: (context, dataLoaded) {
                          if (dataLoaded.hasData) {
                            final List<UserEntity> users = [];
                            if (dataLoaded.data!.isSuccess()) {
                              dataLoaded.data!.onSuccess((user) {
                                users.addAll(user);
                              });
                            }

                            return ListView.builder(
                              itemCount: users.length,
                              itemBuilder: (context, index) {
                                return ListTile(
                                  leading: Icon(Icons.person),
                                  title: Text(users[index].name),
                                  subtitle: Text(
                                    users[index].createdAt.toString(),
                                  ),
                                  selected: selected.value?.isNotEmpty == true
                                      ? selected.value!.contains(
                                          users[index].notificationId,
                                        )
                                      : false,
                                  selectedColor: Colors.green,
                                  onTap: () {
                                    if (selected.value == null) {
                                      selected.value = [
                                        users[index].notificationId,
                                      ];
                                      return;
                                    }
                                    if (selected.value!.contains(
                                      users[index].notificationId,
                                    )) {
                                      selected.value!.remove(
                                        users[index].notificationId,
                                      );
                                      selected.value = {
                                        ...?selected.value,
                                      }.toList();
                                    } else {
                                      selected.value = {
                                        ...?selected.value,
                                        users[index].notificationId,
                                      }.cast<String>().toList();
                                    }
                                  },
                                );
                              },
                              shrinkWrap: true,
                              physics: NeverScrollableScrollPhysics(),
                              primary: false,
                            );
                          }
                          if (dataLoaded.hasError) {
                            return Text("there is error");
                          }

                          return CircularProgressIndicator();
                        },
                      ),
                    ],
                  );
                case HomeErrorState _:
                  return Center(child: Text(state.message));
                default:
                  return IconButton(
                    onPressed: () {
                      cubit.loadedUser();
                    },
                    icon: Text("data"),
                  );
              }
            },
          ),
        ),
      ),
    );
  }
}
