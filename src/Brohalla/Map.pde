// Roman suprise

class Map {
//Member variables
int x,y,w,h;
color c1;
PImage bgImage;
       

//Constructor
Map() {
x = 50;
y = 50;
w = 50;
h = 50;
c1 = color(244,55,77);
bgImage = loadImage("Map.png");

}
//Member Methods
void display () {
// to do :add image and remove rect
image(bgImage,x,y);
fill(c1);
rect(x,y,w,h);

}



}
