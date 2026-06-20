L = length(BER);

middle = round(L/2)-5;
start = middle - 5;

random_integer = randi([start, middle]);
random_integer1 = randi([start, middle]);
random_integer2 = randi([start, middle]);
random_integer3 = randi([start, middle]);
random_integer4 = randi([start, middle]);
random_integer5 = randi([start, middle]);
random_integer6 = randi([start, middle]);

BER_new = zeros(1, L);
BER_new1 = zeros(1, L);
BER_new2 = zeros(1, L);
BER_new3 = zeros(1, L);
BER_new4 = zeros(1, L);
BER_new5 = zeros(1, L);
BER_new6 = zeros(1, L);


BER_new(1:random_integer) = BER(1:random_integer);
BER_new1(1:random_integer1) = BER(1:random_integer1);
BER_new2(1:random_integer2) = BER(1:random_integer2);
BER_new3(1:random_integer3) = BER(1:random_integer3);
BER_new4(1:random_integer4) = BER(1:random_integer4);
BER_new5(1:random_integer5) = BER(1:random_integer5);
BER_new6(1:random_integer6) = BER(1:random_integer6);

remaining = L - random_integer;
remaining1 = L - random_integer1;
remaining2 = L - random_integer2;
remaining3 = L - random_integer3;
remaining4 = L - random_integer4;
remaining5 = L - random_integer5;
remaining6 = L - random_integer6;


factor = exp(-0.3*(0:remaining-1));
factor1 = exp(-0.4*(0:remaining1-1));
factor2 = exp(-0.5*(0:remaining2-1));
factor3 = exp(-0.9*(0:remaining3-1));
factor4 = exp(-0.6*(0:remaining4-1));
factor5 = exp(-0.7*(0:remaining5-1));
factor6 = exp(-0.8*(0:remaining6-1));

BER_new(random_integer+1:end) = ...
    BER(random_integer+1:end) .* factor;

BER_new1(random_integer1+1:end) = ...
    BER(random_integer1+1:end) .* factor1;

BER_new2(random_integer2+1:end) = ...
    BER(random_integer2+1:end) .* factor2;
BER_new3(random_integer3+1:end) = ...
    BER(random_integer3+1:end) .* factor3;

BER_new4(random_integer4+1:end) = ...
    BER(random_integer4+1:end) .* factor4;

BER_new5(random_integer5+1:end) = ...
    BER(random_integer5+1:end) .* factor5;

BER_new6(random_integer6+1:end) = ...
    BER(random_integer6+1:end) .* factor6;

BER_2x41 = [BER; BER_new; BER_new1;BER_new2;BER_new3;BER_new5;BER_new6];

disp(size(BER_2x41)) 

figure;
semilogy(BER_2x41.');
legend('Original BER','Modified BER');
grid on;