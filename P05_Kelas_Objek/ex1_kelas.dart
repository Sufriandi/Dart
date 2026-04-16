class Point {
int x = 0;
int y = 0;
}
void main(List<String> args) {
Point a;
a = Point();
a.x = 2;
a.y = 3;
print('Titik a terletak di koordinat (${a.x}, ${a.y})');
}