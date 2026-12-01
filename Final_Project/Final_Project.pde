
import processing.sound.*;

SoundFile hallwayRun;
SoundFile jumpscareSound;
SoundFile flappyBird;
SoundFile hallwayMenu;
SoundFile ticTacToe;
SoundFile hotel;

TicTacToe ticTacToeC;

// menu variables
boolean menu = true;
boolean anomalyPlaying = false;
boolean flappyPlaying = false;
boolean ticTacToePlaying = false;

// hallways variables -------------------------------------------------------------------------------------------------------------------------------------------------------------------------
PImage realKnife;
PImage jumpscare;
PImage background;

PImage door;
PImage sidewaysDoor;
PImage evilDoor;

PImage rug;
PImage spikeRug;

PImage book;
PImage eyeBook;
PImage table;
PImage lamp;
PImage lampAnomaly;

PImage painting;
PImage shatteredPainting;

PImage eyes;
PImage hands;

PImage vent;

PImage blueDarkBloodHall;
PImage blueDoorBloodHall;
PImage greenDarkBloodHall;
PImage greenDoorBloodHall;
PImage purpleDarkBloodHall;
PImage purpleDoorBloodHall;

PImage blueDarkHall;
PImage blueDoorHall;
PImage greenDarkHall;
PImage greenDoorHall;
PImage greenStoolHall;
PImage purpleDoorHall;
PImage purpleDarkHall;
PImage redDarkHall;
PImage redDoorHall;


boolean hall1Evil;
boolean backgroundSecret;
boolean secretDone;
boolean knifeHave;

boolean anomalyStarting = false;
boolean anomalyStarting2 = false;

boolean correct;

int hall1Deco;
int evilHall1Deco;
int hall2Deco;
int evilHall2Deco;
int backgroundDeco;

int backgroundNumber;
int hall1Number;
int hall2Number;
int evilNumber;
int secretNumber;

int hallScore;

float totalTimerTime = 15000;
float timerTimeStart;
float timerCurrentTime;
float timerInterval = totalTimerTime;
boolean timerGoing;

int correctTimeStart;
int correctCurrentTime;
int correctInterval = 1000;

int dyingTimeStart;
int dyingCurrentTime;
int dyingInterval = 500;
boolean dying;
boolean deathClicked;

int jumpscareTimerTime = 3000;
int jumpscareTimerStart;
int jumpscareCurrentTime;
boolean jumpscared;

int ending;

// flappy bird variables ---------------------------------------------------------------------------------------------------------------------------------------------------------------------

PImage bird;
PImage pipe;

int birdScore;

int pipeSpeed = 3;
float downSpeed = 0;
float downAcceleration = 0.2f;

float birdY = 400;

int pipe1X = 700;
int pipe1DownY;

int pipe1Size = 200;
int pipe1Left;

int pipe2X = 1000;
int pipe2DownY;

int pipe2Size = int(random(100,425));
int pipe2Left;

int pipe3X = 1300;
int pipe3DownY;

int pipe3Size = int(random(100,425));
int pipe3Left;

int pipeGap = 75;
int pipeWidth = 100;

boolean moving;
boolean birdGameOver;

boolean birdScore1 = true;
boolean birdScore2 = true;
boolean birdScore3 = true;

//Tic Tac Toe variables -------------------------------------------------------------------------------------------------------------------------------------------------------------------




void setup()
{

  size(1400,800);
  
  jumpscareSound = new SoundFile(this, "jumpscare.wav");
  hallwayRun = new SoundFile(this, "hallwayRun.wav");
  flappyBird = new SoundFile(this, "flappyBird.wav");
  hallwayMenu = new SoundFile(this, "hallwayMenu.mp3");
  hotel = new SoundFile(this, "hotel.mp3");
  
  ticTacToeC = new TicTacToe(1);
  
  mainMenu();
  
  // hallways setup ---------------------------------------------------------------------------------------------------------------------------------------------------------------------
  
 realKnife = loadImage("realKnife.png");
 jumpscare = loadImage("jumpscare.png");
 background = loadImage("background.png");

 door = loadImage("door.png");
 sidewaysDoor = loadImage("sidewaysDoor.png");
 evilDoor = loadImage("evilDoor.png");

 rug = loadImage("rug.png");
 spikeRug = loadImage("spikeRug.png");

 book = loadImage("book.png");
 eyeBook = loadImage("eyeBook.png");
 table = loadImage("table.png");
 lamp = loadImage("lamp.png");
 lampAnomaly = loadImage("lampAnomaly.png");

 painting = loadImage("painting.png");
 shatteredPainting = loadImage("shatteredPainting.png");

 eyes = loadImage("eyes.png");
 hands = loadImage("hands.png");

 vent = loadImage("vent.png");

 blueDarkBloodHall = loadImage("blueDarkBloodHall.png");
 blueDoorBloodHall = loadImage("blueDoorBloodHall.png");
 greenDarkBloodHall = loadImage("greenDarkBloodHall.png");
 greenDoorBloodHall = loadImage("greenDoorBloodHall.png");
 purpleDarkBloodHall = loadImage("purpleDarkBloodHall.png");
 purpleDoorBloodHall = loadImage("purpleDoorBloodHall.png");

 blueDarkHall = loadImage("blueDarkHall.png");
 blueDoorHall = loadImage("blueDoorHall.png");
 greenDarkHall = loadImage("greenDarkHall.png");
 greenDoorHall = loadImage("greenDoorHall.png");
 greenStoolHall = loadImage("greenStoolHall.png");
 purpleDoorHall = loadImage("purpleDoorHall.png");
 purpleDarkHall = loadImage("purpleDarkHall.png");
 redDarkHall = loadImage("redDarkHall.png");
 redDoorHall = loadImage("redDoorHall.png");
 
 // flappy bird setup ----------------------------------------------------------------------------------------------------------------------------------------------------------------------
 bird = loadImage("bird.png");
 pipe = loadImage("pipe.png");
 
 
}

