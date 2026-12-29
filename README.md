# Scripts4Paper_Hansetal_OSSE-AMOC11S
Scripts used in: "Evaluating AMOC Transport Estimates at 11°S by Mimicking Observational Methods in an Ocean Model"

These are the scripts used for the analyses and figures in Hans et al. (2026) "Evaluating AMOC Transport Estimates at 11°S by Mimicking Observational Methods in an Ocean Model". The study mimics an observational array at 11°S in a high-resolution ocean model to assess the ability of the array to compute the temporal variability of the Atlantic Meridional Overturning Circulation (AMOC). Accordingly, an observing system simulation experiment is carried out. Various observational approaches are tested based on subsampled bottom pressure recorders (-> zonal bottom pressure gradient (BPG) method), subsampled moored temperature and salinity sensors (-> moored hydrographic pressure profile (MHP) method), and subsampled inverted echo sounders.


## Overview of the provided scripts:

1. To compute bottom pressure and geostrophic transport from the model output:

  - gen_bp.sh
  - gen_geostrophy.sh 

2. To subsample the different observational strategies from the model data:

  - cut_ModelTruth.m  
  - f_cut_BPGmethod.m  
  - run_f_cut_BPGmethod.m  
    requires:  
    f_cut_MHPmethod(2,2,0,1,0,1,1,'')  
    f_cut_MHPmethod(2,3,0,1,0,1,1,'')  
    f_cut_MHPmethod(2,0,1,1,0,1,1,'')  
  - f_cut_MHPmethod.m  
  - run_f_cut_MHPmethod.m  
    requires:  
    f_cut_BPGmethod(2,2,2,1,0,1,1,4,'')  

3. To compute statistics comparing observational strategies to the model truth:

  - f_stats_calc.m  
  - f_stats_BPGmethod.m  
  - run_f_stats_BPGmethod.m  
  - f_stats_MHPmethod.m  
  - run_f_stats_MHPmethod.m

4. To generate figures for the manuscript:

  - plot_Figure_1.m (first run cut_TRACOS_Vsection.m)  
  - plot_Figure_2.m  
  - plot_Figure_3.m  
  - plot_Figure_4.m  
  - plot_Figure_5.m  
  - plot_Figure_6.m (first run cut_TRACOS_Vsection.m)  
  - plot_Figure_D1.m
  - plot_Figure_D2.m
  - plot_Figure_D3.m
  - plot_Figure_E1.m

extra. To additionally subsample inverted echo sounders and generate additional figures:

  - cut_IEStest.m
  - plot_Figure_IES.m
  - plot_Figure_mhp_sur.m
  - plot_Figure_VIK_INA_comp.m


## Additional remarks:
For 1), CDFTOOLS is required. For 2) the seawater library is required. For 4), the colour maps cmocean and Scientific colour maps are required. All references are given in the manuscript. Except for the two bash files, the code is written in MATLAB_R2021b.

The scripts require the following data sets ([link to data](https://hdl.handle.net/20.500.12085/f72c4932-6132-4f98-a7c1-2cdd9c1c377f)):  
  - 1_VIKING20X.L46-KFS003_1d_${YYYY}0101_${YYYY}1231_detrendedSSH_11S_box.nc  
  - 1_VIKING20X.L46-KFS003_1d_${YYYY}0101_${YYYY}1231_grid_T_11S_box.nc  
  - 1_VIKING20X.L46-KFS003_1d_${YYYY}0101_${YYYY}1231_grid_U_11S_box.nc  
  - 1_VIKING20X.L46-KFS003_1d_${YYYY}0101_${YYYY}1231_grid_V_11S_box.nc  
  - 1_VIKING20X.L46-KFS003_mesh_mask_11S_box.nc
