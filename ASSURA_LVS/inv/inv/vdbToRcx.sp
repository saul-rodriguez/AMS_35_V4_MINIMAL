*
*
*
*                       LINUX           Wed Mar  4 10:37:27 2026
*
*
*
*  PROGRAM  advgen
*
*  Name           : advgen - Quantus - (64-bit)
*  Version        : 24.1.0-p089
*  Build Date     : Wed Dec 18 09:06:09 PST 2024
*
*  HSPICE LIBRARY
*
* GLOBAL_TEMPERATURE 27
*  OPERATING_TEMPERATURE 25
*  QRC_TECH_DIR /opt/pdk/ams/410/assura/c35b4/c35b4c3/RCX-typical 
*
*!LENGTH_UNITS METERS
*
*
*

*
.SUBCKT inv GNDA IN OUT VDDA
*
*
*  caps2d version: 11
*
*
*       TRANSISTOR CARDS
*
*
MavD1_1	OUT	IN	GNDA	GNDA	nmos4#20auLvs#20PRIMLIB
+ L=3.5e-07	W=1e-06
+ AD=8.5e-13	AS=8.5e-13	PD=2.7e-06	PS=2.7e-06
+ wtot=1e-06
MavD5_1	OUT	IN	VDDA	VDDA	pmos4#20auLvs#20PRIMLIB
+ L=3.5e-07	W=1e-06
+ AD=8.5e-13	AS=8.5e-13	PD=2.7e-06	PS=2.7e-06
+ wtot=1e-06
*
*
*       CAP/DIODE CARDS
*
*
DavD43_1	GNDA	VDDA	pnwd#20auLvs#20PRIMLIB	1.97925e-11
+ 1.78e-05 	perimeter=1.78e-05
*
*
.ENDS inv
*
