mh = 0.7;
g = -9.81;
L23 = 0.05;
phi_h3 = (2/3)*pi;
phi_ref = (-1/2)*pi;
k_phi = 100;

lowerbound = -100;
upperbound = 100;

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