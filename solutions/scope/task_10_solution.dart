// Задача 10: Комплексная задача на области видимости (Сложная) - РЕШЕНИЕ

// Глобальная переменная - доступна везде в этом файле
var totalScore = 0;

void main() {
  // Создаём игроков
  var player1 = createPlayer("Игрок 1");
  var player2 = createPlayer("Игрок 2");

  // Тестируем систему
  player1(10);
  player2(15);
  player1(5);
  showTotalScore();
  player2(20);
  player1(7);
  showTotalScore();

  // ОТВЕТ 1: Каждый игрок имеет свой независимый playerScore,
  // потому что каждый вызов createPlayer() создаёт НОВУЮ локальную
  // переменную playerScore. Возвращаемая функция "замыкает" именно
  // ту переменную, которая была создана при её создании.

  // ОТВЕТ 2: Функции игроков имеют доступ к глобальной totalScore,
  // потому что она объявлена вне всех функций и видна во всём файле.
  // Это глобальная область видимости.

  // ОТВЕТ 3: Если создать локальную переменную name внутри addPoints,
  // она "затенит" (заменит) параметр name из createPlayer внутри
  // функции addPoints. Но это плохая практика - лучше использовать
  // разные имена!
}

// Фабрика игроков - создаёт функцию для каждого игрока
Function createPlayer(String name) {
  // Локальная переменная для каждого игрока
  var playerScore = 0;

  // Возвращаем функцию, которая "запоминает" name и playerScore
  return (int points) {
    playerScore += points;        // Увеличиваем счёт игрока
    totalScore += points;          // Увеличиваем общий счёт
    print('$name: +$points очков (всего: $playerScore)');
  };
}

void showTotalScore() {
  print('Общий счёт всех игроков: $totalScore');
}

// ОБЪЯСНЕНИЕ ОБЛАСТЕЙ ВИДИМОСТИ:
//
// 1. ГЛОБАЛЬНАЯ область (totalScore):
//    ┌─────────────────────────────────┐
//    │ var totalScore = 0;             │ ← Видна везде
//    │                                 │
//    │ main() { ... }                  │ ← Видит totalScore
//    │ createPlayer() { ... }          │ ← Видит totalScore
//    │ showTotalScore() { ... }        │ ← Видит totalScore
//    └─────────────────────────────────┘
//
// 2. ЛОКАЛЬНАЯ область функции (name, playerScore):
//    createPlayer(String name) {
//      ┌───────────────────────────┐
//      │ var playerScore = 0;      │ ← Локальная для createPlayer
//      │                           │
//      │ return (points) {         │
//      │   playerScore += points   │ ← Замыкание: "помнит" playerScore
//      │ }                         │
//      └───────────────────────────┘
//    }
//
// 3. ЗАМЫКАНИЕ - ключевая концепция:
//    Каждый вызов createPlayer создаёт новую область видимости:
//
//    player1 = createPlayer("Игрок 1")
//      ├─ name = "Игрок 1"
//      └─ playerScore = 0 (свой собственный!)
//
//    player2 = createPlayer("Игрок 2")
//      ├─ name = "Игрок 2"
//      └─ playerScore = 0 (тоже свой собственный!)
//
// 4. ВИЗУАЛИЗАЦИЯ ВЫПОЛНЕНИЯ:
//
//    Начальное состояние:
//    totalScore = 0
//
//    player1(10):
//      player1.playerScore: 0 → 10
//      totalScore: 0 → 10
//
//    player2(15):
//      player2.playerScore: 0 → 15
//      totalScore: 10 → 25
//
//    player1(5):
//      player1.playerScore: 10 → 15
//      totalScore: 25 → 30
//
// 5. ПОЧЕМУ ЭТО РАБОТАЕТ?
//
//    Замыкания позволяют создавать "приватные" переменные:
//    - playerScore недоступна снаружи
//    - Но функция игрока может её изменять
//    - Это паттерн "инкапсуляция"
//
// 6. ПРАКТИЧЕСКОЕ ПРИМЕНЕНИЕ:
//
//    Этот паттерн используется для:
//    ✅ Создания независимых объектов (игроки, таймеры, счётчики)
//    ✅ Скрытия внутреннего состояния
//    ✅ Создания фабрик функций
//    ✅ Event handlers в UI

// АЛЬТЕРНАТИВНАЯ РЕАЛИЗАЦИЯ - с использованием класса:
class Player {
  String name;
  int score = 0;

  Player(this.name);

  void addPoints(int points) {
    score += points;
    totalScore += points;
    print('$name: +$points очков (всего: $score)');
  }
}

// Использование:
// var player1 = Player("Игрок 1");
// player1.addPoints(10);
