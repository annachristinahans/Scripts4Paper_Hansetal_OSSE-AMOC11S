%% Figure 2 - Comparing AMOCg in VIKING20X and INALT20

% --- loading and preparing data ---
vik.lon = ncread('/Users/ahans/Documents/Paper_Hummels_DWBC/VIKING20X/1_mesh_mask.nc','nav_lon');
vik.lat = ncread('/Users/ahans/Documents/Paper_Hummels_DWBC/VIKING20X/1_mesh_mask.nc','nav_lat');

vik_vg = load('/Users/ahans/Documents/PhD/DATA/Model/VIK20/interim_VIK_v5/vg_1100S_VIK.mat');
vik_v = load('/Users/ahans/Documents/PhD/DATA/Model/VIK20/interim_VIK_v5/v_1100S_VIK.mat');
%vik_ek = load('/Users/ahans/Documents/PhD/DATA/Model/VIK20/interim_VIK_v5/TEk_1100S_VIK.mat');
ina_vg = load('/Users/ahans/Documents/PhD/DATA/Model/INA20/interim_INA_v5/vg_1100S_INA.mat');
ina_v = load('/Users/ahans/Documents/PhD/DATA/Model/INA20/interim_INA_v5/v_1100S_INA.mat');
%ina_ek = load('/Users/ahans/Documents/PhD/DATA/Model/INA20/interim_INA_v5/TEk_1100S_INA.mat');

% averaging to monthly values
[yy,mm,~] = datevec(vik_v.time);
time_mly_vik = unique(datenum(yy,mm,15));
for i = 1:length(time_mly_vik)
    vik_v.psi_mly(:,i) = mean(vik_v.psi(:,datenum(yy,mm,15)==time_mly_vik(i)),2);
    vik_vg.psig_mly(:,i) = mean(vik_vg.psig(:,datenum(yy,mm,15)==time_mly_vik(i)),2);
end
[vik_v.AMOC_mly,vik_v.zmax_mly] = max(vik_v.psi_mly,[],1,'omitnan');
[vik_vg.AMOCg_mly,vik_vg.zmax_mly] = max(vik_vg.psig_mly,[],1,'omitnan');
disp(['Mean AMOC overturning depth in VIK: ' num2str(mean(vik_v.dep_grid(vik_v.zmax_mly))) ' m'])
disp(['Mean AMOCg overturning depth in VIK: ' num2str(mean(vik_v.dep_grid(vik_vg.zmax_mly))) ' m'])

[yy,mm,~] = datevec(ina_v.time);
time_mly_ina = unique(datenum(yy,mm,15));
for i = 1:length(time_mly_ina)
    ina_v.psi_mly(:,i) = mean(ina_v.psi(:,datenum(yy,mm,15)==time_mly_ina(i)),2);
    ina_vg.psig_mly(:,i) = mean(ina_vg.psig(:,datenum(yy,mm,15)==time_mly_ina(i)),2);
end
[ina_v.AMOC_mly,ina_v.zmax_mly] = max(ina_v.psi_mly,[],1,'omitnan');
[ina_vg.AMOCg_mly,ina_vg.zmax_mly] = max(ina_vg.psig_mly,[],1,'omitnan');
disp(['Mean AMOC overturning depth in INA: ' num2str(mean(ina_v.dep_grid(ina_v.zmax_mly))) ' m'])
disp(['Mean AMOCg overturning depth in INA: ' num2str(mean(ina_v.dep_grid(ina_vg.zmax_mly))) ' m'])

