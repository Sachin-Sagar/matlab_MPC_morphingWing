clc
clear all
close all

port = 'COM3';
board = 'Mega2560';

a = arduino(port, board, 'Libraries', 'RotaryEncoder');

% Motor and encoder parameters
GR = 181;
Enc_PPR = 13;
motor_CPR = 52;         % PRR*4
shaft_PPR = Enc_PPR*GR;
shaft_degPP = 360/shaft_PPR;

%shaft_pos = mod((encoderVal*shaft_degPR),360);
%rpm = encoderVal*60/shaft_CPR;

% define pins for encoder output (PWM)
chApin = 'D2';
chBpin = 'D3';

encoder = rotaryEncoder(a, chApin, chBpin, shaft_PPR);
resetCount(encoder);

% define pins for motor input (PWM)
pwm_pin = 'D12';
dir_pin = 'D13';

%% Setup Pins
%configurePin(a,)

%% The Loop
n = 63;

% % Step input
% motorPWM = [zeros(20,1); ones(n,1)];
% n = length(motorPWM);

% Pulse
motorPWM = [zeros(20,1); ones(n,1); zeros(20,1)];
n = length(motorPWM);

% % PRBS input
% gen = idinput(n, 'PRBS');       % -1~1
% motorPWM = (gen+1)/2;           % 0~1

writeDigitalPin(a, dir_pin, 0);         % 1 - CW; 0 - CCW

tic
for i=1:n
    
    %i
    % if(gen(i)<0)
    %     writeDigitalPin(a, dir_pin, 0)
    % else
    %     writeDigitalPin(a, dir_pin, 1)
    % end

    writePWMDutyCycle(a, pwm_pin, motorPWM(i));
    
    encoderVal(i) = readCount(encoder);
    rpm(i) = readSpeed(encoder);

end
toc
