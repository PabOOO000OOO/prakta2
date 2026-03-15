import 'dart:io';

void main(){
final students = ["Никита Сергеевич Барышников",
"Мария Алексеевна Вениаминова",
"Игорь Русланович Жула",
"Игорь Александрович Зажигин",
"Александра Юрьевна Соколова",
"Ярослав Олегович Романовский"];

final ozenki = [[3,5,5,4],[4,5,5,5],[3,4,2,4],[4,4,4,4],[5,5,5,5],[3,3,3,2]];

final predmeti = ["Математика","Философия","Английский","Психология"];
bool vihod = true;
while(vihod){ 
print("""1 Выводить полный список студентов с нумерацией и полный список предметов.
2 Выводить для каждого студента все его оценки по предметам в виде таблицы или построчно (студент — предмет: оценка).
3 Вычислять и выводить средний балл по каждому предмету в группе (по каждому предмету отдельно).
4 Вычислять и выводить средний балл каждого студента по всем его предметам.
5 Определять и выводить лучшего студента по среднему баллу (имя и средний балл).
6 Определять и выводить предмет с наименьшим средним баллом в группе.
7 Выводить общий средний балл по всей группе (по всем студентам и всем предметам).
8 Формировать и выводить перечень всех предметов без повторов и их количество.
9 Выводить имена студентов, у которых нет ни одной оценки 2.
10 Выводить имена студентов, у которых все оценки не ниже 4.
0 Выход""");
int vibor = int.parse(stdin.readLineSync()!);
switch(vibor){
  case 1: see_stud(students); break;
  case 2: see_ozenki(students, ozenki, predmeti);
  case 3: sr_ball_pr(ozenki, predmeti);
  case 4: sr_ball_st(students, ozenki);
  case 5: the_best_st(students, ozenki);
  case 6: the_worst_pr(ozenki, predmeti);
  case 7: all_sr(ozenki);
  case 8: allpredmeti(predmeti);
  case 9: net2(students, ozenki);
  case 10: ne_nizhe4(students, ozenki);
  case 0: vihod = false;
}
}

}

void see_stud(students){
  int a = 1;
  for (var i in students) {
    print('${a}. ${i}');
    a++;
  }
}

void see_ozenki(students, ozenki, predmeti){
  for (var i=0; i < students.length; i++){
    stdout.write("${students[i]} - ");
    for (var j=0; j < predmeti.length; j++){
      stdout.write("${predmeti[j]}: ${ozenki[i][j]}, ");
    }
    print("");
  }
}

void sr_ball_pr(ozenki, predmeti){
  for (var i=0; i < predmeti.length; i++){
    stdout.write("${predmeti[i]}:");
    double sum = 0;
    for (var j=0; j < ozenki.length; j++){
      sum += ozenki[j][i];
    }
    print(sum/ozenki.length);
  }
}

void sr_ball_st(students, ozenki){
  for (var i=0; i < students.length; i++){
    stdout.write("${students[i]}:");
    double sum = 0;
    for (var j=0; j < ozenki[i].length; j++){
       sum += ozenki[i][j];
    }
    var sr = sum/ozenki[i].length;
    print(sr);
  }
}

void the_best_st(students, ozenki){
  double sr = 0;
  String st = "";
  for (var i=0; i < students.length; i++){
    double sum = 0;
    for (var j=0; j < ozenki[i].length; j++){
       sum += ozenki[i][j];
    }
    if (sr < sum/ozenki[i].length){
      sr = sum/ozenki[i].length;
      st = students[i];
    }
  }
  print('Лучший ${st}: ${sr}');
}

void the_worst_pr(ozenki, predmeti){
  double sr = 5;
  String st = "";
  for (var i=0; i < predmeti.length; i++){
    double sum = 0;
    for (var j=0; j < ozenki.length; j++){
      sum += ozenki[j][i];
    }
    if (sr > sum/ozenki.length){
      sr = sum/ozenki.length;
      st = predmeti[i];
    }
  }
  print('Худший ${st}: ${sr}');
}

void all_sr(ozenki){
  double sum = 0;
  for (int i = 0; i < ozenki.length; i++){
    for (int j = 0; j < ozenki[i].length; j++){
      sum += ozenki[i][j];
    }
  }
  double sr = sum/(ozenki.length*ozenki[0].length);
  print("Супер средний балл: ${sr}");
}

void allpredmeti(predmeti){
  for (var predmet in predmeti){
    print(predmet);
  }
  print("Всего предметов: ${predmeti.length}");
}

void net2(students, ozenki){
  for (var i=0; i < students.length; i++){
    if (ozenki[i].contains(2)){
      stdout.write('');
    } else {
    print(students[i]);
    }
  }
}

void ne_nizhe4(students, ozenki){
  for (var i=0; i < students.length; i++){
    if (ozenki[i].contains(2) || ozenki[i].contains(3)){
      stdout.write('');
    } else {
    print(students[i]);
    }
  }
}
  
