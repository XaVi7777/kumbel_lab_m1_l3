// Задача 10: Система оценки успеваемости с множественными критериями (Сложная) - РЕШЕНИЕ

void main() {
  // 1. Создаём переменные
  var examScore = 75;
  var homeworkScore = 85;
  var attendance = 80;
  var hasProject = true;

  // 2. Рассчитываем средний балл
  var averageScore = (examScore + homeworkScore) / 2;

  // 3. Определяем итоговую оценку
  String finalGrade;

  if (!hasProject) {
    // Если проект не сдан - автоматически незачёт
    finalGrade = 'Незачёт';
  } else if (attendance < 50) {
    // Если посещаемость низкая - незачёт
    finalGrade = 'Незачёт';
  } else {
    // Определяем оценку по среднему баллу
    if (averageScore >= 90) {
      finalGrade = 'Отлично';
    } else if (averageScore >= 75) {
      finalGrade = 'Хорошо';
    } else if (averageScore >= 60) {
      finalGrade = 'Удовлетворительно';
    } else {
      finalGrade = 'Неудовлетворительно';
    }
  }

  // 4. Определяем категорию по посещаемости
  String studentCategory;

  // Преобразуем attendance в целое число для диапазонов
  if (attendance >= 90) {
    studentCategory = 'Образцовый студент';
  } else if (attendance >= 75) {
    studentCategory = 'Хороший студент';
  } else if (attendance >= 50) {
    studentCategory = 'Средний студент';
  } else {
    studentCategory = 'Требуется внимание';
  }

  // 5. Формируем рекомендацию с помощью тернарного оператора
  var recommendation = (finalGrade == 'Отлично' || finalGrade == 'Хорошо')
      ? 'Продолжайте в том же духе!'
      : 'Нужно больше стараться!';

  // Выводим полный отчёт
  print('=== Отчёт об успеваемости ===');
  print('Средний балл: $averageScore');
  print('Итоговая оценка: $finalGrade');
  print('Категория студента: $studentCategory');
  print('Рекомендация: $recommendation');

  // ОТВЕТ НА ВОПРОС:
  // Если examScore = 95, но hasProject = false, то:
  // - Средний балл будет высоким
  // - НО итоговая оценка будет "Незачёт"
  // - Потому что первое условие проверяет hasProject
  // - И если проект не сдан, все остальные критерии игнорируются
}

// ОБЪЯСНЕНИЕ ЛОГИКИ:
//
// 1. Приоритет условий:
//    Самые важные условия проверяются первыми!
//    hasProject → attendance → averageScore
//
// 2. Вложенная логика if-else:
//    if (!hasProject) {
//      незачёт (не проверяем дальше)
//    } else if (attendance < 50) {
//      незачёт (не проверяем средний балл)
//    } else {
//      проверяем средний балл
//    }
//
// 3. Почему так?
//    - Проект обязателен → проверяем в первую очередь
//    - Посещаемость важна → проверяем во вторую очередь
//    - Баллы важны только если выполнены базовые требования
//
// 4. Альтернативный подход (более компактный):
String getGrade2(int exam, int hw, int att, bool proj) {
  if (!proj || att < 50) return 'Незачёт';
  var avg = (exam + hw) / 2;
  if (avg >= 90) return 'Отлично';
  if (avg >= 75) return 'Хорошо';
  if (avg >= 60) return 'Удовлетворительно';
  return 'Неудовлетворительно';
}
