%% BP Reconstruction

nmid = 'VIK';
ebb3 = load(['/Users/ahans/Documents/PhD/DATA/Model/' nmid '20/interim_' nmid '_v5/bpg_pos22_psd1_ebb3_dnm1_vst1_dep1_' nmid '.mat']);
%psd4 = load(['/Users/ahans/Documents/PhD/DATA/Model/' nmid '20/interim_' nmid '_v5/bpg_pos22_psd4_ebb0_dnm1_vst1_dep1_' nmid '.mat']);
psd5 = load(['/Users/ahans/Documents/PhD/DATA/Model/' nmid '20/interim_' nmid '_v5/bpg_pos22_psd5_ebb0_dnm1_vst1_dep1_' nmid '.mat']);
psd6 = load(['/Users/ahans/Documents/PhD/DATA/Model/' nmid '20/interim_' nmid '_v5/bpg_pos22_psd6_ebb0_dnm1_vst1_dep1_' nmid '.mat']);
time_mly = psd5.time_mly;

% low-pass filter for WB
Fs = 1/(30*24*3600); % Sampling frequency in Hz (monthly)
Fc_lp = 1/(5*365*24*3600); % Cutoff frequency in Hz
[b, a] = butter(2, Fc_lp/(Fs/2), 'low'); % 2nd-order low-pass filter
bpa_wb300_orig_lp = filtfilt(b, a, psd5.bpa_wb300_mly_orig);
bpa_wb500_orig_lp = filtfilt(b, a, psd5.bpa_wb500_mly_orig);
%psd4.bpa_wb300_lp = filtfilt(b, a, psd4.bpa_wb300_mly);
psd5.bpa_wb300_lp = filtfilt(b, a, psd5.bpa_wb300_mly);
psd6.bpa_wb300_lp = filtfilt(b, a, psd6.bpa_wb300_mly);
%psd4.bpa_wb500_lp = filtfilt(b, a, psd4.bpa_wb500_mly);
psd5.bpa_wb500_lp = filtfilt(b, a, psd5.bpa_wb500_mly);
psd6.bpa_wb500_lp = filtfilt(b, a, psd6.bpa_wb500_mly);

% high-pass filter for EB
Fc_hp = 1/(2*365*24*3600); % Cutoff frequency in Hz
[b, a] = butter(1, Fc_hp/(Fs/2), 'high'); % 1st-order high-pass filter
bpa_eb300_orig_hp = filtfilt(b, a, ebb3.bpa_eb300_mly_orig);
bpa_eb500_orig_hp = filtfilt(b, a, ebb3.bpa_eb500_mly_orig);
ebb3.bpa_eb300_hp = filtfilt(b, a, ebb3.bpa_eb300_mly);
ebb3.bpa_eb500_hp = filtfilt(b, a, ebb3.bpa_eb500_mly);

% cutting half the filter length in the beginning and end
bpa_wb300_orig_lp = bpa_wb300_orig_lp(31:end-30);
bpa_wb500_orig_lp = bpa_wb500_orig_lp(31:end-30);
%psd4.bpa_wb300_lp = psd4.bpa_wb300_lp(31:end-30);
psd5.bpa_wb300_lp = psd5.bpa_wb300_lp(31:end-30);
psd6.bpa_wb300_lp = psd6.bpa_wb300_lp(31:end-30);
%psd4.bpa_wb500_lp = psd4.bpa_wb500_lp(31:end-30);
psd5.bpa_wb500_lp = psd5.bpa_wb500_lp(31:end-30);
psd6.bpa_wb500_lp = psd6.bpa_wb500_lp(31:end-30);
bpa_eb300_orig_hp = bpa_eb300_orig_hp(13:end-12);
bpa_eb500_orig_hp = bpa_eb500_orig_hp(13:end-12);
ebb3.bpa_eb300_hp = ebb3.bpa_eb300_hp(13:end-12);
ebb3.bpa_eb500_hp = ebb3.bpa_eb500_hp(13:end-12);

% plotting
col1 = [255 193 37]./255; % psd a
col2 = [180 90 50]./255; % psd b
col3 = [115 185 190]./255; % ebb, alternative colour: 121 205 205, 0 191 255 or 0 178 238
figure()
t = tiledlayout(2,2,'TileSpacing','compact','Padding','compact');
nexttile
h(1) = plot(time_mly(31:end-30),bpa_wb300_orig_lp,'k','LineWidth',5);
hold on
h(3) = plot(time_mly(31:end-30),psd6.bpa_wb300_lp,'LineWidth',3,'Color',col2);
h(2) = plot(time_mly(31:end-30),psd5.bpa_wb300_lp,'LineWidth',3,'Color',col1);
%h(2) = plot(time_mly(31:end-30),psd4.bpa_wb300_lp,'LineWidth',3);
ylim([-0.0151 0.011])
xticks(datenum(1985:5:2020,1,1))
datetick('x','keepticks')
xlim([time_mly(31) time_mly(end-30)])
set(gca,'FontSize',20)
title('WBb5, low-pass filtered','FontWeight','normal')
legend(h,'Model truth','bpg-psd #4a','bpg-psd #4b','Location','southwest')
legend box off
text(0, 1.01, '(a)', 'Units','normalized', 'FontSize',20, 'HorizontalAlignment','left', 'VerticalAlignment','bottom')

