import 'dart:math';

int generate_degree()
{
  final random_degree=Random();
  int degree=9+random_degree.nextInt(92);
return degree;
}

String get_grade(int x)
{

if (x>=95)
{
  return 'A+';
}
else if(x>=90)return 'A';
else if(x>=85)return 'B+';
else if(x>=80)return 'B';
else if(x>=75)return 'C+';
else if(x>=70)return 'C';
else if(x>=65)return 'D+';
else if(x>=60)return 'D';
else return 'F';

}

void main(List<String> arguments) {
  int degree=generate_degree();
  print('Your degree is: $degree!\n');
  print('And Your Grade is: ${get_grade(degree)}!');
}

