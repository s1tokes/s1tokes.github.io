clc;
clear all;

b = 1;     
ROI = 3;          
dx = 0.01;        
dy = 0.01;        
V0 = 1;         

x = -ROI:dx:ROI;
y = x;
[X, Y] = meshgrid(x, y);

V = X * 0;

[Phi, R] = cart2pol(X, Y);

for n = 1:2:150
    term = (2 * V0 / (n * pi)) * sin(n * Phi) .* ( (R <= b) .* (R / b).^n + (R > b) .* (b ./ R).^n );
    V = V + term;
    term = (2 * V0 / (n * pi)) * sin(n * (Phi + pi / 2)) .* ( (R <= b) .* (R / b).^n + (R > b) .* (b ./ R).^n );
    V = V + term;
end

figure();
contour(X, Y, V, 200, 'LineWidth', 3);
pbaspect([1 1 1]);
clim([-1 1]);
colorbar();
xlabel('x'); ylabel('y');
title('2D contour plot of the potential V');