% filtering
Fs = 1/(30*24*3600); % Sampling frequency in Hz (monthly)
Fc_lp = 1/(5*365*24*3600); % Cutoff frequency in Hz
[b, a] = butter(2, Fc_lp/(Fs/2), 'low'); % 1st-order low-pass filter
vik_vg.AMOCg_lp = filtfilt(b, a, vik_vg.AMOCg_mly - mean(vik_vg.AMOCg_mly));
ina_vg.AMOCg_lp = filtfilt(b, a, ina_vg.AMOCg_mly - mean(ina_vg.AMOCg_mly));
Fc_hp = 1/(2*365*24*3600); % Cutoff frequency in Hz
[b, a] = butter(1, Fc_hp/(Fs/2), 'high'); % 1st-order low-pass filter
vik_vg.AMOCg_hp = filtfilt(b, a, vik_vg.AMOCg_mly);
ina_vg.AMOCg_hp = filtfilt(b, a, ina_vg.AMOCg_mly);

vik_vg.AMOCg_lp = vik_vg.AMOCg_lp(31:end-30);
ina_vg.AMOCg_lp = ina_vg.AMOCg_lp(31:end-30);
vik_vg.AMOCg_hp = vik_vg.AMOCg_hp(13:end-12);
ina_vg.AMOCg_hp = ina_vg.AMOCg_hp(13:end-12);

% computing linear trends since 1994
vik_v.mdl = fitlm(time_mly_vik(time_mly_vik>=datenum(1994,1,1)), vik_v.AMOC_mly(time_mly_vik>=datenum(1994,1,1)).*1e-6);
vik_v.slope_per_decade = vik_v.mdl.Coefficients.Estimate(2) * 365.25 * 10;
disp(['AMOC trend p-value in VIK: ' num2str(vik_v.mdl.Coefficients.pValue(2))]) % should be smaller than 0.05

vik_vg.mdl = fitlm(time_mly_vik(time_mly_vik>=datenum(1994,1,1)), vik_vg.AMOCg_mly(time_mly_vik>=datenum(1994,1,1)).*1e-6);
vik_vg.slope_per_decade = vik_vg.mdl.Coefficients.Estimate(2) * 365.25 * 10;
disp(['AMOCg trend p-value in VIK: ' num2str(vik_vg.mdl.Coefficients.pValue(2))])

ina_v.mdl = fitlm(time_mly_ina(time_mly_ina>=datenum(1994,1,1)), ina_v.AMOC_mly(time_mly_ina>=datenum(1994,1,1)).*1e-6);
ina_v.slope_per_decade = ina_v.mdl.Coefficients.Estimate(2) * 365.25 * 10;
disp(['AMOC trend p-value in INA: ' num2str(ina_v.mdl.Coefficients.pValue(2))])

ina_vg.mdl = fitlm(time_mly_ina(time_mly_ina>=datenum(1994,1,1)), ina_vg.AMOCg_mly(time_mly_ina>=datenum(1994,1,1)).*1e-6);
ina_vg.slope_per_decade = ina_vg.mdl.Coefficients.Estimate(2) * 365.25 * 10;
disp(['AMOCg trend p-value in INA: ' num2str(ina_vg.mdl.Coefficients.pValue(2))])
%%
% --- plotting ---
figure()
col_vik = [40, 124, 142]./255;
col_ina = [231, 111, 81]./255;
tiledlayout(3,3,'TileSpacing','compact','Padding','compact')
nexttile(1,[1,2])
plot(time_mly_vik,vik_vg.AMOCg_mly.*1e-6,'Color',col_vik,'LineWidth',2)
hold on
plot(time_mly_ina,ina_vg.AMOCg_mly.*1e-6,'Color',col_ina,'LineWidth',2)
ax = gca;
ax.XTick = datenum(1980,1,1):365.25*5:datenum(2023,1,1);
ax.XTickLabel = {'1980','1985','1990','1995','2000','2005','2010','2015','2020'};
xlim([time_mly_vik(1) time_mly_vik(end)])
ylabel('AMOC_g [Sv]')
set(gca,'FontSize',15)
text(0.005, 0.99, '(a)', 'Units','normalized', 'FontSize',15, 'HorizontalAlignment','left', 'VerticalAlignment','top')

