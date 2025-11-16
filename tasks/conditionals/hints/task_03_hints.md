# Подсказки к Задаче 3: Знакомство с switch-case

## Подсказка 1: Синтаксис switch-case
```dart
switch (переменная) {
  case значение1:
    // код для значения1
    break;
  case значение2:
    // код для значения2
    break;
  default:
    // код если ни один case не подошёл
}
```

## Подсказка 2: Зачем нужен break?
`break` выходит из switch после выполнения case.
Без break код "провалится" в следующий case!

## Подсказка 3: Пример
```dart
var color = 'red';

switch (color) {
  case 'red':
    print('Красный');
    break;
  case 'blue':
    print('Синий');
    break;
  default:
    print('Другой цвет');
}
```

## Подсказка 4: Структура для дней недели
```dart
switch (dayNumber) {
  case 1:
    print('Понедельник');
    break;
  case 2:
    print('Вторник');
    break;
  // ... продолжите для остальных дней
  default:
    print('Неверный номер дня');
}
```

## Подсказка 5: Не забудьте
- Проверьте все 7 дней (case от 1 до 7)
- Добавьте default для неверных номеров
- Каждый case должен заканчиваться на break
