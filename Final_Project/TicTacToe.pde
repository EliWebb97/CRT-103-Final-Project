class TicTacToe
{
  boolean isXTurn = true;
boolean oneClaim = false;
boolean twoClaim = false;
boolean threeClaim = false;
boolean fourClaim = false;
boolean fiveClaim = false;
boolean sixClaim = false;
boolean sevenClaim = false;
boolean eightClaim = false;
boolean nineClaim = false;

boolean comp1 = false;
boolean comp2 = false;
boolean comp3 = false;
boolean comp4 = false;
boolean comp5 = false;
boolean comp6 = false;
boolean comp7 = false;
boolean comp8 = false;
boolean comp9 = false;

boolean player1 = false;
boolean player2 = false;
boolean player3 = false;
boolean player4 = false;
boolean player5 = false;
boolean player6 = false;
boolean player7 = false;
boolean player8 = false;
boolean player9 = false;

boolean playing = false;
boolean beginning = true;

boolean lose = false;
boolean tie = false;
boolean win = false;

boolean compIsX = true;

int turn = 0;
float scenario = 0;

int tDifficulty;

TicTacToe(int i)
{
  tDifficulty = i;
}


void TicTacToeDraw()
{
  
}

void TicTacToeMousePressed()
{
  if(playing){
  if(compIsX)
  {
  drawO();
  }else{
   drawX(); 
  }
  }
}

void TicTacToeKeyPressed()
{
  if(ticTacToePlaying)
  {
    if(key == '1' && beginning)
  {
    compIsX = false;
    beginning = false;
    reset();
    playing = true;
  }else if(key == '2' && beginning){
    compIsX = true;
    playing = true;
    beginning = false;
    reset();
    
  }
  if(key == 'r' && !beginning)
  {
    startScreen();
  }
  }
}


void startScreen()
{
  background(0);
  textSize(50);
  fill(#FFFFFF);
  text("Press 1 for player 1", 100,200);
  text("Press 2 for player 2", 100,300);
  text("Go to menu to change difficulty", 650,200);
  beginning = true;
  playing = false;
  lose = false;
  tie = false;
}

void drawX()
{
  stroke(#FF2c2c);
  strokeWeight(5);
  
  if(mouseX <= 200)
  {
    if(mouseY <= 200 && oneClaim == false)
    {
      line(0,0,200,200);
      line(0,200,200,0);
      oneClaim = true;
      player1 = true;
      if(!oneClaim)
      {
        scenario = 1;
      }else if (!twoClaim){
        scenario = 2;
      }else if(!threeClaim){
        scenario = 3;
      }else if(!fourClaim){
        scenario = 4;
      }else if(!fiveClaim){
        scenario = 5;
      }else if(!sixClaim){
        scenario = 6;
      }else if(!sevenClaim){
        scenario = 7;
      }else if(!eightClaim){
        scenario = 8;
      }else if(!nineClaim){
        scenario = 9;
      }
      if(turn == 2 && comp5 && player9)
      {
        scenario = 2;
      }
      
      computerTurn();
      turn ++;
    }
    if(mouseY > 200 && mouseY <= 400 && fourClaim == false)
    {
      line(0,200,200,400);
      line(0,400,200,200);
      fourClaim = true;
      player4 = true;
      if(!oneClaim)
      {
        scenario = 1;
      }else if (!twoClaim){
        scenario = 2;
      }else if(!threeClaim){
        scenario = 3;
      }else if(!fourClaim){
        scenario = 4;
      }else if(!fiveClaim){
        scenario = 5;
      }else if(!sixClaim){
        scenario = 6;
      }else if(!sevenClaim){
        scenario = 7;
      }else if(!eightClaim){
        scenario = 8;
      }else if(!nineClaim){
        scenario = 9;
      }
      computerTurn();
      turn ++;
    }
    if(mouseY > 400 && mouseY <= 600 && sevenClaim == false)
    {
      line(0,400,200,600);
      line(0,600,200,400);
      sevenClaim = true;
      player7 = true;
      if(!oneClaim)
      {
        scenario = 1;
      }else if (!twoClaim){
        scenario = 2;
      }else if(!threeClaim){
        scenario = 3;
      }else if(!fourClaim){
        scenario = 4;
      }else if(!fiveClaim){
        scenario = 5;
      }else if(!sixClaim){
        scenario = 6;
      }else if(!sevenClaim){
        scenario = 7;
      }else if(!eightClaim){
        scenario = 8;
      }else if(!nineClaim){
        scenario = 9;
      }
      if(turn == 2 && comp5 && player3)
      {
       scenario = 2; 
      }
      if(turn == 6)
      {
        scenario = 4;
      }
      computerTurn();
      turn ++;
    }
  }
  if(mouseX > 200 && mouseX <= 400)
  {
    if(mouseY <= 200 && twoClaim == false)
    {
      line(200,0,400,200);
      line(200,200,400,0);
      twoClaim = true;
      player2 = true;
      if(!oneClaim)
      {
        scenario = 1;
      }else if (!twoClaim){
        scenario = 2;
      }else if(!threeClaim){
        scenario = 3;
      }else if(!fourClaim){
        scenario = 4;
      }else if(!fiveClaim){
        scenario = 5;
      }else if(!sixClaim){
        scenario = 6;
      }else if(!sevenClaim){
        scenario = 7;
      }else if(!eightClaim){
        scenario = 8;
      }else if(!nineClaim){
        scenario = 9;
      }
      if(turn == 2 && comp5 && player7)
      {
        scenario = 6;
      }
      if(turn == 2 && comp5 && player9)
      {
        scenario = 4;
      }
      computerTurn();
      turn ++;
    }
    if(mouseY > 200 && mouseY <= 400 && fiveClaim == false)
    {
      line(200,200,400,400);
      line(200,400,400,200);
      fiveClaim = true;
      player5 = true;
      if(!oneClaim)
      {
        scenario = 1;
      }else if (!twoClaim){
        scenario = 2;
      }else if(!threeClaim){
        scenario = 3;
      }else if(!fourClaim){
        scenario = 4;
      }else if(!fiveClaim){
        scenario = 5;
      }else if(!sixClaim){
        scenario = 6;
      }else if(!sevenClaim){
        scenario = 7;
      }else if(!eightClaim){
        scenario = 8;
      }else if(!nineClaim){
        scenario = 9;
      }
      if(turn == 0)
      {
        scenario = 1;
      }
      computerTurn();
      turn ++;
    }
    if(mouseY > 400 && mouseY <= 600 && eightClaim == false)
    {
      line(200,400,400,600);
      line(200,600,400,400);
      eightClaim = true;
      player8 = true;
      if(!oneClaim)
      {
        scenario = 1;
      }else if (!twoClaim){
        scenario = 2;
      }else if(!threeClaim){
        scenario = 3;
      }else if(!fourClaim){
        scenario = 4;
      }else if(!fiveClaim){
        scenario = 5;
      }else if(!sixClaim){
        scenario = 6;
      }else if(!sevenClaim){
        scenario = 7;
      }else if(!eightClaim){
        scenario = 8;
      }else if(!nineClaim){
        scenario = 9;
      }
      if(turn == 2 && comp5 && player1)
      {
        scenario = 6;
      }
      if(turn == 2 && comp5 && player3)
      {
        scenario = 4;
      }
      computerTurn();
      turn ++;
    }
  }
  if(mouseX > 400 && mouseX <= 600)
  {
    if(mouseY <= 200 && threeClaim == false)
    {
      line(400,0,600,200);
      line(400,200,600,0);
      threeClaim = true;
      player3 = true;
      if(!oneClaim)
      {
        scenario = 1;
      }else if (!twoClaim){
        scenario = 2;
      }else if(!threeClaim){
        scenario = 3;
      }else if(!fourClaim){
        scenario = 4;
      }else if(!fiveClaim){
        scenario = 5;
      }else if(!sixClaim){
        scenario = 6;
      }else if(!sevenClaim){
        scenario = 7;
      }else if(!eightClaim){
        scenario = 8;
      }else if(!nineClaim){
        scenario = 9;
      }
      if(turn == 2 && comp5 && player7)
      {
        scenario = 2;
      }
      computerTurn();
      turn ++;
    }
    if(mouseY > 200 && mouseY <= 400 && sixClaim == false)
    {
      line(400,200,600,400);
      line(400,400,600,200);
      sixClaim = true;
      player6 = true;
      if(!oneClaim)
      {
        scenario = 1;
      }else if (!twoClaim){
        scenario = 2;
      }else if(!threeClaim){
        scenario = 3;
      }else if(!fourClaim){
        scenario = 4;
      }else if(!fiveClaim){
        scenario = 5;
      }else if(!sixClaim){
        scenario = 6;
      }else if(!sevenClaim){
        scenario = 7;
      }else if(!eightClaim){
        scenario = 8;
      }else if(!nineClaim){
        scenario = 9;
      }
      //if(turn == 2 && comp5 && 
      computerTurn();
      turn ++;
    }
    if(mouseY > 400 && mouseY <= 600 && nineClaim == false)
    {
      line(400,400,600,600);
      line(400,600,600,400);
      nineClaim = true;
      player9 = true;
      if(!oneClaim)
      {
        scenario = 1;
      }else if (!twoClaim){
        scenario = 2;
      }else if(!threeClaim){
        scenario = 3;
      }else if(!fourClaim){
        scenario = 4;
      }else if(!fiveClaim){
        scenario = 5;
      }else if(!sixClaim){
        scenario = 6;
      }else if(!sevenClaim){
        scenario = 7;
      }else if(!eightClaim){
        scenario = 8;
      }else if(!nineClaim){
        scenario = 9;
      }
      if(turn == 2 && comp5 && player1)
      {
        scenario = 2;
      }
      if(turn == 2 && player5)
      {
        scenario = 3;
      }
      if(turn == 6 && !fourClaim)
      {
        scenario = 4;
      }else if(turn == 6 && !twoClaim)
      {
        scenario = 2;
      }else if(turn == 6 && !sevenClaim)
      {
        scenario = 7;
      }
      if(turn == 4 && player5 && player2)
      {
        scenario = 4;
      }
      if(turn == 4 && player5 && player4)
      {
        scenario = 2;
      }
      computerTurn();
      turn ++;
    }
  
  }
}

void drawO()
{
  fill(#000000);
  stroke(#0000FF);
  strokeWeight(5);
  if(mouseX <= 200)
  {
    if(mouseY <= 200 && oneClaim == false)
    {
      circle(100,100,200);
      oneClaim = true;
      player1 = true;
      if(turn == 1)
      {
        scenario = 9;
      }
      
      computerTurn();
      turn ++;
      
    }
    if(mouseY > 200 && mouseY <= 400 && fourClaim == false)
    {
      circle(100,300,200);
      fourClaim = true;
      player4 = true;
      if(turn == 1)
      {
        scenario = 7;
      }
      if(turn == 3 && player3)
      {
        scenario = 8;
      }
      if(turn == 3 && player9)
      {
        scenario = 2;
      }
      if(turn == 5 && player3 && player9)
      {
        scenario = 2;
      }
      computerTurn();
      turn ++;
    }
    if(mouseY > 400 && mouseY <= 600 && sevenClaim == false)
    {
      circle(100,500,200);
      sevenClaim = true;
      player7 = true;
      if(turn == 1)
      {
        scenario = 3;
      }
      if(turn == 3 && player2)
      {
        scenario = 6;
      }
      if(turn == 3 && player6)
      {
        scenario = 2;
      }
      computerTurn();
      turn ++;
    }
  }
  if(mouseX > 200 && mouseX <= 400)
  {
    if(mouseY <= 200 && twoClaim == false)
    {
      circle(300,100,200);
      twoClaim = true;
      player2 = true;
      if(turn == 1)
      {
        scenario = 3;
      }
      if(turn == 3 && player7)
      {
        scenario = 6;
      }
      if(turn == 3 && player9)
      {
        scenario = 4;
      }
      if(turn == 5 && player7 && player9)
      {
        scenario = 4;
      }
      computerTurn();
      turn ++;
    }
    if(mouseY > 200 && mouseY <= 400 && fiveClaim == false)
    {
      circle(300,300,200);
      fiveClaim = true;
      player5 = true;
      computerTurn();
      turn ++;
    }
    if(mouseY > 400 && mouseY <= 600 && eightClaim == false)
    {
      circle(300,500,200);
      eightClaim = true;
      player8 = true;
      if(turn == 1)
      {
        scenario = 7;
      }
      if(turn == 3 && player1)
      {
        scenario = 6;
      }
      if(turn ==3 && player3)
      {
        
        scenario = 4;
      }
      if(turn == 5 && player1 && player3)
      {
        scenario = 4;
      }
      computerTurn();
      turn ++;
    }
  }
  if(mouseX > 400 && mouseX <= 600)
  {
    if(mouseY <= 200 && threeClaim == false)
    {
      circle(500,100,200);
      threeClaim = true;
      player3 = true;
      if(turn == 1)
      {
        scenario = 7;
      }
      if(turn == 3 && player4)
      {
        scenario = 8;
      }
      if(turn == 3 && player8)
      {
        scenario = 4;
      }
      computerTurn();
      turn ++;
    }
    if(mouseY > 200 && mouseY <= 400 && sixClaim == false)
    {
      circle(500,300,200);
      sixClaim = true;
      player6 = true;
      if(turn == 1)
      {
        scenario = 3;
      }
      if(turn ==3 && player1)
      {
        scenario = 8;
      }
      if(turn == 3 && player7)
      {
        scenario = 2;
      }
      if(turn == 5 && player1 && player7)
      {
        scenario = 2;
      }
      computerTurn();
      turn ++;
    }
    if(mouseY > 400 && mouseY <= 600 && nineClaim == false)
    {
      circle(500,500,200);
      nineClaim = true;
      player9 = true;
      if(turn == 1)
      {
        scenario = 1;
      }
      computerTurn();
      turn ++;
    }
  }
}



void computerTurn()
{
  if(compIsX)
  {
    
  }else if(!compIsX){
    
    if(turn == 0 && !fiveClaim)
    {
      scenario = 5;
    }
    
    
  }
  
  
  if(!oneClaim && twoClaim && threeClaim && fourClaim && fiveClaim && sixClaim && sevenClaim && eightClaim && nineClaim)
  {
    scenario = 1;
    tie = true;
    playing = false;
  }
  if(oneClaim && !twoClaim && threeClaim && fourClaim && fiveClaim && sixClaim && sevenClaim && eightClaim && nineClaim)
  {
    scenario = 2;
    tie = true;
    playing = false;
  }if(oneClaim && twoClaim && !threeClaim && fourClaim && fiveClaim && sixClaim && sevenClaim && eightClaim && nineClaim)
  {
    scenario = 3;
    tie = true;
    playing = false;
  }if(oneClaim && twoClaim && threeClaim && !fourClaim && fiveClaim && sixClaim && sevenClaim && eightClaim && nineClaim)
  {
    scenario = 4;
    tie = true;
    playing = false;
  }if(oneClaim && twoClaim && threeClaim && fourClaim && !fiveClaim && sixClaim && sevenClaim && eightClaim && nineClaim)
  {
    scenario = 5;
    tie = true;
    playing = false;
  }if(oneClaim && twoClaim && threeClaim && fourClaim && fiveClaim && !sixClaim && sevenClaim && eightClaim && nineClaim)
  {
    scenario = 6;
    tie = true;
    playing = false;
  }if(oneClaim && twoClaim && threeClaim && fourClaim && fiveClaim && sixClaim && !sevenClaim && eightClaim && nineClaim)
  {
    scenario = 7;
    tie = true;
    playing = false;
  }if(oneClaim && twoClaim && threeClaim && fourClaim && fiveClaim && sixClaim && sevenClaim && !eightClaim && nineClaim)
  {
    scenario = 8;
    tie = true;
    playing = false;
  }if(oneClaim && twoClaim && threeClaim && fourClaim && fiveClaim && sixClaim && sevenClaim && eightClaim && !nineClaim)
  {
    scenario = 9;
    tie = true;
    playing = false;
  }
  
  
  
  
  
  
  
  
  
  
  
  
  if(player1 && player2 && player3)
  {
    scenario = 0;
    tie = false;
    lose = false;
    win = true;
    playing = false;
  }if(player4 && player5 && player6)
  {
    scenario = 0;
    tie = false;
    lose = false;
    win = true;
    playing = false;
  }if(player7 && player8 && player9)
  {
    scenario = 0;
    tie = false;
    lose = false;
    win = true;
    playing = false;
  }if(player1 && player4 && player7)
  {
    scenario = 0;
    tie = false;
    lose = false;
    win = true;
    playing = false;
  }if(player5 && player2 && player8)
  {
    scenario = 0;
    tie = false;
    lose = false;
    win = true;
    playing = false;
  }if(player3 && player6 && player9)
  {
    scenario = 0;
    tie = false;
    lose = false;
    win = true;
    playing = false;
  }if(player1 && player5 && player9)
  {
    scenario = 0;
    tie = false;
    lose = false;
    win = true;
    playing = false;
  }if(player7 && player5 && player3)
  {
    scenario = 0;
    tie = false;
    lose = false;
    win = true;
    playing = false;
  }
  if(turn == 8 && win == false && lose == false)
  {
    tie = true;
  }
  if((tDifficulty == 1 || tDifficulty == 2) && win == false&& tie == false && lose == false)
  {
    for(int i = 0; i < 1; i++)
    {
      scenario = int(random(1,10));
      if(scenario == 1)
      {
        if(oneClaim == true)
        {
          i--;
        }
      }
      if(scenario == 2)
      {
        if(twoClaim == true)
        {
          i--;
        }
      }
      if(scenario == 3)
      {
        if(threeClaim == true)
        {
          i--;
        }
      }
      if(scenario == 4)
      {
        if(fourClaim == true)
        {
          i--;
        }
      }
      if(scenario == 5)
      {
        if(fiveClaim == true)
        {
          i--;
        }
      }
      if(scenario == 6)
      {
        if(sixClaim == true)
        {
          i--;
        }
      }
      if(scenario == 7)
      {
        if(sevenClaim == true)
        {
          i--;
        }
      }
      if(scenario == 8)
      {
        if(eightClaim == true)
        {
          i--;
        }
      }
      if(scenario == 9)
      {
        if(nineClaim == true)
        {
          i--;
        }
      }
    }
  }
  
  if(tDifficulty != 1)
  {
    if(scenario != 0)
    {
  if(comp1 && comp2 && !player3)
  {
    scenario = 3;
    tie = false;
    lose = true;
    playing = false;
  }if(comp1 && comp3 && !player2)
  {
    scenario = 2;
    tie = false;
    lose = true;
    playing = false;
  }if(comp3 && comp2 && !player1)
  {
    scenario = 1;
    tie = false;
    lose = true;
    playing = false;
  }if(comp4 && comp5 && !player6)
  {
    scenario = 6;
    tie = false;
    lose = true;
    playing = false;
  }if(comp4 && comp6 && !player5)
  {
    scenario = 5;
    tie = false;
    lose = true;
    playing = false;
  }if(comp5 && comp6 && !player4)
  {
    scenario = 4;
    tie = false;
    lose = true;
    playing = false;
  }if(comp7 && comp8 && !player9)
  {
    scenario = 9;
    tie = false;
    lose = true;
    playing = false;
  }if(comp7 && comp9 && !player8)
  {
    scenario = 8;
    tie = false;
    lose = true;
    playing = false;
  }if(comp8 && comp9 && !player7)
  {
    scenario = 7;
    tie = false;
    lose = true;
    playing = false;
  }if(comp1 && comp4 && !player7)
  {
    scenario = 7;
    tie = false;
    lose = true;
    playing = false;
  }if(comp1 && comp7 && !player4)
  {
    scenario = 4;
    tie = false;
    lose = true;
    playing = false;
  }if(comp7 && comp4 && !player1)
  {
    scenario = 1;
    tie = false;
    lose = true;
    playing = false;
  }if(comp5 && comp2 && !player8)
  {
    scenario = 8;
    tie = false;
    lose = true;
    playing = false;
  }if(comp8 && comp2 && !player5)
  {
    scenario = 5;
    tie = false;
    lose = true;
    playing = false;
  }if(comp5 && comp8 && !player2)
  {
    scenario = 2;
    tie = false;
    lose = true;
    playing = false;
  }if(comp3 && comp6 && !player9)
  {
    scenario = 9;
    tie = false;
    lose = true;
    playing = false;
  }if(comp3 && comp9 && !player6)
  {
    scenario = 6;
    tie = false;
    lose = true;
    playing = false;
  }if(comp9 && comp6 && !player3)
  {
    scenario = 3;
    tie = false;
    lose = true;
    playing = false;
  }if(comp1 && comp5 && !player9)
  {
    scenario = 9;
    tie = false;
    lose = true;
    playing = false;
  }if(comp1 && comp9 && !player5)
  {
    scenario = 5;
    tie = false;
    lose = true;
    playing = false;
  }if(comp9 && comp5 && !player1)
  {
    scenario = 1;
    tie = false;
    lose = true;
    playing = false;
  }if(comp7 && comp5 && !player3)
  {
    scenario = 3;
    tie = false;
    lose = true;
    playing = false;
  }if(comp7 && comp3 && !player5)
  {
    scenario = 5;
    tie = false;
    lose = true;
    playing = false;
  }if(comp5 && comp3 && !player7)
  {
    scenario = 7;
    tie = false;
    lose = true;
    playing = false;
  }
  
  if(player1 && player2 && !comp3)
  {
    scenario = 3;
  }
  if(player1 && player3 && !comp2)
  {
    scenario = 2;
  }if(player3 && player2 && !comp1)
  {
    scenario = 1;
  }if(player4 && player5 && !comp6)
  {
    scenario = 6;
  }if(player4 && player6 && !comp5)
  {
    scenario = 5;
  }if(player5 && player6 && !comp4)
  {
    scenario = 4;
  }if(player7 && player8 && !comp9)
  {
    scenario = 9;
  }if(player7 && player9 && !comp8)
  {
    scenario = 8;
  }if(player8 && player9 && !comp7)
  {
    scenario = 7;
  }
  if(player1 && player4 && !comp7)
  {
    scenario = 7;
  }if(player1 && player7 && !comp4)
  {
    scenario = 4;
  }if(player4 && player7 && !comp1)
  {
    scenario = 1;
  }if(player2 && player5 && !comp8)
  {
    scenario = 8;
  }if(player8 && player2 && !comp5)
  {
    scenario = 5;
  }if(player5 && player8 && !comp2)
  {
    scenario = 2;
  }
  if(player3 && player6 && !comp9)
  {
    scenario = 9;
  }if(player6 && player9 && !comp3)
  {
    scenario = 3;
  }if(player3 && player9 && !comp6)
  {
    scenario = 6;
  }if(player1 && player5 && !comp9)
  {
    scenario = 9;
  }if(player1 && player9 && !comp5)
  {
    scenario = 5;
  }if(player5 && player9 && !comp1)
  {
    scenario = 1;
  }if(player3 && player5 && !comp7)
  {
    scenario = 7;
  }if(player3 && player7 && !comp5)
  {
    scenario = 5;
  }if(player7 && player5 && !comp3)
  {
    scenario = 3;
  }
    }
}
  
  
  if(scenario == 1)
  {
    computerOne();
  }
  if(scenario == 2)
  {
    computerTwo();
  }
  if(scenario == 3)
  {
    computerThree();
  }
  if(scenario == 4)
  {
    computerFour();
  }
  if(scenario == 5)
  {
    computerFive();
  }
  if(scenario == 6)
  {
    computerSix();
  }
  if(scenario == 7)
  {
    computerSeven();
  }
  if(scenario == 8)
  {
    computerEight();
  }
  if(scenario == 9)
  {
    computerNine();
  }
  if(comp1 && comp2 && comp3)
  {
    scenario = 0;
    tie = false;
    lose = true;
    win = false;
    playing = false;
  }if(comp4 && comp5 && comp6)
  {
    scenario = 0;
    tie = false;
    lose = true;
    win = false;
    playing = false;
  }if(comp7 && comp8 && comp9)
  {
    scenario = 0;
    tie = false;
    lose = true;
    win = false;
    playing = false;
  }if(comp1 && comp4 && comp7)
  {
    scenario = 0;
    tie = false;
    lose = true;
    win = false;
    playing = false;
  }if(comp5 && comp2 && comp8)
  {
    scenario = 0;
    tie = false;
    lose = true;
    win = false;
    playing = false;
  }if(comp3 && comp6 && comp9)
  {
    scenario = 0;
    tie = false;
    lose = true;
    win = false;
    playing = false;
  }if(comp1 && comp5 && comp9)
  {
    scenario = 0;
    tie = false;
    lose = true;
    win = false;
    playing = false;
  }if(comp7 && comp5 && comp3)
  {
    scenario = 0;
    tie = false;
    lose = true;
    win = false;
    playing = false;
  }
  if(win)
  {
    tie =false;
  }
  if(lose)
  {
    tie = false;
  }
  if(tie)
  {
    tied();
  }
  if(lose)
  {
    lost();
  }
  if(win)
  {
    won();
  }
}

void tied()
{
  textSize(100);
  fill(#FFFFFF);
  text("You Tied", 350, 750);
}

void lost()
{
  textSize(100);
  fill(#FFFFFF);
  text("You Lost", 350, 750);
}

void won()
{
  textSize(100);
  fill(#FFFFFF);
  text("You Win!", 350, 750);
}

void computerOne()
{
  if(compIsX)
  {
    strokeWeight(5);
    stroke(#FF2c2c);
    line(0,0,200,200);
      line(0,200,200,0);
      oneClaim = true;
      turn ++;
  }else{
    strokeWeight(5);
    stroke(#0000FF);
    fill(#000000);
    circle(100,100,200);
      oneClaim = true;
      turn ++;
  }
  comp1 = true;
  
}

void computerTwo()
{
  if(compIsX)
  {
    strokeWeight(5);
    stroke(#FF2c2c);
    line(200,0,400,200);
      line(200,200,400,0);
      twoClaim = true;
      turn ++;
  }else{
    strokeWeight(5);
    stroke(#0000FF);
    fill(#000000);
    circle(300,100,200);
      twoClaim = true;
      turn ++;
  }
  comp2 = true;
  
}

void computerThree()
{
  if(compIsX)
  {
    strokeWeight(5);
    stroke(#FF2c2c);
    line(400,0,600,200);
      line(400,200,600,0);
      threeClaim = true;
      turn ++;
  }else{
    strokeWeight(5);
    stroke(#0000FF);
    fill(#000000);
    circle(500,100,200);
      threeClaim = true;
      turn ++;
  }
  comp3 = true;

}

void computerFour()
{
  if(compIsX)
  {
    strokeWeight(5);
    stroke(#FF2c2c);
    line(0,200,200,400);
      line(0,400,200,200);
      fourClaim = true;
      turn ++;
  }else{
    strokeWeight(5);
    stroke(#0000FF);
    fill(#000000);
    circle(100,300,200);
      fourClaim = true;
      turn ++;
  }
  comp4 =  true;
  
}

void computerFive()
{
  if(compIsX)
  {
    strokeWeight(5);
    stroke(#FF2c2c);
    line(200,200,400,400);
      line(200,400,400,200);
      fiveClaim = true;
      turn ++;
  }else{
    strokeWeight(5);
    stroke(#0000FF);
    fill(#000000);
    circle(300,300,200);
      fiveClaim = true;
      turn ++;
  }
  comp5 = true;
  
}

void computerSix()
{
  if(compIsX)
  {
    strokeWeight(5);
    stroke(#FF2c2c);
    line(400,200,600,400);
      line(400,400,600,200);
      sixClaim = true;
      turn ++;
  }else{
    strokeWeight(5);
    stroke(#0000FF);
    fill(#000000);
    circle(500,300,200);
      sixClaim = true;
      turn ++;
  }
  comp6 = true;
  
}

void computerSeven()
{
  if(compIsX)
  {
    strokeWeight(5);
    stroke(#FF2c2c);
    line(0,400,200,600);
      line(0,600,200,400);
      sevenClaim = true;
      turn ++;
  }else{
    strokeWeight(5);
    stroke(#0000FF);
    fill(#000000);
    circle(100,500,200);
      sevenClaim = true;
      turn ++;
  }
  comp7 = true;
  
}

void computerEight()
{
  if(compIsX)
  {
    strokeWeight(5);
    stroke(#FF2c2c);
    line(200,400,400,600);
      line(200,600,400,400);
      eightClaim = true;
      turn ++;
  }else{
    strokeWeight(5);
    stroke(#0000FF);
    fill(#000000);
    circle(300,500,200);
      eightClaim = true;
      turn ++;
  }
  comp8 = true;
  
}

void computerNine()
{
  if(compIsX)
  {
    strokeWeight(5);
    stroke(#FF2c2c);
    line(400,400,600,600);
      line(400,600,600,400);
      nineClaim = true;
      turn ++;
  }else{
    strokeWeight(5);
    stroke(#0000FF);
    fill(#000000);
    circle(500,500,200);
      nineClaim = true;
      turn ++;
  }
  comp9 = true;
  
}

void endGame()
{
  playing = false;
  fill(#000000);
  noStroke();
  rect(300,700,600,200);
  fill(#FFFFFF);
  textSize(50);
  text("Press R", 228, 675);
  text("To Reset", 212, 730);
}

void reset()
{
  playing = true;
  win = false;
  turn = 0;
  background(0);
  stroke(#FFFFFF);
  strokeWeight(1);
  line(200,0,200,600);
  line(400,0,400,600);
  line(0,200,600,200);
  line(0,400,600,400);
  textSize(30);
  text("press r to reset", 30, 700);
  text("press m for menu", 25, 750);
  oneClaim = false;
  twoClaim = false;
  threeClaim = false;
  fourClaim = false;
  fiveClaim = false;
  sixClaim = false;
  sevenClaim = false;
  eightClaim = false;
  nineClaim = false;
  comp1 = false;
  comp2 = false;
  comp3 = false;
  comp4 = false;
  comp5 = false;
  comp6 = false;
  comp7 = false;
  comp8 = false;
  comp9 = false;
  player1 = false;
  player2 = false;
  player3 = false;
  player4 = false;
  player5 = false;
  player6 = false;
  player7 = false;
  player8 = false;
  player9 = false;
  if(compIsX)
  {
    computerFive();  
  }
}
}
