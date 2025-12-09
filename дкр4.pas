program one;
uses GraphABC;
var choice: integer;
  a, b, result, error: real;
  n: integer;
// функция, задающая кривую: f(x) = 2x^3 - 4x + 4
function f(x: real): real;
begin
  f := 2*x*x*x - 4*x + 4;
end;
// процедура для вычисления интеграла методом трапеций
function metodtrap(a,b:real;n:integer):real;
var h, sum, x: real;
    i: integer;
begin
  if a>b then
  begin
    metodtrap := -metodtrap(b, a, n);
    Exit;
  end;
  h := (b-a)/n;
  sum := (f(a)+f(b))/2;
  x := a;
  for i := 1 to n-1 do
  begin
    x := x+h;
    sum := sum+f(x);
  end;
  metodtrap := sum*h;
end;
// функция для оценки погрешности
function pogresh(a, b: real; n: integer): real;
var I_n, I_2n: real;
begin
  I_n := metodtrap(a,b,n);
  I_2n := metodtrap(a,b,2*n);
  pogresh := abs(I_2n-I_n)/3;
end;
// процедура визуализации графика и трапеций
procedure Visualize;
var cx, cy: integer;
  x, step, maxY: real;
  scaleX, scaleY: real;
  i: integer;
  px, py, px1, px2, py1, py2: integer;
  x1, x2, y1, y2: real;
begin
  SetWindowSize(800,600);
  ClearWindow(clWhite);

  cx := 50;
  cy := 550;

  // Масштаб по X
  scaleX := 700 / (b - a);

  // Нахождение максимума функции
  maxY := f(a);
  step := (b-a)/1000;
  x := a;
  while x <= b do
  begin
    if f(x) > maxY then maxY := f(x);
    x := x + step;
  end;

  // Масштаб по Y
  scaleY := 500 / maxY;

  // Оси
  SetPenColor(clBlack);
  Line(cx, cy, 760, cy);
  Line(cx, cy, cx, 40);
  TextOut(770, cy, 'X');
  TextOut(cx-20, 20, 'Y');

  // График функции
  SetPenColor(clBlue);
  x := a;
  MoveTo(cx, cy - Round(f(x)*scaleY));
  while x <= b do
  begin
    px := cx + Round((x-a)*scaleX);
    py := cy - Round(f(x)*scaleY);
    LineTo(px, py);
    x := x + step;
  end;

  // Штриховка
  SetPenColor(clLightGray);
  for i := 0 to n do
  begin
    x := a + i*(b-a)/n;
    px := cx + Round((x-a)*scaleX);
    py := cy - Round(f(x)*scaleY);
    Line(px, cy, px, py);
  end;

  // Трапеции
  SetPenColor(clRed);
  for i := 0 to n-1 do
  begin
    x1 := a + i*(b-a)/n;
    x2 := a + (i+1)*(b-a)/n;
    y1 := f(x1);
    y2 := f(x2);

    px1 := cx + Round((x1-a)*scaleX);
    px2 := cx + Round((x2-a)*scaleX);
    py1 := cy - Round(y1*scaleY);
    py2 := cy - Round(y2*scaleY);

    Line(px1, cy, px1, py1);
    Line(px2, cy, px2, py2);
    Line(px1, py1, px2, py2);
  end;
TextOut(20,20,'f(x) = 2x^3 - 4x + 4');
TextOut(20,40,'a = ' + FloatToStr(a));
TextOut(20,60,'b = ' + FloatToStr(b));
TextOut(20,80,'n = ' + IntToStr(n));
TextOut(20,100,'S = ' + FloatToStr(Round(result)));
TextOut(20,120,'погрешность = ' + FloatToStr(Round(error*10)/10));
  TextOut(20,570,'Нажмите Enter');
  ReadLn;
end;
// процедура для вычисления площади фигуры
procedure calculate;
begin
  writeln('Кривая: f(x) = 2x^3 - 4x + 4');
  writeln('(Функция должна быть положительной на отрезке)'); 
  write('Введите нижний предел интегрирования (a): ');
  readln(a);
  write('Введите верхний предел интегрирования (b): ');
  readln(b);
  write('Введите количество разбиений (n): ');
  readln(n);
  
  if n<1 then n := 100;
  
  result := metodtrap(a, b, n);
  error := pogresh(a, b, n);
  
  writeln('Приближенное значение интеграла: ', result:0:6);
  writeln('Оценка погрешности: ', error:0:6);
  
  if result > 0 then
    writeln('Площадь фигуры: ', result:0:6)
  else
    writeln('Результат отрицательный, проверьте пределы интегрирования.');

  Visualize;
end;
// процедура для вычисления произвольного интеграла
procedure integralproizvol;
begin
  writeln(' ВЫЧИСЛЕНИЕ ОПРЕДЕЛЕННОГО ИНТЕГРАЛА ');
  writeln('Функция: f(x) = 2x^3 - 4x + 4');
  write('Введите нижний предел интегрирования (a): ');
  readln(a);
  write('Введите верхний предел интегрирования (b): ');
  readln(b);
  write('Введите количество разбиений (n): ');
  readln(n);
  
  if n<1 then n := 100;
  
  result := metodtrap(a,b,n);
  error := pogresh(a,b,n);
  
  writeln;
  writeln('Результаты:');
  writeln('Значение интеграла: ', result:0:6);
  writeln('Оценка погрешности: ', error:0:6);
end;
// процедура для вывода справки
procedure spravka;
begin
  writeln('1) Для вычисления площади выберите 1 и введите пределы, где f(x)>0');
  writeln('2) Для интеграла выберите 2 и введите любые пределы');
  writeln('3) n - количество отрезков разбиения (чем больше n, тем точнее результат)');
end;
// главная программа
begin
  writeln('Программа вычисления площади фигуры и интеграла');
  writeln('Функция: f(x) = 2x^3 - 4x + 4');
  
  repeat
    writeln('МЕНЮ:');
    writeln('1. Вычислить площадь фигуры');
    writeln('2. Вычислить интеграл');
    writeln('3. Справка');
    writeln('0. Выход');
    write('Ваш выбор: ');
    readln(choice);
    case choice of
      1: calculate;
      2: integralproizvol;
      3: spravka;
      0: writeln('Выход');
    end;
  until choice = 0;
  
  writeln('конец программы');
end.
