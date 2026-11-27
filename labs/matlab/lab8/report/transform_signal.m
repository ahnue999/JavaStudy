
function [x_shift, x_reverse, x_compress, x_expand, n_shift, n_reverse, n_compress, n_expand] = transform_signal(x, n, n0, a, b)

% Check input
if length(x) ~= length(n)
    error('x and n must have the same length');
end

% 1) x[n-n0]
n_shift = n + n0;
x_shift = x;

% 2) x[-n]
n_reverse = -fliplr(n);
x_reverse = fliplr(x);

% 3) x[an]  (compression)
n_compress = n;
x_compress = zeros(size(n));

for k = 1:length(n)
    idx = a*n(k);

    if idx == round(idx) && any(n == idx)
        x_compress(k) = x(n == idx);
    end
end

% 4) x[bn]  (expansion)
n_expand = n;
x_expand = zeros(size(n));

for k = 1:length(n)
    idx = b*n(k);

    if idx == round(idx) && any(n == idx)
        x_expand(k) = x(n == idx);
    end
end

end

