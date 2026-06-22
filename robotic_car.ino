const int MOTOR_PIN_1 = 9;
const int MOTOR_PIN_2 = 10;
const int MOTOR_SPEED = 160;

void setup() {
  Serial.begin(9600);
  pinMode(MOTOR_PIN_1, OUTPUT);
  pinMode(MOTOR_PIN_2, OUTPUT);
  analogWrite(MOTOR_PIN_1, MOTOR_SPEED);
  analogWrite(MOTOR_PIN_2, MOTOR_SPEED);
}

void loop() {
  if (Serial.available() > 0) {
    char incoming = Serial.read();
    Serial.write(incoming);  // Echo back to Python
    if (incoming == '1') {
      analogWrite(MOTOR_PIN_1, 0);
      analogWrite(MOTOR_PIN_2, 0);
      delay(5000);
      analogWrite(MOTOR_PIN_1, MOTOR_SPEED);
      analogWrite(MOTOR_PIN_2, MOTOR_SPEED);
    }
  }
}
