// Задача 9: Замыкания (Closures) (Сложная) - РЕШЕНИЕ

void main() {
  // Создаём два независимых счётчика
  var counter1 = makeCounter();
  var counter2 = makeCounter();

  // Тестируем counter1
  print('Counter 1: ${counter1()}'); // 1
  print('Counter 1: ${counter1()}'); // 2
  print('Counter 1: ${counter1()}'); // 3

  // Тестируем counter2 (начинается с 0!)
  print('Counter 2: ${counter2()}'); // 1
  print('Counter 2: ${counter2()}'); // 2

  // Снова вызываем counter1 (продолжает с 3!)
  print('Counter 1: ${counter1()}'); // 4

  // ОТВЕТ: Каждый счётчик имеет свой независимый count, потому что
  // каждый вызов makeCounter() создаёт НОВУЮ локальную переменную count.
  // Возвращаемая функция "запоминает" именно ту переменную count,
  // которая была создана при её создании. Это и есть замыкание!
}

// Фабрика счётчиков - возвращает функцию-счётчик
Function makeCounter() {
  // Локальная переменная count
  // Обычно она уничтожается после выхода из функции
  // Но благодаря замыканию она "живёт" внутри возвращаемой функции!
  var count = 0;

  // Возвращаем анонимную функцию
  // Эта функция "замыкает" (захватывает) переменную count
  return () {
    count++; // Увеличиваем захваченную переменную
    return count;
  };
}

// ОБЪЯСНЕНИЕ ЗАМЫКАНИЙ:
//
// 1. Что такое замыкание?
//    Замыкание - это функция + все переменные, доступные в момент её создания
//
// 2. Как это работает?
//    var counter1 = makeCounter(); // Создаёт count1 = 0
//    var counter2 = makeCounter(); // Создаёт count2 = 0
//
//    counter1() → использует count1
//    counter2() → использует count2
//
// 3. Визуализация:
//    makeCounter() вызов 1:
//      count = 0 ─┐
//      function() │ ← counter1 "помнит" этот count
//                 │
//    makeCounter() вызов 2:
//      count = 0 ─┐
//      function() │ ← counter2 "помнит" свой собственный count
//
// 4. Где используются замыкания?
//    ✅ Создание приватных переменных
//    ✅ Фабрики функций
//    ✅ Callback-функции
//    ✅ Event handlers
//
// АЛЬТЕРНАТИВНЫЙ ПРИМЕР - Фабрика множителей:
Function makeMultiplier(int factor) {
  return (int value) => value * factor;
}

// var triple = makeMultiplier(3);
// var double = makeMultiplier(2);
// triple(5)  // 15
// double(5)  // 10
