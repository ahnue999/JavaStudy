x = [1, 4, 7, 9, 13, 20, 6, 7 ,8, 2]

reshape(x, [2,5])

%{
y = zeros(3);

for i = 1:3
	for j = 1:3
		y(i, j) = x(((i-1)*3)+j);
	end
end
y
%}