nexttile
plot(time_mly(13:end-12),bpa_eb300_orig_hp,'k','LineWidth',5)
hold on
plot(time_mly(13:end-12),ebb3.bpa_eb300_hp,'Color',col3,'LineWidth',3)
ylim([-0.018 0.024])
xticks(datenum(2014:2:2024,1,1))
datetick('x','keepticks')
xlim([datenum(2013,1,1) time_mly(end-12)])
title('EBb2, high-pass filtered','FontWeight','normal')
legend('Model truth','bpg-ebb #2')
legend box off
set(gca,'FontSize',20)
text(0, 1.01, '(b)', 'Units','normalized', 'FontSize',20, 'HorizontalAlignment','left', 'VerticalAlignment','bottom')

nexttile
plot(time_mly(31:end-30),bpa_wb500_orig_lp,'k','LineWidth',5)
hold on
plot(time_mly(31:end-30),psd6.bpa_wb500_lp,'LineWidth',3,'Color',col2)
plot(time_mly(31:end-30),psd5.bpa_wb500_lp,'LineWidth',3,'Color',col1)
%plot(time_mly(31:end-30),psd4.bpa_wb500_lp,'LineWidth',3)
ylim([-0.0151 0.011])
xticks(datenum(1985:5:2020,1,1))
datetick('x','keepticks')
xlim([time_mly(31) time_mly(end-30)])
set(gca,'FontSize',20)
title('WBb6, low-pass filtered','FontWeight','normal')
text(0, 1.01, '(c)', 'Units','normalized', 'FontSize',20, 'HorizontalAlignment','left', 'VerticalAlignment','bottom')

nexttile
plot(time_mly(13:end-12),bpa_eb500_orig_hp,'k','LineWidth',5)
hold on
plot(time_mly(13:end-12),ebb3.bpa_eb500_hp,'Color',col3,'LineWidth',3)
ylim([-0.018 0.024])
xticks(datenum(2014:2:2024,1,1))
datetick('x','keepticks')
xlim([datenum(2013,1,1) time_mly(end-12)])
title('EBb3, high-pass filtered','FontWeight','normal')
set(gca,'FontSize',20)
text(0, 1.01, '(d)', 'Units','normalized', 'FontSize',20, 'HorizontalAlignment','left', 'VerticalAlignment','bottom')

ylabel(t,'Bottom pressure [dbar]','FontSize',25)
set(gcf,'Position',[2 50 1400 720])

% --- related statistics (for text) ---
% bottom pressure trends for psd 0 ebr 0 (-> original data)
bp_orig = load('/Users/ahans/Documents/PhD/DATA/Model/VIK20/interim_VIK_v5/bpg_pos22_psd0_ebb0_dnm1_vst1_dep1_VIK.mat');
bp_orig.mdl_eb300 = fitlm(bp_orig.time_mly(bp_orig.time_mly>=datenum(1994,1,1)), bp_orig.bpa_eb300_mly(bp_orig.time_mly>=datenum(1994,1,1)));
bp_orig.mdl_eb500 = fitlm(bp_orig.time_mly(bp_orig.time_mly>=datenum(1994,1,1)), bp_orig.bpa_eb500_mly(bp_orig.time_mly>=datenum(1994,1,1)));
bp_orig.mdl_wb300 = fitlm(bp_orig.time_mly(bp_orig.time_mly>=datenum(1994,1,1)), bp_orig.bpa_wb300_mly(bp_orig.time_mly>=datenum(1994,1,1)));
bp_orig.mdl_wb500 = fitlm(bp_orig.time_mly(bp_orig.time_mly>=datenum(1994,1,1)), bp_orig.bpa_wb500_mly(bp_orig.time_mly>=datenum(1994,1,1)));

bp_orig.slope_per_year_eb300 = bp_orig.mdl_eb300.Coefficients.Estimate(2) * 365.25; % in dbar/year
bp_orig.slope_per_year_eb500 = bp_orig.mdl_eb500.Coefficients.Estimate(2) * 365.25;
bp_orig.slope_per_year_wb300 = bp_orig.mdl_wb300.Coefficients.Estimate(2) * 365.25;
bp_orig.slope_per_year_wb500 = bp_orig.mdl_wb500.Coefficients.Estimate(2) * 365.25;
bp_orig.slope_delta_300 = abs(bp_orig.slope_per_year_eb300 - bp_orig.slope_per_year_wb300);
bp_orig.slope_delta_500 = abs(bp_orig.slope_per_year_eb500 - bp_orig.slope_per_year_wb500);