nexttile(3,[1,1])
m_proj('mercator','lat',[-71 73],'lon',[-180 180]);
m_coast('patch',[.7 .7 .7],'edgecolor','none');
hold on
m_plot([-38 14],[-11 -11],'k:','LineWidth',4)
m_plot([-70 -70],[-63 10],'Color',col_ina,'LineWidth',3)
m_plot([-70 70],[10 10],'Color',col_ina,'LineWidth',3)
m_plot([70 70],[-63 10],'Color',col_ina,'LineWidth',3)
m_plot([-70 70],[-63 -63],'Color',col_ina,'LineWidth',3)
m_plot(vik.lon(1,:),vik.lat(1,:),'Color',col_vik,'LineWidth',3)
m_plot(vik.lon(end,:),vik.lat(end,:),'Color',col_vik,'LineWidth',3)
m_plot(vik.lon(:,1),vik.lat(:,1),'Color',col_vik,'LineWidth',3)
m_plot(vik.lon(:,end),vik.lat(:,end),'Color',col_vik,'LineWidth',3)
m_text(75,-55, 'INALT20', 'FontSize', 15, 'Color', [175, 75, 55]./255,'FontWeight','bold')
m_text(35,52, 'VIKING20X', 'FontSize', 15, 'Color', [25, 85, 100]./255,'FontWeight','bold')
%m_text(-68,-11, '11S', 'FontSize', 10, 'Color','k')
m_grid('Fontsize',15,'linestyle','none','ticklen',1e-3);
m_text(-170, 65, '(b)','FontSize',15,'Color','k')

nexttile(4,[1,3])
plot(time_mly_vik(13:end-12),vik_vg.AMOCg_hp.*1e-6,'Color',col_vik,'LineWidth',3)
hold on
plot(time_mly_ina(13:end-12),ina_vg.AMOCg_hp.*1e-6,'Color',col_ina,'LineWidth',3)
ax = gca;
ax.XTick = datenum(2010,1,1):365.25*2:datenum(2019,1,1);
ax.XTickLabel = {'2010','2012','2014','2016','2018'};
xlim([datenum(2009,1,1) time_mly_ina(end-12)])
ylabel('AMOC_g'' [Sv]')
title('2-year high-pass filtered','FontWeight','normal')
set(gca,'FontSize',15)
text(0.005, 0.99, '(c)', 'Units','normalized', 'FontSize',15, 'HorizontalAlignment','left', 'VerticalAlignment','top')


nexttile(7,[1,3])
plot(time_mly_vik(31:end-30),vik_vg.AMOCg_lp.*1e-6,'Color',col_vik,'LineWidth',3)
hold on
plot(time_mly_ina(31:end-30),ina_vg.AMOCg_lp.*1e-6,'Color',col_ina,'LineWidth',3)
yline(0)
ax = gca;
ax.XTick = datenum(1985,1,1):365.25*5:datenum(2023,1,1);
ax.XTickLabel = {'1985','1990','1995','2000','2005','2010','2015','2020'};
xlim([time_mly_vik(31) time_mly_vik(end-30)])
ylabel('AMOC_g'' [Sv]')
title('5-year low-pass filtered','FontWeight','normal')
set(gca,'FontSize',15)
text(0.005, 0.99, '(d)', 'Units','normalized', 'FontSize',15, 'HorizontalAlignment','left', 'VerticalAlignment','top')

set(gcf,'Position',[100 100 1000 600])

% --- some more stats ---
corr(vik_vg.AMOCg_mly(1:find(time_mly_vik==time_mly_ina(end)))',ina_vg.AMOCg_mly')
corr(vik_vg.AMOCg_hp(1:length(ina_vg.AMOCg_hp))',ina_vg.AMOCg_hp')
corr(vik_vg.AMOCg_lp(1:length(ina_vg.AMOCg_lp))',ina_vg.AMOCg_lp')
