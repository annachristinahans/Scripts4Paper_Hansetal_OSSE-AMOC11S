%% - Overview of climatological gradients for McCarthy 2015 interpolation (mhp-vst_option = 1)

% --- loading ---
nmid = 'VIK';
load(['/Users/ahans/Documents/PhD/DATA/Model/' nmid '20/interim_' nmid '_v5/mhp_dTdp_dSdp.mat']);

load('romaO.mat');
idx = round(linspace(1, size(romaO,1), 12));
cmap12 = romaO(idx, :);

% --- plotting ---
% as function of pressure
figure()
t = tiledlayout(1,4,'TileSpacing','compact','Padding','compact');

nexttile
for i = 1:12
    plot(dTdp_wb(:,i),pres_ddp(1,:),'Color',cmap12(i,:),'LineWidth',2)
    hold on
end
axis ij
set(gca,'FontSize',13)
ylim([0 1200])
xlim([-0.3 0.01])
hold on
yline(200,'k')
xline(-0.1,'k')
title('WB4 mooring','FontWeight','normal')
ylabel('Pressure [dbar]')
xlabel('dT/dp [°C dbar^-^1]')
text(0, 1.01, '(a)', 'Units','normalized', 'FontSize',13, 'HorizontalAlignment','left', 'VerticalAlignment','bottom')

nexttile
for i = 1:12
    plot(dTdp_eb(:,i),pres_ddp(2,:),'Color',cmap12(i,:),'LineWidth',2)
    hold on
end
axis ij
set(gca,'FontSize',13)
ylim([0 1200])
xlim([-0.3 0.01])
hold on
yline(200,'k')
xline(-0.1,'k')
title('EB1 mooring','FontWeight','normal')
xlabel('dT/dp [°C dbar^-^1]')
text(0, 1.01, '(b)', 'Units','normalized', 'FontSize',13, 'HorizontalAlignment','left', 'VerticalAlignment','bottom')

nexttile
for i = 1:12
    plot(dSdp_wb(:,i),pres_ddp(1,:),'Color',cmap12(i,:),'LineWidth',2)
    hold on
end
axis ij
set(gca,'FontSize',13)
ylim([0 1200])
xlim([-0.03 0.22])
hold on
yline(200,'k')
xline(0.02,'k')
xline(-0.02,'k')
title('WB4 mooring','FontWeight','normal')
xlabel('dS/dp [psu dbar^-^1]')
text(0, 1.01, '(c)', 'Units','normalized', 'FontSize',13, 'HorizontalAlignment','left', 'VerticalAlignment','bottom')

nexttile
for i = 1:12
    plot(dSdp_eb(:,i),pres_ddp(2,:),'Color',cmap12(i,:),'LineWidth',2)
    hold on
end
axis ij
set(gca,'FontSize',13)
ylim([0 1200])
xlim([-0.03 0.22])
hold on
yline(200,'k')
xline(0.02,'k')
xline(-0.02,'k')
title('EB1 mooring','FontWeight','normal')
xlabel('dS/dp [psu dbar^-^1]')
text(0, 1.01, '(d)', 'Units','normalized', 'FontSize',13, 'HorizontalAlignment','left', 'VerticalAlignment','bottom')

colormap(cmap12)
cb = colorbar;
cb.Layout.Tile = 'east';
cb.Ticks = 0+1/24:1/12:1;
cb.TickLabels = {'Jan','Feb','Mar','Apr','May','Jun','Jul','Aug','Sep','Oct','Nov','Dec'};
cb.TickLength = 0;
set(gcf,'Position',[300 100 931 323])
