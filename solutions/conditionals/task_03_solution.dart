// Задача 3: Знакомство с switch-case (Легкая) - РЕШЕНИЕ

void main() {
  // 1. Создаем переменную с номером дня
  var dayNumber = 1;

  // 2. Используем switch-case для определения дня недели
  switch (dayNumber) {
    case 1:
      print('Понедельник');
      break; // break нужен, чтобы выйти из switch
    case 2:
      print('Вторник');
      break;
    case 3:
      print('Среда');
      break;
    case 4:
      print('Четверг');
      break;
    case 5:
      print('Пятница');
      break;
    case 6:
      print('Суббота');
      break;
    case 7:
      print('Воскресенье');
      break;
    default:
      // default выполняется, если ни один case не подошёл
      print('Неверный номер дня');
  }

  // ОБЪЯСНЕНИЕ:
  // switch-case проверяет одно значение на соответствие разным вариантам
  //
  // Это лучше чем:
  // if (dayNumber == 1) { print('Понедельник'); }
  // else if (dayNumber == 2) { print('Вторник'); }
  // else if (dayNumber == 3) { print('Среда'); }
  // ... и так далее
  //
  // switch читается проще и понятнее!

  // ВАЖНО:
  // - break обязателен! Без него код "провалится" в следующий case
  // - default используется как запасной вариант (как else в if-else)
}
