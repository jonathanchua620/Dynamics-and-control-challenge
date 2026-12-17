clear;clc;close all;


%4a)
coefficients = [1, 5.6, 230, 560, 1.2*10^4];

poles = roots(coefficients)


%4b)
s = tf("s");

G = (0.83*s^2 + 3.2*s + 120)/(s^4 + 5.6*s^3 + 230*s^2 + 560*s + 1.2*10^4);

impulseplot(G, 12);


%4c) 

P1 = 100;
P2 = 300;
P3 = 10000;

C1 = P1;
C2 = P2;
C3 = P3;

T1 = minreal((C1*G)/(1+(C1*G)));

P1_poles = pole(T1)


T2 = minreal((C2*G)/(1+(C2*G)));

P2_poles = pole(T2)

T3 = minreal((C3*G)/(1+(C3*G)));

P3_poles = pole(T3)

%4d)

[Step_response1, t1] = step(T1,20);

[Step_response2, t2] = step(T2,20);

[Step_response3, t3] = step(T3,20);

figure
plot(t1, Step_response1)
hold on
plot(t2, Step_response2)
plot(t3, Step_response3)
title("Step responses for different controllers")
xlabel("Time (s)")
ylabel("Milling head angle (rad)")
legend("P1=100","P2=300","P3=10000")
grid on

% Final Values
syms x

Final_value1 = limit((C1*(0.83*x^2 + 3.2*x + 120))/...
    (x^4 + 5.6*x^3 + 230*x^2 + 560*x + 1.2*10^4 + ...
    C1*(0.83*x^2 + 3.2*x + 120)), x, 0)

Final_value2 = limit((C2*(0.83*x^2 + 3.2*x + 120))/...
    (x^4 + 5.6*x^3 + 230*x^2 + 560*x + 1.2*10^4 + ...
    C2*(0.83*x^2 + 3.2*x + 120)), x, 0)

Final_value3 = limit((C3*(0.83*x^2 + 3.2*x + 120))/...
    (x^4 + 5.6*x^3 + 230*x^2 + 560*x + 1.2*10^4 + ...
    C3*(0.83*x^2 + 3.2*x + 120)), x, 0)

%4e)

figure
pzmap(T1)
title("Map of the poles and zeros of T(s) when C(s) = P1")
xlim([-2.8, 0.014])
ylim([-100,100])


figure
pzmap(T2)
title("Map of the poles and zeros of T(s) when C(s) = P2")
xlim([-2.8, 0.014])
ylim([-100,100])

figure
pzmap(T3)
title("Map of the poles and zeros of T(s) when C(s) = P3")
xlim([-2.8, 0.014])
ylim([-100,100])

%4f)

CS= 11*s + 230;

TS= minreal(CS*G/(1+(CS*G)));
[Step_response_TS, t_TS] = step(TS,2.9);
[Step_response2, t2_4f] = step(T2,2.9);

figure
plot(t_TS, Step_response_TS, "DisplayName", "T(s) when C(s) = 11s + 230")
hold on
plot(t2_4f, Step_response2, "DisplayName", "T(s) when C(s) = P2")
xlabel("Time (s)")
ylabel("Milling head angle (rad)")
title("Step response function of T(s) when C(s) = 11s + 230 compared with C(s) = P2")
xlim([0,2.9])
legend 
grid on

%4g)

figure
pzmap(TS, "DisplayName", "T(s) when C(s) = 11s + 230")
hold on
pzmap(T2, "DisplayName", "T(s) when C(s) = P2")
title("Map of the poles and zeros of T(s) when C(s) = 11s + 230 compared with C(s) = P2")
xlim([-6.2, -0.14])
ylim([-20,20])
legend('Location', 'north')