
import 'dart:math';

class GeometricObject {
  String color;
  bool filled;

  GeometricObject({
    this.color = "white",
    this.filled = false,
  });

  @override
  String toString() {
    return "Color: $color, Filled: $filled";
  }
}

class Triangle extends GeometricObject {
  double side1;
  double side2;
  double side3;

  Triangle([
    this.side1 = 1.0,
    this.side2 = 1.0,
    this.side3 = 1.0,
  ]) : super();

  double getArea() {
    double s = (side1 + side2 + side3) / 2;

    return sqrt(
      s * (s - side1) * (s - side2) * (s - side3)
    );
  }

  double getPerimeter() {
    return side1 + side2 + side3;
  }

  @override
  String toString() {
    return "Triangle: side1 = $side1, side2 = $side2, side3 = $side3";
  }
}

class Rectangle extends GeometricObject {
  double height;
  double width;

  Rectangle({
    this.width = 1.0,
    this.height = 1.0,
    String color = "white",
    bool filled = false,
  }) : super(color: color, filled: filled);

  double getArea() {
    return width * height;
  }

  double getPerimeter() {
    return 2 * (width + height);
  }

  @override
  String toString() {
    return "Rectangle: height = $height, width = $width";
  }
}

void main() {
  Triangle t1 = Triangle();
  Triangle t2 = Triangle(3.0, 4.0, 5.0);

  print(t1);
  print("Area: ${t2.getArea()}");
  print("Perimeter: ${t2.getPerimeter()}");

  print("----------------");

  Rectangle r1 = Rectangle();
  Rectangle r2 = Rectangle(
    width: 5.0,
    height: 4.0,
    color: "Red",
    filled: true,
  );

  print(r1);
  print(r2);
  print("Area: ${r2.getArea()}");
  print("Perimeter: ${r2.getPerimeter()}");
  print("Color: ${r2.color}");
  print("Filled: ${r2.filled}");
}
