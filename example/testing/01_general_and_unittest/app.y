
"""Практична робота: Загальне тестування та юніт-тести."""

VOWELS = set("аеєиіїоуюяАЕЄИІЇОУЮЯ")


def count_vowels(text: str) -> int:
    """Підраховує українські голосні літери."""
    if not isinstance(text, str):
        raise TypeError("Очікується рядок")

    return sum(1 for char in text if char in VOWELS)


def read_positive_number() -> int:
    """Зчитує додатне ціле число."""
    value = input("Введіть додатне ціле число: ")

    try:
        number = int(value)
    except ValueError as exc:
        raise ValueError("Потрібно ввести ціле число") from exc

    if number <= 0:
        raise ValueError("Число має бути більшим за нуль")

    return number


def divide(a: float, b: float) -> float:
    """Ділить два числа."""
    return a / b


def create_name(name: str) -> str:
    """Перевіряє правильність імені."""
    if not isinstance(name, str) or not name.strip():
        raise ValueError("Ім'я не може бути порожнім")

    return name.strip()


class Figure:
    """Клас геометричних фігур."""

    VALID_TYPES = {"квадрат", "прямокутник", "трикутник"}

    def __init__(self, figure_type, length, width=None):
        if figure_type not in self.VALID_TYPES:
            raise ValueError("Невідомий тип фігури")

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
        """Обчислює периметр фігури."""
        if self.figure_type == "квадрат":
            return 4 * self.length

        if self.figure_type == "прямокутник":
            return 2 * (self.length + self.width)

        return 3 * self.length

    def get_angles(self):
        """Повертає кути фігури."""
        if self.figure_type in ("квадрат", "прямокутник"):
            return (90, 90, 90, 90)

        return (60, 60, 60)


if __name__ == "__main__":
    print("Голосні:", count_vowels("Програмування"))

    square = Figure("квадрат", 5)
    print("Периметр квадрата:", square.get_figure_length())
    print("Кути квадрата:", square.get_angles())
