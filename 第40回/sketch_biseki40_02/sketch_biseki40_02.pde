float tm = 120.0;
int rn = 40;
int tn = 40;
float rs = 4*tm/rn;
float ts = 2*PI/tn;

float f(float r, float t) {
  return -0.15*r*r/tm*cos(2*t);
}

void setup() {
  size(1000, 1000, P3D);
}

boolean axis=true;
boolean xy = true;
boolean xyz = true;
boolean tanPlane = true;
boolean graph = true;
boolean rotation = true;
float rotationAngle=0;
boolean cameraAngle=true;

void keyPressed() {
  if (key=='a') {
    axis = !axis;
  }
  if (key=='g') {
    graph = !graph;
  }
  if (key=='r') {
    rotationAngle = frameCount * PI / 200;
    rotation = !rotation;
  }
  if (key=='c') {
    cameraAngle = !cameraAngle;
  }
}

void draw() {
  //print((frameCount * PI / 200)+":");
  background(255); // 背景を白に設定
  lights(); // 照明を追加
  pushMatrix();
  translate(width/2, height/2, 0); // キャンバスの中心に移動
  if (cameraAngle) {
    rotateX(-PI/6); // X軸回転
  } else {
    rotateX(-PI/2); // X軸回転
  }
  rotateY(frameCount * PI / 400); // Y軸回転
  if (axis) {
    stroke(255, 0, 0);//x軸
    fill(255, 0, 0);
    beginShape();
    vertex(-500, 2, 2);
    vertex(500, 2, 2);
    vertex(500, -2, 2);
    vertex(-500, -2, 2);
    endShape(CLOSE);
    beginShape();
    vertex(-500, -2, 2);
    vertex(500, -2, 2);
    vertex(500, -2, -2);
    vertex(-500, -2, -2);
    endShape(CLOSE);
    beginShape();
    vertex(-500, -2, -2);
    vertex(500, -2, -2);
    vertex(500, 2, -2);
    vertex(-500, 2, -2);
    endShape(CLOSE);
    beginShape();
    vertex(-500, 2, -2);
    vertex(500, 2, -2);
    vertex(500, -2, 2);
    vertex(-500, -2, 2);
    endShape(CLOSE);
    //ｙ軸
    stroke(0, 128, 0);
    fill(0, 128, 0);
    beginShape();
    vertex(2, 2, -500);
    vertex(2, 2, 500);
    vertex(-2, 2, 500);
    vertex(-2, 2, -500);
    endShape(CLOSE);
    beginShape();
    vertex(-2, 2, -500);
    vertex(-2, 2, 500);
    vertex(-2, -2, 500);
    vertex(-2, -2, -500);
    endShape(CLOSE);
    beginShape();
    vertex(-2, -2, -500);
    vertex(-2, -2, 500);
    vertex(2, -2, 500);
    vertex(2, -2, -500);
    endShape(CLOSE);
    beginShape();
    vertex(2, -2, -500);
    vertex(2, -2, 500);
    vertex(2, 2, 500);
    vertex(2, 2, -500);
    endShape(CLOSE);
    //ｚ軸
    stroke(0, 0, 0);
    fill(0, 0, 0);
    beginShape();
    vertex(2, -500, 2);
    vertex(2, 500, 2);
    vertex(-2, 500, 2);
    vertex(-2, -500, 2);
    endShape(CLOSE);
    beginShape();
    vertex(-2, -500, 2);
    vertex(-2, 500, 2);
    vertex(-2, 500, -2);
    vertex(-2, -500, -2);
    endShape(CLOSE);
    beginShape();
    vertex(-2, -500, -2);
    vertex(-2, 500, -2);
    vertex(2, 500, -2);
    vertex(2, -500, -2);
    endShape(CLOSE);
    beginShape();
    vertex(2, -500, -2);
    vertex(2, 500, -2);
    vertex(2, 500, 2);
    vertex(2, -500, 2);
    endShape(CLOSE);
  }
  if (xy) {
    pushMatrix();
    translate(2*tm, 0, 2*tm);
    stroke(0, 0, 255);
    fill(0, 0, 255);
    sphere(7);
    popMatrix();
  }
  if (tanPlane) {
    float oriX=tm, oriY=-2*tm, oriZ=tm;
    float fxX=tm/10, fxY=-2*tm/10, fxZ=0;
    float fyX=0, fyY=-2*tm/10, fyZ=tm/10;
    for (int i=-10; i<10; i++) {
      for (int j=-10; j<10; j++) {
        if ((i+j)%2==0) {
          stroke(0, 255, 255);
          fill(0, 255, 255, 50);
          beginShape();
          vertex(oriX+i*fxX+j*fyX, oriY+i*fxY+j*fyY, oriZ+i*fxZ+j*fyZ);
          vertex(oriX+(i+1)*fxX+j*fyX, oriY+(i+1)*fxY+j*fyY, oriZ+(i+1)*fxZ+j*fyZ);
          vertex(oriX+(i+1)*fxX+(j+1)*fyX, oriY+(i+1)*fxY+(j+1)*fyY, oriZ+(i+1)*fxZ+(j+1)*fyZ);
          vertex(oriX+i*fxX+(j+1)*fyX, oriY+i*fxY+(j+1)*fyY, oriZ+i*fxZ+(j+1)*fyZ);
          endShape(CLOSE);
        }
      }
    }
  }
  if (graph) {
    for (int ri=0; ri<rn; ri++) {
      float r0=rs*ri;
      float r1=rs*(ri+1);
      for (int ti=0; ti<tn; ti++) {
        if( (ri+ti)%2==0){
        float t0=ts*ti;
        float t1=ts*(ti+1);
        stroke(128);
        fill(255, 255, 255, 120);
        beginShape();
        vertex(r0*cos(t0), f(r0,t0), r0*sin(t0));
        vertex(r0*cos(t1), f(r0,t1), r0*sin(t1));
        vertex(r1*cos(t1), f(r1,t1), r1*sin(t1));
        vertex(r1*cos(t0), f(r1,t0), r1*sin(t0));
        endShape(CLOSE);
        }
      }
    }
  }
  popMatrix();
  //saveFrame("framesF/######.png");
  //if (frameCount==400){
  //  exit();
  //}
}
