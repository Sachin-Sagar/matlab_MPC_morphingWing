
// Motor encoder output counts per rotation
#define ENC_COUNT_REV 2353

// Encoder output to Arduino interrupt pin
#define ENC_IN_B 3
#define ENC_IN_A 2

// MD10C R3 PWM connected to pin 10
#define PWM_pin 12

// MD10C R3 DIR connected to pin 12
#define DIR_pin 13

// Analog pin for potentiometer
//int speedcontrol = 0;

// Pulse count from encoder
volatile long encoderValueA = 0;
volatile long encoderValueB = 0;

// Interval for measurements in ms
int interval = 1000;

// Counters for ms during interval
long previousms = 0;
long currentms = 0;

// Variable for rpm measurement
int rpmA = 0;
int rpmB = 0;

// Variable for PWM motor speed output
int motorPWM = 0;


void setup() {

  // Setup serial monitor
  Serial.begin(9600);

  // set encoder as input with internal pullup
  pinMode(ENC_IN_A, INPUT_PULLUP);
  pinMode(ENC_IN_B, INPUT_PULLUP);

  // Set PWM and DIR connections as output
  pinMode(PWM_pin, OUTPUT);
  pinMode(DIR_pin, OUTPUT);

  // Attach interrupt
  attachInterrupt(digitalPinToInterrupt(ENC_IN_A), updateEncoderA, RISING);
  //attachInterrupt(digitalPinToInterrupt(ENC_IN_B), updateEncoderB, );

  // Setup initial values for timer
  previousms = millis();

}

void loop() {

  // Control motor with potentiometer
  //motorPWM = map(analogRead(speedcontrol), 0, 1023, 0, 255);
  motorPWM = 255;

  // Write direction to driver
  digitalWrite(DIR_pin, 0);

  // Write PWM to driver
  analogWrite(PWM_pin, motorPWM);
  //putPWM(motorPWM);

  // Read Encoder Values
  //encoderValueA = digitalRead(ENC_IN_A);
  //encoderValueB = digitalRead(ENC_IN_B);

  // Update rpm value every second
  currentms = millis();
  if(currentms-previousms > interval){
    previousms = currentms;
    // Calculate rpm
    rpmA = (float)(encoderValueA*60/ENC_COUNT_REV);
    rpmB = (float)(encoderValueB*60/ENC_COUNT_REV);

  // Only update and display when there is a reading
    if(motorPWM>0 || rpmA>0){

      Serial.print('\n');
      Serial.print("PWM value: ");
      Serial.print(motorPWM);
      Serial.print('\t');
      //Serial.print("Pulses ChA: ");
      //Serial.print(encoderValueA);
      //Serial.print('\t');
      Serial.print("Speed A: ");
      Serial.print(rpmA);
      Serial.print('\t');
      //Serial.print("Pulses ChB: ");
      //Serial.print(encoderValueB);
      //Serial.print('\t');
      //Serial.print("Speed B: ");
      //Serial.print(rpmB);
      //Serial.print("RPM");
      //Serial.print('\n');
    

    }

    encoderValueA = 0;
    //encoderValueB = 0;
  }

}

void updateEncoderA(){

  // Increment value for each pulse of the encoder
  //Serial.print("ENC_A val: ");
  //Serial.print(encoderValueA);
  //Serial.print('\t');
  encoderValueA++;
  
}

void updateEncoderB(){

  // Increment value for each pulse of the encoder
  Serial.print(encoderValueB);
  Serial.print('\t');
  encoderValueB++;
  
}
