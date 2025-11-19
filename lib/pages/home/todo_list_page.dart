// ignore_for_file: deprecated_member_use

import '../../utils/app_imports.dart';

class TodoListPage extends StatefulWidget {
  const TodoListPage({super.key});

  @override
  State<TodoListPage> createState() => _TodoListPageState();
}

class _TodoListPageState extends State<TodoListPage> {
  final TodoController c = Get.put(TodoController());

  @override
  Widget build(BuildContext context) {
    return WillPopScope(
      onWillPop: () async {
        Utils.showWarningDialog(
          context,
          'Exit App',
          'Are you sure you want to exit the app?',
          'Exit',
          () {
            SystemNavigator.pop();
          },
        );
        return false;
      },
      child: Scaffold(
        appBar: AppBar(
          backgroundColor: darkOrange,
          title: Text(
            "Hello, ${c.auth.currentUser?.displayName ?? ""}",
            style: Theme.of(context).textTheme.titleMedium!.copyWith(
                  color: Colors.black,
                  fontWeight: FontWeight.bold,
                  letterSpacing: 2,
                  fontSize: 25,
                ),
          ),
          actions: [
            IconButton(
              icon: const Icon(Icons.logout, color: Colors.black),
              onPressed: () {
                Utils.showWarningDialog(
                  context,
                  'Logout',
                  'Are you sure you want to logout?',
                  'Confirm',
                  () async {
                    await c.auth.signOut();
                    Get.back();
                    Get.offAllNamed('/login');
                  },
                );
              },
            ),
          ],
          automaticallyImplyLeading: false,
        ),
        body: Stack(
          children: [
            const BackColors(),
            TaskPageBody(),
          ],
        ),
        floatingActionButton: const FloatingButton(),
      ),
    );
  }
}
