clc
clear all
close all

load freq.mat;
sp_pnts = readtable("DCVC Spline data.xlsx", Sheet="Sheet2");
sp_pnts = table2array(sp_pnts);

counter = 1;
for j=1:2:2*length(f)
    sp_data(:,1,counter) =  sp_pnts(:,j);       % xdata
    sp_data(:,2,counter) = sp_pnts(:,j+1);      % ydata
    counter = counter + 1;
end

for j=1:2%length(f)

    xx = 1:0.1:sp_data(end,1,j);
    sp_fit = makima(sp_data(:,1,j), sp_data(:,2,j), xx);
    str = "mode: " + num2str(j);

    figure(1)
    hold on
    grid on
    plot(sp_data(:,1,j),sp_data(:,2,j), '*')
    plot(xx, sp_fit, LineStyle="--", LineWidth=2, DisplayName=str)

end

title('Spline fit DCVC mode Shapes')
xlabel('mm')
ylabel('mm')
legend
hold off