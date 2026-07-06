class QuizQuestions {
  const QuizQuestions(this.text, this.ans);//calling the constructor function.
  //this is not the widget class 
  final String text;
  final List<String> ans;

  List<String> getShuffledList(){
    final shuffledList = List.of(ans);
    shuffledList.shuffle();
    return shuffledList;

  }
}