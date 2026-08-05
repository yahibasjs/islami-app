class SebhaStateManager {
  List<String> azkar = ['سبحان الله', 'الحمد الله', 'الله أكبر'];

  int zekrIndex = 0;
  int counter = 0;
  double turns = 0;

  void onSebhaClicked() {
    turns += 1 / 33;
    counter += 1;

    if (counter > 33) {
      counter = 0;
      zekrIndex = (zekrIndex == azkar.length - 1) ? 0 : zekrIndex + 1;
    }
  }
}
