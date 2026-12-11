# \# Meandering Channel Cutoffs

# 

# This repository contains MATLAB scripts and processed datasets

# associated with the manuscript:

# 

# \*\*Universal Geomorphic Rules Govern Meandering Channel Cutoffs\*\*

# 

# by Wu et al.

# 

# The repository provides the data and scripts used to analyze

# cutoff geometry across different environments and reproduce

# the associated statistical and numerical modeling results.

# 

# \## 1. Observational Datasets

# 

# The compiled datasets contain geometric measurements of

# channel cutoffs from five different environments.

# 

# | Data file | Environment |

# |---|---|

# | `cutoffAllRivers6.mat` | Fluvial rivers |

# | `cutoffStat\_Tidal\_All2.mat` | Tidal channels |

# | `cutoffDeepwaterAll.mat` | Deepwater channels |

# | `cutoffStat\_IceAll2.mat` | Glacial meltwater channels |

# | `cutoffMarsAll2.mat` | Martian channels |

# 

# The datasets are stored as MATLAB structure arrays.

# 

# \## 2. Geomorphic Attributes

# 

# The following variables are compiled by `compileAllSystems.m`

# for the analysis of cutoff geometry.

# 

# | Variable | Description | Unit |

# |---|---|---|

# | `cfDn` | Normalized cutoff distance | Dimensionless |

# | `cfTheta` | Cutoff angle relative to valley direction | Degrees |

# | `cfP` | Normalized cutoff offset relative to the bend apex | Dimensionless |

# | `Sinu1` | Sinuosity of the bend containing the cutoff entrance | Dimensionless |

# | `Sinu2` | Sinuosity of the bend containing the cutoff exit | Dimensionless |

# | `cfRCn1` | Normalized radius of curvature of the upstream bend | Dimensionless |

# | `cfRCn2` | Normalized radius of curvature of the downstream bend | Dimensionless |

# | `grps` | Environmental group identifier | — |

# 

# Environmental group identifiers are assigned as follows:

# 

# | Group ID | Environment |

# |---|---|

# | 1 | Mars |

# | 2 | Glacial |

# | 3 | Deepwater |

# | 4 | Tidal |

# | 5 | Fluvial |

# 

# \## 3. MATLAB Scripts

# 

# | Script | Function |

# |---|---|

# | `compileAllSystems.m` | Compile cutoff metrics across all five environments |

# | `plotCutoffStat3.m` | Plot cutoff-distance distributions and geomorphic attributes |

# | `plotModelResults3.m` | Plot numerical modeling results |

# | `violinplot.m` | Generate violin plots |

# | `Violin.m` | Supporting class for violin plots |

# 

# \## 4. Reproducing the Figures

# 

# Download or clone this repository and set the repository

# folder as the current working directory in MATLAB.

# 

# \### Observational Results (Figure 3)

# 

# Run the following scripts sequentially:

# 

# ```matlab

# compileAllSystems

# plotCutoffStat3

# ```

# 

# \### Numerical Modeling Results (Figure 4)

# 

# Run:

# 

# ```matlab

# plotModelResults3

# ```

# 

# The numerical modeling plots are generated from the

# precomputed simulation results included in this repository.

# 

# \## 5. Numerical Modeling Data

# 

# The repository contains precomputed simulation outputs

# for the chute-cutoff-dominant (CC) and neck-cutoff-only (NC)

# end-member scenarios.

# 

# | Data files | Description |

# |---|---|

# | `ensembleSinuMigChute\*.mat` | Chute-cutoff-dominant simulation results |

# | `ensembleSinuMigNeck\*.mat` | Neck-cutoff-only simulation results |

# | `chute\_width-\*.mat` | Channel-belt width data for the CC scenario |

# | `neck\_width-\*.mat` | Channel-belt width data for the NC scenario |

# | `widthChute.mat` | Width-related results for the CC scenario |

# | `widthNeck.mat` | Width-related results for the NC scenario |

# | `heightProfiles.mat` | Profile data used in the modeling figures |

# 

# \## 6. Software Requirements

# 

# \- MATLAB

# \- Statistics and Machine Learning Toolbox

# 

# The supporting functions for violin plots are included

# in the repository.

# 

# \## 7. Citation

# 

# Please cite the associated manuscript when using the

# datasets or scripts in this repository.

