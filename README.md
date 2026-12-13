#01_general_and_unittest/
│
├── app.py
├── test.py
├── README.md
└── test_results.txt

"""Навчальний модуль для тестування."""

VOWELS = set("аеєиіїоуюяАЕЄИІЇОУЮЯ")


def count_vowels(text: str) -> int:
    """Підрахунок українських голосних літер."""
    if not isinstance(text, str):
        raise TypeError("Очікується рядок")

    return sum(1 for char in text if char in VOWELS)


def read_positive_number() -> int:
    """Зчитування додатного цілого числа."""
    raw_value = input("Введіть додатне ціле число: ")

    try:
        number = int(raw_value)
    except ValueError as exc:
        raise ValueError("Потрібно ввести ціле число") from exc

    if number <= 0:
        raise ValueError("Число має бути більшим за нуль")

    return number


def divide(a: float, b: float) -> float:
    return a / b


def create_name(name: str) -> str:
    if not isinstance(name, str) or not name.strip():
        raise ValueError("Ім'я не може бути порожнім")

    return name.strip()


class Figure:
    VALID_TYPES = {"квадрат", "прямокутник", "трикутник"}

    def __init__(self, figure_type, length, width=None):
        if figure_type not in self.VALID_TYPES:
            raise ValueError(f"Невідомий тип фігури: {figure_type}")

        if length <= 0:
            raise ValueError("Довжина має бути більшою за нуль")

        if figure_type == "прямокутник":
            if width is None or width <= 0:
                raise ValueError("Ширина має бути більшою за нуль")
        elif width is not None:
            raise ValueError("Width використовується лише для прямокутника")

        self.figure_type = figure_type
        self.length = length
        self.width = width

    def get_figure_type(self):
        return self.figure_type

    def get_figure_length(self):
        if self.figure_type == "квадрат":
            return 4 * self.length

        if self.figure_type == "прямокутник":
            return 2 * (self.length + self.width)

        return 3 * self.length

    def get_angles(self):
        if self.figure_type in ("квадрат", "прямокутник"):
            return (90, 90, 90, 90)

        return (60, 60, 60)


if __name__ == "__main__":
    print(count_vowels("Програмування"))
    print(Figure("квадрат", 5).get_figure_length())
  
import unittest
from unittest.mock import patch

from app import (
    Figure,
    count_vowels,
    create_name,
    divide,
    read_positive_number
)


class TestInputValidation(unittest.TestCase):

    def test_positive_number(self):
        with patch("builtins.input", return_value="5") as mocked:
            self.assertEqual(5, read_positive_number())
            mocked.assert_called_once()

    def test_invalid_number(self):
        with patch("builtins.input", return_value="abc"):
            with self.assertRaises(ValueError):
                read_positive_number()

    def test_zero_and_negative(self):
        for value in ("0", "-3"):
            with self.subTest(value=value):
                with patch("builtins.input", return_value=value):
                    with self.assertRaises(ValueError):
                        read_positive_number()

    def test_create_name(self):
        self.assertEqual("Марко", create_name(" Марко "))

        with self.assertRaises(ValueError):
            create_name("")


class TestFunctions(unittest.TestCase):

    def test_count_vowels(self):
        self.assertEqual(5, count_vowels("Програмування"))

    def test_empty_string(self):
        self.assertEqual(0, count_vowels(""))

    def test_digits(self):
        self.assertEqual(0, count_vowels("123 бвгд"))

    def test_ukrainian_letters(self):
        self.assertEqual(4, count_vowels("АаЕе"))

    def test_wrong_type(self):
        with self.assertRaises(TypeError):
            count_vowels(123)

    def test_divide(self):
        self.assertEqual(2, divide(10, 5))

    def test_divide_by_zero(self):
        with self.assertRaises(ZeroDivisionError):
            divide(10, 0)


