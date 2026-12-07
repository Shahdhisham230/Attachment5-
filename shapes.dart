abstract class Shape {
  String color;

  Shape(this.color);

  double getArea();

  @override
  String toString() {
    return "Color: $color, Area: ${getArea()}";
  }
}

class Rectangle extends Shape {
  double length;
  double width;

  Rectangle(String color, this.length, this.width)
      : super(color);

  @override
  double getArea() {
    return length * width;
  }
}

class Triangle extends Shape {
  double baseLength;
  double height;

  Triangle(String color, this.baseLength, this.height)
      : super(color);

  @override
  double getArea() {
    return (baseLength * height) / 2;
  }
}

void main() {
  Rectangle r = Rectangle("Red", 5, 4);

  Triangle t = Triangle("Blue", 6, 3);

  print(r);
  print(t);
}