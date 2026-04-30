int pwm=12;
void setup() {
  // put your setup code here, to run once:
 pinMode(pwm,OUTPUT);
}

void loop() {
  // put your main code here, to run repeatedly:
digitalWrite(pwm,HIGH);
delay(20);
//delayMicroseconds(100);
digitalWrite(pwm,LOW);
//delayMicroseconds(100);
delay(20);
}