class TestFigure(unittest.TestCase):

    @classmethod
    def setUpClass(cls):
        cls.tested_types = (
            "квадрат", "прямокутник", "трикутник"
        )

    def setUp(self):
        self.square = Figure("квадрат", 5)
        self.rectangle = Figure("прямокутник", 4, 2)
        self.triangle = Figure("трикутник", 3)

    def tearDown(self):
        self.square = None
        self.rectangle = None
        self.triangle = None

    @classmethod
    def tearDownClass(cls):
        cls.tested_types = ()

    def test_figure_types(self):
        figures = [
            (self.square, "квадрат"),
            (self.rectangle, "прямокутник"),
            (self.triangle, "трикутник")
        ]

        for figure, expected in figures:
            with self.subTest(figure=expected):
                self.assertEqual(
                    expected,
                    figure.get_figure_type()
                )

    def test_figure_perimeters(self):
        self.assertEqual(20, self.square.get_figure_length())
        self.assertEqual(12, self.rectangle.get_figure_length())
        self.assertEqual(9, self.triangle.get_figure_length())

    def test_square_angles(self):
        self.assertEqual(
            (90, 90, 90, 90),
            self.square.get_angles()
        )

    def test_rectangle_angles(self):
        self.assertEqual(
            (90, 90, 90, 90),
            self.rectangle.get_angles()
        )

    def test_triangle_angles(self):
        self.assertEqual(
            (60, 60, 60),
            self.triangle.get_angles()
        )

    def test_zero_and_negative_length(self):
        for length in (0, -2):
            with self.subTest(length=length):
                with self.assertRaises(ValueError):
                    Figure("квадрат", length)

    def test_unknown_figure(self):
        with self.assertRaises(ValueError):
            Figure("коло", 5)

    def test_rectangle_without_width(self):
        with self.assertRaises(ValueError):
            Figure("прямокутник", 5)


if __name__ == "__main__":
    unittest.main(verbosity=2)

# Загальне тестування та юніт-тести

**Виконав:** Братейко Маркіян Андрійович

## Мета роботи

Ознайомитися із загальним тестуванням програм, перевіркою даних та створенням юніт-тестів за допомогою бібліотеки unittest.

## Виконані завдання

1. Створено перевірку введення додатного числа.
2. Використано assert та ValueError.
3. Створено функцію підрахунку голосних українських літер.
4. Написано юніт-тести для звичайних і граничних значень.
5. Перевірено порожній рядок та рядок із цифрами.
6. Створено клас Figure.
7. Реалізовано методи get_figure_type(), get_figure_length() та get_angles().
8. Перевірено квадрат, прямокутник і трикутник.
9. Використано setUp(), tearDown(), setUpClass() та tearDownClass().
10. Використано subTest та unittest.mock.patch.

## Структура проєкту

- app.py — основний програмний код.
- test.py — автоматизовані тести.
- README.md — опис роботи.
- test_results.txt — результат тестування.

## Запуск програми

```bash
python app.py
```

## Запуск тестів

```bash
python test.py
```

Або:

```bash
python -m unittest -v
```

## Результат

Усі 19 тестів пройшли успішно.

Результат виконання: OK.

## Висновок

Під час виконання роботи було вивчено основи тестування програмного забезпечення. Створено функції перевірки даних, підрахунку голосних літер та клас геометричних фігур. Написано автоматизовані тести за допомогою unittest. Також використано subTest і mock.patch для перевірки різних сценаріїв роботи програми.

test_figure_types ... ok
test_figure_perimeters ... ok
test_square_angles ... ok
test_rectangle_angles ... ok
test_triangle_angles ... ok
test_zero_and_negative_length ... ok
test_unknown_figure ... ok
test_rectangle_without_width ... ok
test_count_vowels ... ok
test_empty_string ... ok
test_digits ... ok
test_ukrainian_letters ... ok
test_wrong_type ... ok
test_divide ... ok
test_divide_by_zero ... ok
test_positive_number ... ok
test_invalid_number ... ok
test_zero_and_negative ... ok
test_create_name ... ok

Ran 19 tests

OK

