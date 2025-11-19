import '../../../utils/app_imports.dart';

class FloatingButton extends StatelessWidget {
  const FloatingButton({super.key});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      borderRadius: BorderRadius.circular(50),
      onTap: () {
        showModalBottomSheet(
          elevation: 0,
          backgroundColor: Colors.white,
          scrollControlDisabledMaxHeightRatio: 0.5,
          context: context,
          builder: (context) {
            return TodoFormSheet();
            // return  NewTask();
          },
        );
      },
      child: Container(
        height: 60,
        width: 60,
        decoration: const BoxDecoration(
            shape: BoxShape.circle,
            gradient: LinearGradient(
                colors: [lightAccentBlue, darkAccentBlue, darkAccentBlue])),
        child: const Icon(
          Icons.add,
          color: Colors.white,
        ),
      ),
    );
  }
}
