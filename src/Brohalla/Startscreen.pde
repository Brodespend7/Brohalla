class Startscreen {
//Member variables
int x,y,w,h;
color c1;
PImage stImage;
       

//Constructor
Startscreen() {
x = 50;
y = 50;
w = 50;
h = 50;
c1 = color(244,55,77);
stImage = loadImage("startscreen.png");

}
//Member Methods
void display () {
// to do :add image and remove rect
image(stImage,x,y);
fill(c1);
rect(x,y,w,h);

}



}
