clc, clearvars

lengthy = 10000000;
a = randi(5, 1, lengthy);

summ = 0;

for i = 1:lengthy
	if a(i) == 3
		summ = summ + 1;
	end
end

summ
if summ/lengthy > .2
	disp("wow!")
end
