x = [1 2 3 4 5];
n = -2:2;

n0 = 1;
a = 2;
b = 0.5;

[xsh,xrev,xcom,xexp,n1,n2,n3,n4] = transform_signal(x,n,n0,a,b);

figure;

subplot(4,1,1);
stem(n1,xsh);
title('x[n-n0]');
grid on;

subplot(4,1,2);
stem(n2,xrev);
title('x[-n]');
grid on;

subplot(4,1,3);
stem(n3,xcom);
title('x[an]');
grid on;

subplot(4,1,4);
stem(n4,xexp);
title('x[bn]');
grid on;


function [x_shift, x_reverse, x_compress, x_expand, n_shift, n_reverse, n_compress, n_expand] = ...
          transform_signal(x, n, n0, a, b)

    n_shift = n + n0;
    x_shift = x;

    n_reverse = -fliplr(n);
    x_reverse = fliplr(x);

    n_compress = n;
    x_compress = zeros(size(n));

    for k = 1:length(n)
        i = a*n(k);

        if i == round(i) && any(n == i)
            x_compress(k) = x(n == i);
        end
    end

    n_expand = n;
    x_expand = zeros(size(n));

    for k = 1:length(n)
        i = b*n(k);

        if i == round(i) && any(n == i)
            x_expand(k) = x(n == i);
        end
    end
end
