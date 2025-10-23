
const int motor_11 = 2;
const int motor_12 = 3;
const int motor_21 = 4;
const int motor_22 = 5;
const int motor_31 = 6;
const int motor_32 = 7;

void setup()
{
  Serial.begin(9600);
  pinMode(motor_11, OUTPUT);
  pinMode(motor_12, OUTPUT);
  pinMode(motor_21, OUTPUT);
  pinMode(motor_22, OUTPUT);
  pinMode(motor_31, OUTPUT);
  pinMode(motor_32, OUTPUT);
}

void V_down() { digitalWrite(motor_11, LOW); digitalWrite(motor_12, HIGH); } // capital D -> vertical down
void V_up() { digitalWrite(motor_11, HIGH); digitalWrite(motor_12, LOW); }   // capital U -> small vertical up
void Close() { digitalWrite(motor_21, HIGH); digitalWrite(motor_22, LOW); }  // 'c' close gripper
void Open() { digitalWrite(motor_21, LOW); digitalWrite(motor_22, HIGH); }   // 'o' open gripper
void up() { digitalWrite(motor_31, HIGH); digitalWrite(motor_32, LOW); }    // 'u' -> arm up
void down() { digitalWrite(motor_31, LOW); digitalWrite(motor_32, HIGH); }   // 'd' -> arm down

void Stop()
{
  digitalWrite(motor_11, HIGH);
  digitalWrite(motor_12, HIGH);
  digitalWrite(motor_21, HIGH);
  digitalWrite(motor_22, HIGH);
  digitalWrite(motor_31, HIGH);
  digitalWrite(motor_32, HIGH);
}

void loop()
{
  if(Serial.available() > 0){
    int data = Serial.read();
    if(data == 'U'){ delay(500); V_up(); }    // capital U -> small vertical up
    if(data == 'D'){ delay(500); V_down(); }  // capital D -> vertical down
    if(data == 'u'){ delay(500); up(); }      // small u -> arm up
    if(data == 'd'){ delay(300); down(); }    // small d -> arm down
    if(data == 'o'){ delay(300); Open(); }    // 'o' open gripper
    if(data == 'c'){ delay(500); Close(); }   // 'c' close gripper
    if(data == 's'){ Stop(); }                // 's' immediate stop
  }
}
