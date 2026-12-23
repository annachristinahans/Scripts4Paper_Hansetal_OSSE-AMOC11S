%% RUN function to cut INALT/VIKING AMOCg transport based on zonal bottom pressure gradients (BPG) on nesh

% define combinations of options to be run
psd_option = [0 1 2 31 32 33 34 0 1 0 0 0 0 0 0 0 0 0 0 0 0 5 6 1 4];
ebb_option =     [0 0 0 0 0 0 0 1 1 0 0 0 0 0 0 0 0 0 0 0 2 0 0 3 0];
dnm_option =     [1 1 1 1 1 1 1 1 1 2 3 1 1 1 1 1 1 1 1 1 1 1 1 1 1];
vst_option =     [1 1 1 1 1 1 1 1 1 1 1 2 3 4 1 1 3 2 5 5 1 1 1 1 1];
dep_option =     [1 1 1 1 1 1 1 1 1 1 1 1 1 1 2 3 4 4 4 5 1 1 1 1 1];

% cut BPG Method for all defined combinations
for i = 1:length(psd_option)
    f_cut_BPGmethod(2,2,2,psd_option(i),ebb_option(i),dnm_option(i),vst_option(i),dep_option(i),'')
    disp([num2str(i) ' out of ' num2str(length(psd_option)) ' done']) 
end
