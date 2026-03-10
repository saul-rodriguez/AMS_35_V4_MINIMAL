set -e
set -x

rex -dp_comm_string 1,edatools,32939 -V -m -pd -I# -scale 1 -tech /opt/pdk/ams/410/assura/c35b4/c35b4c3/RCX-typical -map p2elayermapfile -wee p2elayermapfile -N NET -e2 -rP res.mod -mp mprexaKz14dh np_rnet_met1::met1_cut - rnet_poly1con_net_met1_net_poly1,1,T rnet_pdiffcon_net_met1_net_subtap,1,t rnet_pdiffcon_net_met1_net_psd,1,t rnet_ndiffcon_net_met1_net_welltap,1,t rnet_ndiffcon_net_met1_net_nsd,1,t rnet_met1_MET1_pinshape_ovia,1 - L1T0,1,I

rex -dp_comm_string 2,edatools,32939 -V -m -pd -I# -scale 1 -tech /opt/pdk/ams/410/assura/c35b4/c35b4c3/RCX-typical -map p2elayermapfile -wee p2elayermapfile -N NET -e2 -rP res.mod -mp mprexauXVjCZ np_rnet_poly1::poly1_cut - PMOS_device_MOS_5_mgvia,1,z NMOS_device_MOS_1_mgvia,1,z rnet_poly1con_net_met1_net_poly1,1,x

rexmerge -V -N NET -n mprexauXVjCZ,mprexaKz14dh -b np_rnet_poly1::Rnp_rnet_poly1.dev2,np_rnet_met1::Rnp_rnet_met1.dev2 -l ,L1T0 np_rnet_poly1.res,np_rnet_met1.res

