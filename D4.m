%4a)
coefficients = [1, 5.6, 230, 560, 1.2*10^4];

poles=roots(coefficients)


%4b)
s = tf("s");

G= (0.83*s^2 + 3.2*s + 120)/(s^4 + 5.6*s^3 + 230*s^2 + 560*s + 1.2*10^4);

impulseplot(G);