void draw()
{
  // hallways draw ---------------------------------------------------------------------------------------------------------------------------------------------------------------------------
  if(anomalyStarting)
  {
    if(!hallwayMenu.isPlaying())
    {
      hallwayMenu.play();
    }
  }else{
    hallwayMenu.stop();
  }
  
  if(correct)
  {
    correctCurrentTime = millis();
    if(correctCurrentTime - correctInterval >= correctTimeStart)
    {
      correct = false;
      nextRoom();
    }
    
  }
  if(jumpscared)
    {
      jumpscareCurrentTime = millis();
      if(jumpscareCurrentTime - jumpscareTimerTime >= jumpscareTimerStart)
      {
        endingOne();
        jumpscared = false;
      }
    }
  if(dying)
  {
    dyingCurrentTime = millis();
    if(dyingCurrentTime - dyingInterval >= dyingTimeStart)
    {
      dying = false;
      secretEnding1();
    }
  }
  if(timerGoing)
  {
    fill(0);
    noStroke();
    rect(618,50,160,75);
    textSize(50);
    fill(#FFFFFF);
    text((totalTimerTime - (timerCurrentTime-timerTimeStart))/1000,618,100);
    timerCurrentTime = millis();
    if(knifeHave && totalTimerTime - timerCurrentTime+timerTimeStart <= 0)
      {
        dying = true;
        dyingTimeStart = millis();
        secretClick();
      }else if(totalTimerTime - timerCurrentTime+timerTimeStart <= 0 && dying == false)
    {
      endingTwo();
      timerGoing = false;
    }
  }
  
  // flappy bird draw ----------------------------------------------------------------------------------------------------------------------------------------------------------------------
  if(flappyPlaying)
  {
    if(!flappyBird.isPlaying())
    {
      flappyBird.play();
    }
  if(moving)
  {
    downSpeed += downAcceleration;
    birdY += downSpeed;
  }
  
  if(pipe1X <= 300)
  {
    pipeReturn(1);
  }
  if(pipe2X <= 300)
  {
    pipeReturn(2);
  }
  if(pipe3X <= 300)
  {
    pipeReturn(3);
  }
  stroke(1);
  pipe1DownY = 200 + pipe1Size + pipeGap;
  pipe1Left = 700-pipe1DownY;
  fill(#94f3de);
  noStroke();
  rect(400,98,600,602);
  
  fill(#94f3de);
  rotate(PI);
  image(pipe,-pipe1X-pipeWidth,-100-pipe1Size,pipeWidth,pipe1Size);
  rotate(PI);
  image(pipe,pipe1X,pipe1DownY,pipeWidth,pipe1Left);
  pipe2DownY = 200 + pipe2Size + pipeGap;
  pipe2Left = 700-pipe2DownY;
  noStroke();
  
  rect(pipe1X,101,11,pipe1Size-pipe1Size/3.4);
  rect(pipe1X+89,101,11,pipe1Size-pipe1Size/3.4);
  
  rect(pipe1X,pipe1DownY+pipe1Left/3.4,11,pipe1Left-pipe1Left/3.4);
  rect(pipe1X+89,pipe1DownY+pipe1Left/3.4,11,pipe1Left,pipe1Left/3.4);

  rotate(PI);
  image(pipe,-pipe2X-pipeWidth,-100-pipe2Size,pipeWidth,pipe2Size);
  rotate(PI);
  image(pipe,pipe2X,pipe2DownY,pipeWidth,pipe2Left);
  pipe3DownY = 200 + pipe3Size + pipeGap;
  pipe3Left = 700-pipe3DownY;
  
  rect(pipe2X,101,11,pipe2Size-pipe2Size/3.4);
  rect(pipe2X+89,101,11,pipe2Size-pipe2Size/3.4);
  
  rect(pipe2X,pipe2DownY+pipe2Left/3.4,11,pipe2Left-pipe2Left/3.4);
  rect(pipe2X+89,pipe2DownY+pipe2Left/3.4,11,pipe2Left,pipe2Left/3.4);
  
  rotate(PI);
  image(pipe,-pipe3X-pipeWidth,-100-pipe3Size,pipeWidth,pipe3Size);
  rotate(PI);
  image(pipe,pipe3X,pipe3DownY,pipeWidth,pipe3Left);
  
  rect(pipe3X,101,11,pipe3Size-pipe3Size/3.4);
  rect(pipe3X+89,101,11,pipe3Size-pipe3Size/3.4);
  
  rect(pipe3X,pipe3DownY+pipe3Left/3.4,11,pipe3Left-pipe3Left/3.4);
  rect(pipe3X+89,pipe3DownY+pipe3Left/3.4,11,pipe3Left,pipe3Left/3.4);
  
  if(moving)
  {
    pipe1X -= pipeSpeed;
    pipe2X -= pipeSpeed;
    pipe3X -= pipeSpeed;
  }
  
  fill(#FFFF00);
  image(bird,700,birdY,70,60);
  
  if(pipe1DownY <= birdY +50 && pipe1X <= 750 && 700 <= pipe1X + pipeWidth)
  {
    birdDie();
  }
  if(pipe1Size + 150 >= birdY + 50 && pipe1X <= 750 && 700 <= pipe1X + pipeWidth)
  {
    birdDie();
  }
  if(pipe2DownY <= birdY + 50 && pipe2X <= 750 && 700 <= pipe2X + pipeWidth)
  {
    birdDie();
  }
  if(pipe2Size + 150>= birdY + 50 && pipe2X <= 750 && 700 <= pipe2X + pipeWidth)
  {
    birdDie();
  }
  if(pipe3DownY <= birdY + 50 && pipe3X <= 750 && 700 <= pipe3X + pipeWidth)
  {
    birdDie();
  }
  if(pipe3Size + 150>= birdY + 50 && pipe3X <= 750 && 700 <= pipe3X + pipeWidth)
  {
    birdDie();
  }
  if(birdY >= 650)
  {
    birdDie();
  }
  if(birdY <= 100)
  {
    birdDie();
  }
  
  fill(#94f3de);
  noStroke();
  rect(0,0,1400,98);
  rect(0,0,400,800);
  rect(1000,0,400,800);
  fill(#f3c87e);
  rect(0,700,1400,100);
  noFill();
  strokeWeight(3);
  stroke(0);
  rect(400,98,600,602);
  if(!moving && !birdGameOver)
  {
    fill(0);
    textSize(50);
    text("Click to start",600,750);
  }
  if(birdGameOver)
  {
    textSize(50);
  fill(0);
  text("Press R to reset", 600, 750);
  }
  if(birdScore1 && pipe1X <= 650)
  {
    birdScore ++;
    birdScore1 = false;

  }
  if(birdScore2 && pipe2X <= 650)
  {
    birdScore ++;
    birdScore2 = false;

  }
  if(birdScore3 && pipe3X <= 650)
  {
    birdScore ++;
    birdScore3 = false;

  }
  fill(0);
  text("score = " + birdScore, 100,50);
  text("Press M for the menu", 500, 70);
  }
  if(ticTacToePlaying)
  {
    if(!hotel.isPlaying())
    {
      hotel.play();
    }
  }
  
}

void mousePressed()
{
  
  if(menu)
  {
    if(mouseX >= 200 && mouseX <= 600 && mouseY <= 300 && mouseY >= 100)
    {
      anomalyStartScreen();
      menu = false;
      anomalyStarting = true;
    }
    if(mouseX >= 200 && mouseX <= 600 && mouseY >= 450 && mouseY <= 650)
    {
      flappyPlaying = true;
      menu = false;
    }
    if(mouseX >= 800 && mouseX <= 1200 && mouseY <= 300 && mouseY >= 100)
    {
      if(mouseX >= 800 && mouseX <= 933)
      {
        ticTacToeC = new TicTacToe(1);
      }else if(mouseX >= 933 && mouseX <= 1066){
        ticTacToeC = new TicTacToe(2);
      }else{
        ticTacToeC = new TicTacToe(3);
      }
      menu = false;
      ticTacToePlaying = true;
       ticTacToeC.isXTurn = true;

      background(0);
      rectMode(CENTER);
      ticTacToeC.beginning = true;
      ticTacToeC.startScreen();
    }
    
    // hallways mouse pressed --------------------------------------------------------------------------------------------------------------------------------------------------------------
  }else if(dying)
  {
    dying = false;
    secretEnding2();
  }else if(anomalyStarting)
  {
    anomalyStartScreen2();
    anomalyStarting = false;
    anomalyStarting2 = true;
  }else if(anomalyStarting2)
  {
    anomalyStarting2 = false;
    hallwayRun.play();
    nextRoom();
  }else if (backgroundSecret && mouseX <= 150 && mouseX >= 50 && mouseY <= 800 && mouseY >= 700)  {
    
      knifeHave = true;
      image(background,0,0);
      
      if(evilNumber == 0)
      {
        drawHall1(evilHall1Deco,hall1Evil);
      }else{
        drawHall1(hall1Deco,hall1Evil);
      }
      fill(#000000);
      noStroke();
      rect(960,650,300,75); 
      rect(185,650,265,75); 
      textSize(50);
      fill(#FFFFFF);
      text("Choose left", 200, 700);
      text("Choose right", 975, 700);
      noFill();
      strokeWeight(10);
      stroke(#FFFFFF);
      rect(960,650,300,75);
      rect(185,650,265,75);
    
  }else if(!correct && anomalyPlaying){
    if(mouseX <= 485 && mouseX >= 185 && mouseY <= 725 && mouseY >= 650)
    {
      timerGoing = false;
      choose(true);
    }
    if(mouseX <= 1225 && mouseX >= 960 && mouseY <= 725 && mouseY >= 650)
    {
      timerGoing = false;
      choose(false);
    }
  }
  // flappy bird mouse pressed ------------------------------------------------------------------------------------------------------------------------------------------------------------
  else if(!moving && !birdGameOver && !menu)
  {
    moving = true;
  }
  
  // tic tac toe mouse pressed -------------------------------------------------------------------------------------------------------------------------------------------------------------
  ticTacToeC.TicTacToeMousePressed();
  downSpeed = -4.5;
}

void keyPressed()
{
  if(key == 'm')
  {
    
    hallwayRun.stop();
    jumpscareSound.stop();
    flappyBird.stop();
    hallwayMenu.stop();
    hotel.stop();
    rectMode(CORNER);
  }
  // hallways key pressed -------------------------------------------------------------------------------------------------------------------------------------------------------------------
  if(!anomalyPlaying && !menu && !flappyPlaying && !ticTacToePlaying)
  {
    if(key == 'r')
    {
      anomalyStarting = true;
      anomalyPlaying = true;
      anomalyStarting2 = false;
      secretDone = false;
      knifeHave = false;
      totalTimerTime = 15000;
      anomalyStartScreen();
    }
  }
  if(key == 'm' && !birdGameOver && !menu && !anomalyPlaying)
  {
    birdGameOver = false;
    birdY = 400;
    pipe1Size = 200;
    pipe1X = 700;
    pipe2X = 1000;
    pipe3X = 1300;
    birdScore = 0;
    mainMenu();
  }else if(key == 'm')
  {
    mainMenu();
  }
  // flappy bird key pressed ----------------------------------------------------------------------------------------------------------------------------------------------------------
  if(birdGameOver && key == 'r' && !menu && !anomalyPlaying)
  {
    birdGameOver = false;
    birdY = 400;
    pipe1Size = 200;
    pipe1X = 700;
    pipe2X = 1000;
    pipe3X = 1300;
    birdScore = 0;
  }
  
  ticTacToeC.TicTacToeKeyPressed();
  
}

// menu function -------------------------------------------------------------------------------------------------------------------------------------------------------------------

void mainMenu()
{
  menu = true;
  anomalyPlaying = false;
  secretDone = false;
  anomalyStarting = false;
  anomalyStarting2 = false;
  timerGoing = false;
  dying = false;
  deathClicked = false;
  knifeHave = false;
  jumpscared = false;
  flappyPlaying = false;
  moving = false;
  birdScore1 = true;
  birdScore2 = true;
  birdScore3 = true;
  birdGameOver = false;
  ticTacToePlaying = false;
  
  strokeWeight(1);
  stroke(0);
  fill(#579CFA);
  rect(0,0,1400,800);
  strokeWeight(5);
  fill(0);
  stroke(0);
  rect(200,100,400,200);
  rect(800,100,400,200);
  stroke(0);
  fill(#FFFFFF);
  rect(200,450,400,200);
  rect(800,450,400,200);
  fill(#FF0000);
  textSize(75);
  text("Hallways", 255,225);
  fill(0);
  text("Flappy Bird",220,575);
  fill(#FFFFFF);
  textSize(50);
  text("Tic Tac Toe", 875,170);
  stroke(#FFFFFF);
  line(800,200,1200,200);
  line(933,200,933,300);
  line(1066,200,1066,300);
  text("easy",820,260);
  text("med",953,260);
  text("hard",1086,260);
  textSize(75);
  fill(0);
  text("Eli's Game Collection", 380,400);
  textSize(60);
  text("Coming Soon!", 820,565);
  
}

// hallways functions ------------------------------------------------------------------------------------------------------------------------------------------------------------------------

void anomalyStartScreen()
{
    totalTimerTime = 15000;
    background(0);
    textSize(100);
    fill(#FF4040);
    text("Hallways", 500, 350);
    textSize (75);
    text("Click to start", 493, 500);
    hallScore = 0;
}

void anomalyStartScreen2()
{
  background(0);
  textSize(100);
  text("It's chasing you", 350, 350);
  textSize(75);
  text("Click to run", 493, 500);
  anomalyPlaying = true;
}

void choose(boolean left)
{
  if(left)
  {
    if(hall1Evil)
    {
      if(knifeHave)
      {
        dying = true;
        dyingTimeStart = millis();
        secretClick();
      }else{
        jumpscareTimerStart = millis();
        image(jumpscare,0,0,1400,800);
        jumpscared = true;
        hallwayRun.stop();
        jumpscareSound.play();
      }
    }else{
      hallScore ++;
      if(hallScore == 10)
      {
        endingThree();
      }else{
        correct();
      }
    }
  }else{
    if(!hall1Evil)
    {
      if(knifeHave)
      {
        dying = true;
        dyingTimeStart = millis();
        secretClick();
      }else{
        jumpscareTimerStart = millis();
        image(jumpscare,0,0,1400,800);
        jumpscared = true;
        hallwayRun.stop();
        jumpscareSound.play();
      }
    }else{
      hallScore ++;
      if(hallScore == 10)
      {
        endingThree();
      }else{
        correct();
      }
    }
  }
}

void correct()
{
  background(0);
  correctTimeStart = millis();
  correct = true;
  fill(#FFFFFF);
  textSize(200);
  text("Correct", 400, 400);
  totalTimerTime -= 1000;
}

void nextRoom()
{
  background(0);
  fill(#FFFFFF);
  rect(100,50,500,550);
  rect(800,50,500,550);
  secretNumber = int(random(25));
  if(secretNumber == 24 && !secretDone)
  {
    backgroundSecret = true;
    secretDone = true;
  }else{
    backgroundSecret = false;
  }
    drawBackground(backgroundSecret);
    evilNumber = int(random(2));
    if(evilNumber == 0)
    {
      hall1Evil = true;
      evilHall1Deco = int(random(34));
      drawHall1(evilHall1Deco,hall1Evil);
      hall2Deco = int(random(18));
      drawHall2(hall2Deco,!hall1Evil);
    }else{
      hall1Evil = false;
      hall1Deco = int(random(18));
      drawHall1(hall1Deco, hall1Evil);
      evilHall2Deco = int(random(34));
      drawHall2(evilHall2Deco,!hall1Evil);
    }
    fill(#000000);
    noStroke();
    rect(960,650,300,75); 
    rect(185,650,265,75); 
    textSize(50);
    fill(#FFFFFF);
    text("Choose left", 200, 700);
    text("Choose right", 975, 700);
    noFill();
    strokeWeight(10);
    stroke(#FFFFFF);
    rect(960,650,300,75);
    rect(185,650,265,75);
    timerGoing = true;
    timerTimeStart = millis();
}

void drawBackground(boolean isSecret)
{
  image(background,0,0);
  image(background,700,0);
  if(isSecret)
  {
    image(realKnife,50,700,100,100);
  }
}

void drawHall1(int scenario, boolean isEvil)
{
  if(!isEvil)
  {
    switch(scenario)
    {
      case 0:
      image(blueDarkHall,100,100);
      image(rug,220,500);
      image(vent,485,200);
      image(painting,150,300);
      image(table,240,430,100,100);
      image(book,265,415);
      break;
      case 1:
      image(blueDarkHall,100,100);
      image(rug,220,500);
      image(vent,485,200);
      image(table,240,430,100,100);
      image(painting,150,300);
      break;
      case 2:
      image(blueDarkHall,100,100);
      image(table,240,430,100,100);
      image(lamp,255,360,60,94);
      image(vent,485,200);
      image(painting,150,300);
      break;
      case 3:
      image(blueDoorHall,100,100);
      imageMode(CENTER);
      image(door,300,395);
      imageMode(CORNER);
      image(rug,220,500);
      image(table,360,430,100,100);
      image(book,385,415);
      image(vent,485,200);  
      break;
      case 4:
      image(blueDoorHall,100,100);
      imageMode(CENTER);
      image(door,400,395);
      imageMode(CORNER);
      image(rug,220,500);
      image(painting,150,300);
      image(table,240,430,100,100);
      image(lamp,255,360,60,94);
      break;
      case 5:
      image(blueDoorHall,100,100);
      imageMode(CENTER);
      image(door,350,395);
      imageMode(CORNER);
      image(rug,220,500);
      image(painting,150,300);
      image(vent,485,200);
      break;
      case 6:
      image(greenDarkHall,100,100);
      image(rug,220,500);
      image(vent,485,200);
      image(painting,150,300);
      image(table,240,430,100,100);
      image(book,265,415);
      break;
      case 7:
      image(greenDarkHall,100,100);
      image(rug,220,500);
      image(vent,485,200);
      image(table,240,430,100,100);
      break;
      case 8:
      image(greenStoolHall,100,100);
      image(table,240,430,100,100);
      image(lamp,255,360,60,94);
      break;
      case 9:
      image(greenDoorHall,100,100);
      imageMode(CENTER);
      image(door,400,395);
      imageMode(CORNER);
      image(rug,220,500);
      image(table,240,430,100,100);
      image(book,265,415);
      break;
      case 10:
      image(greenDoorHall,100,100);
      imageMode(CENTER);
      image(door,400,395);
      imageMode(CORNER);
      image(rug,220,500);
      image(painting,150,300);
      image(table,240,430,100,100);
      image(book,265,415);
      break;
      case 11:
      image(greenDoorHall,100,100);
      imageMode(CENTER);
      image(door,400,395);
      imageMode(CORNER);
      image(rug,220,500);
      image(painting,150,300);
      image(vent,485,200);
      break;
      case 12:
      image(purpleDarkHall,100,100);
      image(rug,220,500);
      image(painting,150,300);
      image(table,240,430,100,100);
      image(book,265,415);
      break;
      case 13:
      image(purpleDarkHall,100,100);
      image(rug,220,500);
      image(vent,485,200);
      image(table,240,430,100,100);
      image(lamp,255,360,60,94);
      break;
      case 14:
      image(purpleDarkHall,100,100);
      image(rug,220,500);
      image(table,240,430,100,100);
      image(lamp,255,360,60,94);
      image(vent,485,200);
      break;
      case 15:
      image(purpleDoorHall,100,100);
      imageMode(CENTER);
      image(door,300,395);
      imageMode(CORNER);
      image(rug,220,500);
      image(table,360,430,100,100);
      image(book,385,415);
      break;
      case 16:
      image(purpleDoorHall,100,100);
      imageMode(CENTER);
      image(door,350,395);
      imageMode(CORNER);
      image(rug,220,500);
      image(painting,150,300);
      image(vent,485,200);
      break;
      case 17:
      image(purpleDoorHall,100,100);
      imageMode(CENTER);
      image(door,400,395);
      imageMode(CORNER);
      image(rug,220,500);
      image(table,240,430,100,100);
      image(book,265,415);
      image(painting,150,300);
      image(vent,485,200);
      break;
      default:
      fill(#FFFFFF);
      rect(100,100,500,550);
    }
  }
  if(isEvil)
  {
    switch(scenario)
    {
      case 0:
      image(redDarkHall,100,100);
      rotate(-PI/2);
      image(hands,-360, 440, 40, 60);
      rotate(PI);
      image(hands,360,-180, 40, 60);
      rotate(-PI/2);
      image(rug,220,500);
      image(vent,485,200);
      image(table,240,430,100,100);
      break;
      case 1:
      image(redDarkHall,100,100);
      rotate(-PI/2);
      image(hands, -360, 440, 40, 60);
      image(hands, -480, 460, 60, 90);
      rotate(PI/2);
      image(hands, 300, 450, 120, 180);
      rotate(PI);      
      image(hands, -300,-300,60,90);
      rotate(PI);
      break;
      case 2:
      image(redDoorHall,100,100);
      imageMode(CENTER);
      image(door,300,395);
      imageMode(CORNER);
      image(rug,220,500);
      image(table,360,430,100,100);
      image(book,385,415);
      rotate(-PI/2);
      image(hands,-360,440,40,60);
      rotate(PI/2);
      break;
      case 3:
      image(redDoorHall,100,100);
      imageMode(CENTER);
      image(door,300,395);
      imageMode(CORNER);
      image(vent,485,200);
      image(table,360,430,100,100);
      image(book,385,415);
      rotate(PI);
      image(hands,-300,-250,40,60);
      rotate(PI/2);
      image(hands,-360,400,60,90);
      rotate(PI/2);
      break;
      case 4:
      image(blueDarkHall,100,100);
      image(eyes,400,395);
      image(rug,220,500);
      image(vent,485,200);
      image(painting,150,300);
      image(table,240,430,100,100);
      image(lamp,255,360,60,94);
      break;
      case 5:
      image(blueDarkHall,100,100);
      imageMode(CENTER);
      image(evilDoor,350,395);
      imageMode(CORNER);
      image(rug,220,500);
      image(painting,150,300);
      image(vent,485,200);
      break;
      case 6:
      image(blueDarkHall,100,100);
      image(shatteredPainting,150,300);
      image(rug,220,500);
      image(table,360,430,100,100);
      image(book,385,415);
      image(vent,485,200);
      break;
      case 7:
      image(blueDarkHall,100,100);
      image(table,240,430,100,100);
      image(eyeBook,265,410,50,45);
      image(vent,485,200);
      image(painting,150,300);
      break;
      case 8:
      image(blueDoorHall,100,100);
      imageMode(CENTER);
      rotate(-PI/2);
      image(door,-360,350);
      rotate(PI/2);
      imageMode(CORNER);
      image(rug,220,500);
      image(table,260,430,100,100);
      image(book,285,415);
      image(painting,150,300);      
      break;
      case 9:
      image(blueDoorHall,100,100);
      imageMode(CENTER);
      image(door,300,395);
      imageMode(CORNER);
      image(table,360,430,100,100);
      image(eyeBook,385,410,50,45);
      image(painting,150,300);
      image(vent,485,200);
      break;
      case 10:
      image(blueDoorHall,100,100);
      imageMode(CENTER);
      image(door,300,395);
      imageMode(CORNER);
      image(spikeRug,220,500);
      image(table,360,430,100,100);
      image(lamp,375,360,60,94);
      break;
      case 11:
      image(blueDoorHall,100,100);
      imageMode(CENTER);
      image(door,300,370);
      imageMode(CORNER);
      image(rug,220,500);
      image(table,360,430,100,100);
      image(book,385,415);
      image(vent,485,200);
      break;
      case 12:
      image(greenDarkHall,100,100);
      image(spikeRug,220,500);
      image(table,240,430,100,100);
      image(vent,485,200);
      image(painting,150,300);
      break;
      case 13:
      image(greenDarkHall,100,100);
      imageMode(CENTER);
      image(evilDoor,350,395);
      imageMode(CORNER);
      image(vent,485,200);
      image(painting,150,300);
      image(rug,220,500);
      break;
      case 14:
      image(greenDarkHall,100,100);
      image(eyes,330,360);
      image(rug,220,500);
      image(table,240,430,100,100);
      image(lamp,255,360,60,94);
      image(vent,485,200);
      image(painting,150,300);
      break;
      case 15:
      image(greenDarkHall,100,100);
      image(shatteredPainting,150,300);
      image(rug,220,500);
      image(table,360,430,100,100);
      image(lamp,375,360,60,94);
      break;
      case 16:
      image(greenDoorHall,100,100);
      imageMode(CENTER);
      rotate(-PI/2);
      image(door,-360,350);
      rotate(PI/2);
      imageMode(CORNER);
      image(rug,220,500);
      image(vent,485,200);
      image(painting,150,300);
      break;
      case 17:
      image(greenDoorHall,100,100);
      imageMode(CENTER);
      image(door,300,395);
      imageMode(CORNER);
      image(shatteredPainting,150,300);
      image(rug,220,500);
      image(table,360,430,100,100);
      image(book,385,415);
      break;
      case 18:
      image(greenDoorHall,100,100);
      imageMode(CENTER);
      image(door,300,395);
      imageMode(CORNER);
      image(table,360,430,100,100);
      image(lampAnomaly,375,360,60,94);
      image(painting,150,300);
      image(vent,485,200);
      break;
      case 19:
      image(greenDoorHall,100,100);
      imageMode(CENTER);
      image(door,300,395);
      imageMode(CORNER);
      image(spikeRug,220,500);
      image(table,360,430,100,100);
      image(painting,150,300);
      image(vent,485,200);
      break;
      case 20:
      image(purpleDarkHall,100,100);
      image(eyes, 400,395);
      image(table,240,430,100,100);
      image(lamp,255,360,60,94);
      image(painting,150,300);
      image(vent,485,200);
      break;
      case 21:
      image(purpleDarkHall,100,100);
      imageMode(CENTER);
      image(evilDoor,350,395);
      imageMode(CORNER);
      image(rug,220,500);
      image(painting,150,300);
      image(vent,485,200);
      break;
      case 22:
      image(purpleDarkHall,100,100);
      image(rug,220,500);
      image(table,240,430,100,100);
      image(lampAnomaly,255,360,60,94);
      image(vent,485,200);
      break;
      case 23:
      image(purpleDarkHall,100,100);
      image(shatteredPainting,150,300);
      image(rug,220,500);
      image(table,240,430,100,100);
      image(book,265,415);
      break;
      case 24:
      image(purpleDoorHall,100,100);
      imageMode(CENTER);
      rotate(-PI/2);
      image(door,-360,350);
      rotate(PI/2);
      imageMode(CORNER);
      image(painting,150,300);
      image(rug,220,500);
      image(table,360,430,100,100);
      image(lamp,375,360,60,94);
      break;
      case 25:
      image(purpleDoorHall,100,100);
      imageMode(CENTER);
      image(door,300,370);
      imageMode(CORNER);
      image(table,360,430,100,100);
      image(book,385,415);
      image(vent,485,200);
      break;
      case 26:
      image(purpleDoorHall,100,100);
      imageMode(CENTER);
      image(door,300,395);
      imageMode(CORNER);
      image(rug,220,500);
      image(table,360,430,100,100);
      image(lampAnomaly,375,360,60,94);
      image(vent,485,200);
      break;
      case 27:
      image(purpleDoorHall,100,100);
      imageMode(CENTER);
      image(door,300,395);
      imageMode(CORNER);
      image(table,360,430,100,100);
      image(eyeBook,385,410,50,45);
      image(painting,150,300);
      image(vent,485,200);
      break;
      case 28:
      image(blueDarkBloodHall,100,100);
      image(table,240,430,100,100);
      image(book,265,415);
      image(vent,485,200);
      image(painting,150,300);
      break;      
      case 29:
      image(blueDoorBloodHall,100,100);
      imageMode(CENTER);
      image(door,300,395);
      imageMode(CORNER);
      image(rug,220,500);
      image(table,360,430,100,100);
      image(painting,150,300);
      image(vent,485,200);
      break;
      case 30:     
      image(greenDarkBloodHall,100,100);
      image(vent,485,200);
      image(table,360,430,100,100);
      image(lamp,375,360,60,94);
      image(painting,150,300);
      break;
      case 31:
      image(greenDoorBloodHall,100,100);
      imageMode(CENTER);
      image(door,350,395);
      imageMode(CORNER);
      image(vent,485,200);
      image(rug,220,500);
      image(painting,150,300);
      break;     
      case 32:
      image(purpleDarkBloodHall,100,100);
      image(vent,485,200);
      image(rug,220,500);
      image(table,240,430,100,100);
      image(painting,150,300);
      break;      
      case 33:
      image(purpleDoorBloodHall,100,100);
      imageMode(CENTER);
      image(door,400,395);
      imageMode(CORNER);
      image(vent,485,200);
      image(rug,220,500);
      image(table,240,430,100,100);
      image(lamp,255,360,60,94);
      break;
    }
  }
}

void drawHall2(int scenario, boolean isEvil)
{
  if(isEvil)
  {
    switch(scenario)
    {
      case 0:
      image(redDarkHall,800,100);
      rotate(-PI/2);
      image(hands,-360, 1140, 40, 60);
      rotate(PI);
      image(hands,360,-880, 40, 60);
      rotate(-PI/2);
      image(rug,920,500);
      image(vent,1185,200);
      image(table,940,430,100,100);
      break;
      case 1:
      image(redDarkHall,800,100);
      rotate(-PI/2);
      image(hands, -360, 1140, 40, 60);
      image(hands, -480, 1160, 60, 90);
      rotate(PI/2);
      image(hands, 1000, 450, 120, 180);
      rotate(PI);      
      image(hands, -1000,-300,60,90);
      rotate(PI);
      break;
      case 2:
      image(redDoorHall,800,100);
      imageMode(CENTER);
      image(door,1000,395);
      imageMode(CORNER);
      image(rug,920,500);
      image(table,1060,430,100,100);
      image(book,1085,415);
      rotate(-PI/2);
      image(hands,-360,1140,40,60);
      rotate(PI/2);
      break;
      case 3:
      image(redDoorHall,800,100);
      imageMode(CENTER);
      image(door,1000,395);
      imageMode(CORNER);
      image(vent,1185,200);
      image(table,1060,430,100,100);
      image(book,1085,415);
      rotate(PI);
      image(hands,-1000,-250,40,60);
      rotate(PI/2);
      image(hands,-360,1100,60,90);
      rotate(PI/2);
      break;
      case 4:
      image(blueDarkHall,800,100);
      image(eyes,1100,395);
      image(rug,920,500);
      image(vent,1185,200);
      image(painting,850,300);
      image(table,940,430,100,100);
      image(lamp,955,360,60,94);
      break;
      case 5:
      image(blueDarkHall,800,100);
      imageMode(CENTER);
      image(evilDoor,1050,395);
      imageMode(CORNER);
      image(rug,920,500);
      image(painting,850,300);
      image(vent,1185,200);
      break;
      case 6:
      image(blueDarkHall,800,100);
      image(shatteredPainting,850,300);
      image(rug,920,500);
      image(table,1060,430,100,100);
      image(book,1085,415);
      image(vent,1185,200);
      break;
      case 7:
      image(blueDarkHall,800,100);
      image(table,940,430,100,100);
      image(eyeBook,965,410,50,45);
      image(vent,1185,200);
      image(painting,850,300);
      break;
      case 8:
      image(blueDoorHall,800,100);
      imageMode(CENTER);
      rotate(-PI/2);
      image(door,-360,1050);
      rotate(PI/2);
      imageMode(CORNER);
      image(rug,920,500);
      image(table,960,430,100,100);
      image(book,985,415);
      image(painting,850,300);      
      break;
      case 9:
      image(blueDoorHall,800,100);
      imageMode(CENTER);
      image(door,1000,395);
      imageMode(CORNER);
      image(table,1060,430,100,100);
      image(eyeBook,1085,410,50,45);
      image(painting,850,300);
      image(vent,1185,200);
      break;
      case 10:
      image(blueDoorHall,800,100);
      imageMode(CENTER);
      image(door,1000,395);
      imageMode(CORNER);
      image(spikeRug,920,500);
      image(table,1060,430,100,100);
      image(lamp,1075,360,60,94);
      break;
      case 11:
      image(blueDoorHall,800,100);
      imageMode(CENTER);
      image(door,1000,370);
      imageMode(CORNER);
      image(rug,920,500);
      image(table,1060,430,100,100);
      image(book,1085,415);
      image(vent,1185,200);
      break;
      case 12:
      image(greenDarkHall,800,100);
      image(spikeRug,920,500);
      image(table,940,430,100,100);
      image(vent,1185,200);
      image(painting,850,300);
      break;
      case 13:
      image(greenDarkHall,800,100);
      imageMode(CENTER);
      image(evilDoor,1050,395);
      imageMode(CORNER);
      image(vent,1185,200);
      image(painting,850,300);
      image(rug,920,500);
      break;
      case 14:
      image(greenDarkHall,800,100);
      image(eyes,1030,360);
      image(rug,920,500);
      image(table,940,430,100,100);
      image(lamp,955,360,60,94);
      image(vent,1185,200);
      image(painting,850,300);
      break;
      case 15:
      image(greenDarkHall,800,100);
      image(shatteredPainting,850,300);
      image(rug,920,500);
      image(table,1060,430,100,100);
      image(lamp,1075,360,60,94);
      break;
      case 16:
      image(greenDoorHall,800,100);
      imageMode(CENTER);
      rotate(-PI/2);
      image(door,-360,1050);
      rotate(PI/2);
      imageMode(CORNER);
      image(rug,920,500);
      image(vent,1185,200);
      image(painting,850,300);
      break;
      case 17:
      image(greenDoorHall,800,100);
      imageMode(CENTER);
      image(door,1000,395);
      imageMode(CORNER);
      image(shatteredPainting,850,300);
      image(rug,920,500);
      image(table,1060,430,100,100);
      image(book,1085,415);
      break;
      case 18:
      image(greenDoorHall,800,100);
      imageMode(CENTER);
      image(door,1000,395);
      imageMode(CORNER);
      image(table,1060,430,100,100);
      image(lampAnomaly,1075,360,60,94);
      image(painting,850,300);
      image(vent,1185,200);
      break;
      case 19:
      image(greenDoorHall,800,100);
      imageMode(CENTER);
      image(door,1000,395);
      imageMode(CORNER);
      image(spikeRug,920,500);
      image(table,1060,430,100,100);
      image(painting,850,300);
      image(vent,1185,200);
      break;
      case 20:
      image(purpleDarkHall,800,100);
      image(eyes, 1100,395);
      image(table,940,430,100,100);
      image(lamp,955,360,60,94);
      image(painting,850,300);
      image(vent,1185,200);
      break;
      case 21:
      image(purpleDarkHall,800,100);
      imageMode(CENTER);
      image(evilDoor,1050,395);
      imageMode(CORNER);
      image(rug,920,500);
      image(painting,850,300);
      image(vent,1185,200);
      break;
      case 22:
      image(purpleDarkHall,800,100);
      image(rug,920,500);
      image(table,940,430,100,100);
      image(lampAnomaly,955,360,60,94);
      image(vent,1185,200);
      break;
      case 23:
      image(purpleDarkHall,800,100);
      image(shatteredPainting,850,300);
      image(rug,920,500);
      image(table,940,430,100,100);
      image(book,965,415);
      break;
      case 24:
      image(purpleDoorHall,800,100);
      imageMode(CENTER);
      rotate(-PI/2);
      image(door,-360,1050);
      rotate(PI/2);
      imageMode(CORNER);
      image(painting,850,300);
      image(rug,920,500);
      image(table,1060,430,100,100);
      image(lamp,1075,360,60,94);
      break;
      case 25:
      image(purpleDoorHall,800,100);
      imageMode(CENTER);
      image(door,1000,370);
      imageMode(CORNER);
      image(table,1060,430,100,100);
      image(book,1085,415);
      image(vent,1185,200);
      break;
      case 26:
      image(purpleDoorHall,800,100);
      imageMode(CENTER);
      image(door,1000,395);
      imageMode(CORNER);
      image(rug,920,500);
      image(table,1060,430,100,100);
      image(lampAnomaly,1075,360,60,94);
      image(vent,1185,200);
      break;
      case 27:
      image(purpleDoorHall,800,100);
      imageMode(CENTER);
      image(door,1000,395);
      imageMode(CORNER);
      image(table,1060,430,100,100);
      image(eyeBook,1085,410,50,45);
      image(painting,850,300);
      image(vent,1185,200);
      break;
      case 28:
      image(blueDarkBloodHall,800,100);
      image(table,940,430,100,100);
      image(book,965,415);
      image(vent,1185,200);
      image(painting,850,300);
      break;      
      case 29:
      image(blueDoorBloodHall,800,100);
      imageMode(CENTER);
      image(door,1000,395);
      imageMode(CORNER);
      image(rug,920,500);
      image(table,1060,430,100,100);
      image(painting,850,300);
      image(vent,1185,200);
      break;
      case 30:     
      image(greenDarkBloodHall,800,100);
      image(vent,1185,200);
      image(table,1060,430,100,100);
      image(lamp,1075,360,60,94);
      image(painting,850,300);
      break;
      case 31:
      image(greenDoorBloodHall,800,100);
      imageMode(CENTER);
      image(door,1050,395);
      imageMode(CORNER);
      image(vent,1185,200);
      image(rug,920,500);
      image(painting,850,300);
      break;     
      case 32:
      image(purpleDarkBloodHall,800,100);
      image(vent,1185,200);
      image(rug,920,500);
      image(table,940,430,100,100);
      image(painting,850,300);
      break;      
      case 33:
      image(purpleDoorBloodHall,800,100);
      imageMode(CENTER);
      image(door,1100,395);
      imageMode(CORNER);
      image(vent,1185,200);
      image(rug,920,500);
      image(table,940,430,100,100);
      image(lamp,955,360,60,94);
      break;
    }
  }else{
    switch(scenario)
    {
      case 0:
      image(blueDarkHall,800,100);
      image(rug,920,500);
      image(vent,1185,200);
      image(painting,850,300);
      image(table,1040,430,100,100);
      image(book,1065,415);
      break;
      case 1:
      image(blueDarkHall,800,100);
      image(rug,920,500);
      image(vent,1185,200);
      image(table,940,430,100,100);
      break;
      case 2:
      image(blueDarkHall,800,100);
      image(rug,920,500);
      image(table,940,430,100,100);
      image(lamp,955,360,60,94);
      image(vent,1185,200);
      image(painting,850,300);
      break;
      case 3:
      image(blueDoorHall,800,100);
      imageMode(CENTER);
      image(door,1000,395);
      imageMode(CORNER);
      image(rug,920,500);
      image(table,1060,430,100,100);
      image(book,1085,415);
      image(vent,1185,200);  
      break;
      case 4:
      image(blueDoorHall,800,100);
      imageMode(CENTER);
      image(door,1100,395);
      imageMode(CORNER);
      image(rug,920,500);
      image(painting,850,300);
      image(table,940,430,100,100);
      image(lamp,955,360,60,94);
      break;
      case 5:
      image(blueDoorHall,800,100);
      imageMode(CENTER);
      image(door,1050,395);
      imageMode(CORNER);
      image(rug,920,500);
      image(painting,850,300);
      image(vent,1185,200);
      break;
      case 6:
      image(greenDarkHall,800,100);
      image(rug,920,500);
      image(vent,1185,200);
      image(painting,850,300);
      image(table,940,430,100,100);
      image(book,965,415);
      break;
      case 7:
      image(greenDarkHall,800,100);
      image(rug,920,500);
      image(vent,1185,200);
      image(table,940,430,100,100);
      break;
      case 8:
      image(greenStoolHall,800,100);
      image(table,940,430,100,100);
      image(lamp,955,360,60,94);
      break;
      case 9:
      image(greenDoorHall,800,100);
      imageMode(CENTER);
      image(door,1100,395);
      imageMode(CORNER);
      image(rug,920,500);
      image(table,940,430,100,100);
      image(book,965,415);
      break;
      case 10:
      image(greenDoorHall,800,100);
      imageMode(CENTER);
      image(door,1100,395);
      imageMode(CORNER);
      image(rug,920,500);
      image(painting,850,300);
      image(table,940,430,100,100);
      image(book,965,415);
      break;
      case 11:
      image(greenDoorHall,800,100);
      imageMode(CENTER);
      image(door,1100,395);
      imageMode(CORNER);
      image(rug,920,500);
      image(painting,850,300);
      image(vent,1185,200);
      break;
      case 12:
      image(purpleDarkHall,800,100);
      image(rug,920,500);
      image(painting,850,300);
      image(table,940,430,100,100);
      image(book,965,415);
      break;
      case 13:
      image(purpleDarkHall,800,100);
      image(rug,920,500);
      image(vent,1185,200);
      image(table,940,430,100,100);
      break;
      case 14:
      image(purpleDarkHall,800,100);
      image(table,940,430,100,100);
      image(lamp,955,360,60,94);
      image(vent,1185,200);
      break;
      case 15:
      image(purpleDoorHall,800,100);
      imageMode(CENTER);
      image(door,1000,395);
      imageMode(CORNER);
      image(rug,920,500);
      image(table,1060,430,100,100);
      image(book,1085,415);
      break;
      case 16:
      image(purpleDoorHall,800,100);
      imageMode(CENTER);
      image(door,1050,395);
      imageMode(CORNER);
      image(rug,920,500);
      image(painting,850,300);
      image(vent,1185,200);
      break;
      case 17:
      image(purpleDoorHall,800,100);
      imageMode(CENTER);
      image(door,1100,395);
      imageMode(CORNER);
      image(rug,920,500);
      image(table,940,430,100,100);
      image(book,965,415);
      image(painting,850,300);
      image(vent,1185,200);
      break;
      default:
      fill(#FFFFFF);
      rect(100,100,500,550);
    }
  }
}

void secretClick()
{
  background(#FF0000);
  fill(0);
  textSize(200);
  text("CLICK", 300,300);
}

void endingOne()
{
  hallwayRun.stop();
  anomalyPlaying = false;
  background(#FF0000);
  fill(#000000);
  textSize(100);
  text("You died", 510, 300);
  textSize(50);
  text("Press R to try again", 495, 400);
  text("Press M for the menu", 495, 500);
}

void endingTwo()
{
  hallwayRun.stop();
  anomalyPlaying = false;
  background(#FF0000);
  fill(#000000);
  textSize(100);
  text("Too slow", 510, 300);
  textSize(50);
  text("Press R to try again", 495, 400);
  text("Press M for the menu", 495, 500);
}

void endingThree()
{
  hallwayRun.stop();
  anomalyPlaying = false;
  background(0);
  textSize(75);
  fill(#FFFFFF);
  text("you escaped,", 300, 300);
  textSize(100);
  fill(#FF0000);
  text("but so did it", 250, 400);
  textSize(50);
  text("Press R to try again", 495, 500);
  text("Press M for the menu", 495, 550);
}

void secretEnding1()
{
  hallwayRun.stop();
  background(#FF0000);
  fill(0);
  textSize(100);
  text("the knife wasn't enough", 200, 350);
  textSize(50);
  text("Press R to try again", 495, 400);
  text("Press M for the menu", 495, 500);
  anomalyPlaying = false;
}

void secretEnding2()
{
  hallwayRun.stop();
  background(0);
  fill(#FF0000);
  textSize(200);
  text("it's dead", 300, 300);
  textSize(50);
  text("Press R to try again", 495, 400);
  text("Press M for the menu", 495, 500);
  anomalyPlaying = false;
  timerGoing = false;
}

// flappy bird functions --------------------------------------------------------------------------------------------------------------------------------------------------------------------

void pipeReturn(int n)
{
  if(n == 1)
  {
    pipe1X = 1200;
    pipe1Size = int(random(100,425));
    birdScore1 = true;
  }else if(n == 2)
  {
    pipe2X = 1200;
    pipe2Size = int(random(100,425));
    birdScore2 = true;
  }else if(n==3)
  {
    pipe3X = 1200;
    pipe3Size = int(random(100,425));
    birdScore3 = true;
  }
}

void birdDie()
{
  moving = false;
  birdGameOver = true;
  
}
