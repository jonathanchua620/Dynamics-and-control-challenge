%2d)

clear;clc;close all;


sys="D2_f";
load_system("D2_f.slx");
set_param(sys,"StopTime","10");
set_param(sys,"Solver","ode4");
set_param(sys,"FixedStep","1e-3");

results_D2 = sim("D2_f.slx");





tout_D2=results_D2.tout;

q_2d_D2 = squeeze(results_D2.q_D2);
x_sim_D2 = q_2d_D2(1, :).';
phi_sim_D2 = q_2d_D2(2, :).';






system="D1_f";
load_system("D1_f.slx");
set_param(system,"StopTime","10");
set_param(system,"Solver","ode4");
set_param(system,"FixedStep","1e-3");

results_D1 = sim("D1_f.slx");





tout_D1=results_D1.tout;

q_2d_D1 = squeeze(results_D1.q_D1);
x_sim_D1 = q_2d_D1(1, :).';
phi_sim_D1 = q_2d_D1(2, :).';




figure
plot(tout_D1, x_sim_D1,"b-", "LineWidth", 1.5,"DisplayName", "Simulink model D1");
hold on
plot(tout_D2, x_sim_D2,"r--", "LineWidth", 1, "DisplayName","Simulink model D2");
xlabel("Time [s]");
ylabel("x [m]");
title("Carriage position vs. time");
xlim([0 10]);
ylim([0.285 0.616]);
legend 


figure
plot(tout_D1, phi_sim_D1,"b-", "LineWidth", 1.5,"DisplayName", "Simulink model D1");
hold on
plot(tout_D2, phi_sim_D2,"r--", "LineWidth", 1, "DisplayName","Simulink model D2");
xlabel("Time, [s]");
ylabel("phi [rad]");
title("Milling head angle vs. time");
xlim([0 10]);
ylim([-2.238 -0.418]);
legend




%Question 2.a)
mh = 0.7;
g = 9.81;
L23 = 0.05;
phi_h3 = (2/3)*pi;
phi_ref = (-1/2)*pi;
k_phi = 100;

lowerbound = -pi;
upperbound = pi;

small_test = 1e-4;
answer = inf;

while abs(answer) > small_test

    phi = (lowerbound + upperbound)/2;

    answer = mh*g*L23*cos(phi - phi_h3)  + k_phi*(phi - phi_ref);

    if answer > 0
        upperbound = phi;
    else
        lowerbound = phi;
    end

end

fprintf('Phi in radians: %.3f\n',phi)


%Question 2c)

q0= [0.5 ;
    -1.574];

syms x1(t) phi1(t)

q1=[x1(t);
    phi1(t)];

q1_dot= diff(q1,t);
q1_doubledot=diff(q1,t,2);


M0= [(mh+mc) , -mh*L23*sin(phi-phi_h3);
    -mh*L23*sin(phi-phi_h3) , Jh2];


D0=[(d_PD + d_x), 0;
    0 , d_phi];


K0=[K_PD , 0;
    0 , -mh*g*L23*sin(phi-phi_h3) + k_phi];


K0_np=[0,0;
    0,0];

f_t=[0;
    M_phi];

f_t   ==   M0*q1_doubledot + D0*q1_dot + (K0 + K0_np)*q1 ;