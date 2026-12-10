dbclear all


% ---
% 3a
% ---
clear;clc;close all;
% Parameters
g=-9.81;
L23=0.05;
mh=0.7;
mc=2;
phi_h3=2*pi/3;
xPDref=0.5;
k_PD=380;
k_phi=100;
phi_ref=-pi/2;
dPD=10;
dx=0.5;
d_phi=2;
Jh2=1.2;

% Equilibrium position
x_eq = 0.5;
phi_eq = -1.568; 

% Mass and stiffness matrices
M0= [(mh+mc) , -mh*L23*sin(phi_eq-phi_h3);
    -mh*L23*sin(phi_eq-phi_h3) , Jh2];

K0=[k_PD , 0;
    0 , -mh*g*L23*sin(phi_eq-phi_h3) + k_phi];

% Damping matrix (undamped system used for 3a-c)
D0=[0 , 0;
    0 , 0];

[U,lambda] = eig(M0\K0);    % Solve for eigenmatrix (U) and eigenvalues matrix (lambda)
[d,ind] = sort(diag(lambda)); % Sort eigenfrequencies in ascending order
lambda_sorted = lambda(ind,ind);
U_sorted = U(:,ind);

u1 = U_sorted(:,1)               % 1st eigenmode
u2 = U_sorted(:,2)               % 2nd eigenmode

w = sqrt(diag(lambda_sorted));   % Solve for eigenfrequencies (rad/s)
w1 = w(1)                 % 1st eigenfrequency
w2 = w(2)                 % 2nd eigenfrequency


% ---
% 3b
% ---

% Initial relative positions
q1_0_1 = 0.1*[0.0085 ; -0.9127];
q1_0_2 = 0.1*[-0.6085 ; -0.0216];
q1_0_3 = [0 ; 0.12];
q1_0_4 = [0.002 ; 0.06];

q1_0 = [q1_0_1, q1_0_2, q1_0_3, q1_0_4];

% Initial relative velocity
q1_dot_0 = [0 ; 0];

% External moment
M_phi = 0;

% Simulation time
t_sim = [0 20];

% Simulation for each initial condition
for i = 1:4
    
    initial_conditions = [q1_0(:,i) ; q1_dot_0];

    [t,a] = ode45(@(t,a)... % a is a vector containing q1 and q1_dot
        [a(3:4) ; -M0\(K0*a(1:2))], t_sim, initial_conditions);

    x1 = a(:,1);
    phi1 = a(:,2);

    % Plot figure
    figure;
    plot(x1, phi1);
    xlabel('Relative position of the carriage x_1 (m)');
    ylabel('Relative angle of the milling head \phi_1 (rad)')
    title(['Trajectory of the relative coordinates - q1(0)\_',num2str(i)]);
    grid on

    if i == 1
        xlim([-0.001 0.001]);
        ylim([-0.1 0.1]);

    elseif i == 2
        xlim([-0.07 0.07]);
        ylim([-0.0025 0.0025]);

    elseif i == 3
        xlim([-0.0025 0.0025]);
        ylim([-0.15 0.15]);

    elseif i == 4
        xlim([-0.0035 0.0035]);
        ylim([-0.07 0.07]);


    end


end



    
%plots question 3d
sys="D3_f";
load_system("D3_f.slx");
set_param(sys,"StopTime","3.8");
set_param(sys,"Solver","ode4");
set_param(sys,"FixedStep","1e-3");

results_D3 = sim("D3_f.slx");





tout_D3=results_D3.tout;

q_2d_D3 = squeeze(results_D3.q_D3);
x_sim_D3 = q_2d_D3(1, :);
phi_sim_D3 = q_2d_D3(2, :);


figure
plot(tout_D3, x_sim_D3,"r", "DisplayName","Simulink model");
xlabel("Time [s]")
ylabel("x [m]")
xlim([0 3.8]);
ylim([0.489 0.511])
title("Carraige position (x [m]) vs time (t [s]) ")
legend 


figure
plot(tout_D3, phi_sim_D3,"r", "DisplayName","Simulink model");
xlabel("Time [s]")
ylabel("phi [rad]")
xlim([0 3.8]);
ylim([-2.24 -0.868])
title("Milling head angle (phi [rad]) vs time (t [s]) ")
legend


%D3 f and g)


% M0*q1_ddot + D0*q1_dot + (k0 + k0_np)*q1 = f(t)


x_0 = 0.5;
phi_0 = -1.568; 
kPD=380;

s=tf('s');

syms t s 


M_phi = 30*sin(w2*t);


M0= [(mh+mc) , -mh*L23*sin(phi_0-phi_h3);
    -mh*L23*sin(phi_0-phi_h3) , Jh2];


D0=[(dPD + dx), 0;
    0 , d_phi];


K0=[kPD , 0;
    0, -mh*g*L23*sin(phi_0-phi_h3) + k_phi];

K0_np=[0,0;
    0,0];

f_t=[0;
    M_phi];

fs = laplace(f_t, t , s);


Ms = laplace(M_phi, t, s);

q_s = (M0*s^2 + D0*s + K0)\fs;

Gs= q_s/Ms;



G1_sym = Gs(1);



G2_sym = Gs(2); 

% Convert symbolic expressions to MATLAB transfer function (tf) objects
% (formatting)

[num1, den1] = numden(G1_sym);
G1 = tf(sym2poly(num1), sym2poly(den1));

[num2, den2] = numden(G2_sym);
G2 = tf(sym2poly(num2), sym2poly(den2));

figure
b1 = bodeplot(G1);
b1.XLabel.String = "Excitation frequency (\Omega)";
b1.YLabel.String = {"Gain |G_1(j\Omega)|", "Phase \angleG_1(j\Omega)"};
b1.Title.String = "Bode plot G_1";

figure
b2 = bodeplot(G2);
b2.XLabel.String = "Excitation frequency (\Omega)";
b2.YLabel.String = {"Gain |G_2(j\Omega)|", "Phase \angleG_2(j\Omega)"};
b2.Title.String = "Bode plot G_2";


%3)g) 

gain_G1_w2 = abs(freqresp(G1, w2))
gain_G2_w2 = abs(freqresp(G2, w2))