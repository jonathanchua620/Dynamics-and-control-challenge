clear;clc;close all;

% ----
% 5a)
% ----

s = tf("s");

G = (0.83*s^2 + 3.2*s + 120) / (s^4 + 5.6*s^3 + 230*s^2 + 560*s + 1.2*10^4);

% Controllers
C1 = (18*s + 410) / (0.065*s + 1);
C2 = (18*s + 365) / (0.058*s + 1);
C3 = (18*s + 160) / (0.026*s + 1);

% Open loop
L1 = C1*G;
L2 = C2*G;
L3 = C3*G;

% Plot Nyquist Contour
figure
nyquist(L1)
hold on
nyquist(L2)
nyquist(L3)
xlim([-2,0.2])
ylim([-1,1])
hold off
legend

% ----
% 5.b)
% ----

% Find P (number of unstable poles of open loop)
L1_poles = pole(L1)
L2_poles = pole(L2)
L3_poles = pole(L3)

% ----
% 5.b)
% ----

% Bode Plot of L to find GM, PM, and wc
figure
margin(L1)
figure
margin(L2)
figure
margin(L3)

% Finding MM
S1 = 1/(1+L1);
S2 = 1/(1+L2);
S3 = 1/(1+L3);

figure
bode(S1)
hold on
bode(S2)
bode(S3)
hold off
legend

% ----
% 5.d)
% ----

T1 = L1/(1+L1);
T2 = L2/(1+L2);
T3 = L3/(1+L3);

[Step_response1, t1] = step(T1,2.8);

[Step_response2, t2] = step(T2,2.8);

[Step_response3, t3] = step(T3,2.8);

figure
plot(t1, Step_response1)
hold on
plot(t2, Step_response2)
plot(t3, Step_response3)
hold off
title("Closed loop step responses")
xlabel("Time (s)")
ylabel("Output (rad)")
legend("C_1(s)","C_2(s)","C_3(s)")
xlim([0, 2.8])
grid on

% ----
% 5.f)
% ----

G_new = (0.83*s^2 + 3.2*s + 120) / (s^4 + 4.7*s^3 + 227*s^2 + 440*s + 1.2*10^4);

L1_new = C1*G_new;
L2_new = C2*G_new;
L3_new = C3*G_new;

T1_new = L1_new/(1+L1_new);
T2_new = L2_new/(1+L2_new);
T3_new = L3_new/(1+L3_new);

[Step_response1_new, t1_new] = step(T1_new,2.8);

[Step_response2_new, t2_new] = step(T2_new,2.8);

[Step_response3_new, t3_new] = step(T3_new,2.8);

figure
plot(t1_new, Step_response1_new)
hold on
plot(t2_new, Step_response2_new)
plot(t3_new, Step_response3_new)
hold off
title("Closed loop step responses with 50% decrease in damping coefficient")
xlabel("Time (s)")
ylabel("Output (rad)")
legend("C_1(s)","C_2(s)","C_3(s)")
xlim([0, 2.8])
grid on

% ----
% 5.h)
% ----

% Open loop system
figure
bode(L1)
hold on
bode(L2)
bode(L3)
hold off
legend

% Sensitivity
figure
bode(S1)
hold on
bode(S2)
bode(S3)
hold off
legend

% Closed loop system
figure
bode(T1)
hold on
bode(T2)
bode(T3)
hold off
legend