clc
clear all
close all
warning off


% Load mode shapes
%modeShapes = readtable("Tapered_Beam_ModeShapes.xlsx");
%modeShapes = readtable("ModeShapes2.xlsx");
%modeShapes = readtable("DCVC_ModeShapes.xlsx");
modeShapes = readtable("DCVC_centerline_modes.xlsx");


l = modeShapes.x(end);      % m
x = modeShapes.x;           % m


num_modes = size(modeShapes,2)-1;

% basis functions
phi = zeros(length(x),num_modes);

%str = ["1"];

% Cantelever beam modes

for i = 1:num_modes

    phi(:,i) = get_basis(x,l,i);
    
%     figure(1)
%     hold on
%     plot(phi(:,i))
%     str = [str; num2str(i+1)]


end

% figure(1)
% grid on
% title("Mode shapes for cantelever beam")
% xlabel("x")
% ylabel("w")
% legend(str)
% hold off



% weight matrix
wt = zeros(num_modes);

for i = 1:num_modes
    
    tap_mode(:,i) = table2array(modeShapes(:,i+1));
    
    % Best fit using LSR
    wt(:,i) = phi\tap_mode(:,i);        
    error(i) = norm(tap_mode(:,i) - phi*wt(:,i));
    per_error(i) = error(i)/norm(tap_mode(:,i))*100;
    
end

res = 20;

figure(2)
hold on
grid on
title('Mode shapes')
plot(x(1:res:end),tap_mode((1:res:end),1:5),'--');
app_modes = phi*wt;
plot(x(1:res:end), app_modes((1:res:end),1:5),'-*');
xlabel('x in m')
ylabel('w in m')
legend('- actual', '* approx')

figure(3)
hold on
grid on
title('Approximation error')
stem(per_error);
xlabel('mode no.')
ylabel('MSE (%)')


figure(4)
hold on
grid on
title('Mode shapes')
plot(x(1:res:end),tap_mode((1:res:end),6:end),'--');
app_modes = phi*wt;
plot(x(1:res:end), app_modes((1:res:end),6:end),'-*');
xlabel('x in m')
ylabel('w in m')
legend('- actual', '* approx')
hold off

[U S V] = svd(wt, "econ");

figure(5)
title('Mode significance')
xlabel('mode no.')
ylabel('Singular value %');
stem(diag(S)/norm(diag(S))*100);

% function basis = get_basis(x,l,i)
%     % Ritz method power law
%     a = x/l;
%     basis = a.^(i+1).*(2+i-i*a)/(i*(1+i)*(2+i)); 
% 
% end


% function basis = get_basis(x,l,i)
%     % Galerkens method power law
%     a = x/l;
%     basis = a.^(i+1); 
% 
% end

function basis = get_basis(x,l,i)
    % Galerkens method power law 1
    a = x/l;
    basis = a.^(i+1).*(6+i^2*(1-a).^2+i*(5-6*a+a.^2))/(i*(i+1)*(i+2)*(i+3)); 

end