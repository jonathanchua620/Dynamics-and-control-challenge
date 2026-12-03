%Question 2.a)
mh = 0.7;
g = -9.81;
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
    -pi/2
    ];

q1=[x1;
    phi1];

q1_dot= diff(q1);
q1_doubledot=diff(q1_dot);


M0= [(mh+mc) , -mh*L23*sin(phi-phi_h3);
    -mh*L23*sin(phi-phi_h3) , Jh2];


D0=[(-d_PD + d_x), 0;
    0 , -d_phi];


K0=[K_PD , 0;
    0 , -mh*g*L23*sin(phi-phi_h3) + k_phi];


K0_np=[0,0;
    0,0];

f_t=[0;
    M_phi];

f_t   ==   M0*q1_doubledot + D0*q1_dot + (K0 + K0_np)*q1 ;