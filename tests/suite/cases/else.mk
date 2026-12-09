# The repository's test patches (tests/pd, tests/signal, tests/lib) as a family of pdlang's compliance suite,
# written by scripts/gen_suite.py from them and manifest.txt (do not edit; run the script again). `make suite`
# runs them (README.md).

ORACLE_INC.else := src/shared

EXT_PATH.pel_c_bicoeff2 := descriptors
ORACLE_C.pel_c_bicoeff2 := bicoeff2_setup=src/control/bicoeff2.c
pel_c_bicoeff2-libpd pel_c_bicoeff2-pdlang: golden/libpd-c/pel_c_bicoeff2.out
	exact $@ $^
	trace $@ $^

EXT_PATH.pel_c_break := descriptors
ORACLE_C.pel_c_break := break_setup=src/control/break.c
pel_c_break-libpd pel_c_break-pdlang: golden/libpd-c/pel_c_break.out
	exact $@ $^
	trace $@ $^

EXT_PATH.pel_c_car2pol := descriptors
ORACLE_C.pel_c_car2pol := car2pol_setup=src/control/car2pol.c
pel_c_car2pol-libpd pel_c_car2pol-pdlang: golden/libpd-c/pel_c_car2pol.out
	exact $@ $^
	trace $@ $^

EXT_PATH.pel_c_cartopol := descriptors
ORACLE_C.pel_c_cartopol := cartopol_setup=src/control/car2pol.c
pel_c_cartopol-libpd pel_c_cartopol-pdlang: golden/libpd-c/pel_c_cartopol.out
	exact $@ $^
	trace $@ $^

EXT_PATH.pel_c_ceil := descriptors
ORACLE_C.pel_c_ceil := ceil_setup=src/control/ceil.c
pel_c_ceil-libpd pel_c_ceil-pdlang: golden/libpd-c/pel_c_ceil.out
	exact $@ $^
	trace $@ $^

EXT_PATH.pel_c_cents2ratio := descriptors
ORACLE_C.pel_c_cents2ratio := cents2ratio_setup=src/control/cents2ratio.c
pel_c_cents2ratio-libpd pel_c_cents2ratio-pdlang: golden/libpd-c/pel_c_cents2ratio.out
	exact $@ $^
	trace $@ $^

EXT_PATH.pel_c_delace := descriptors
ORACLE_C.pel_c_delace := delace_setup=src/control/delace.c
pel_c_delace-libpd pel_c_delace-pdlang: golden/libpd-c/pel_c_delace.out
	exact $@ $^
	trace $@ $^

EXT_PATH.pel_c_elapsed := descriptors
ORACLE_C.pel_c_elapsed := elapsed_setup=src/control/elapsed.c
pel_c_elapsed-libpd pel_c_elapsed-pdlang: golden/libpd-c/pel_c_elapsed.out
	exact $@ $^
	trace $@ $^

EXT_PATH.pel_c_floor := descriptors
ORACLE_C.pel_c_floor := floor_setup=src/control/floor.c
pel_c_floor-libpd pel_c_floor-pdlang: golden/libpd-c/pel_c_floor.out
	exact $@ $^
	trace $@ $^

EXT_PATH.pel_c_fold := descriptors
ORACLE_C.pel_c_fold := fold_setup=src/control/fold.c
pel_c_fold-libpd pel_c_fold-pdlang: golden/libpd-c/pel_c_fold.out
	exact $@ $^
	trace $@ $^

EXT_PATH.pel_c_gcd := descriptors
ORACLE_C.pel_c_gcd := gcd_setup=src/control/gcd.c
pel_c_gcd-libpd pel_c_gcd-pdlang: golden/libpd-c/pel_c_gcd.out
	exact $@ $^
	trace $@ $^

EXT_PATH.pel_c_hz2rad := descriptors
ORACLE_C.pel_c_hz2rad := hz2rad_setup=src/control/hz2rad.c
pel_c_hz2rad-libpd pel_c_hz2rad-pdlang: golden/libpd-c/pel_c_hz2rad.out
	exact $@ $^
	trace $@ $^

EXT_PATH.pel_c_limit := descriptors
ORACLE_C.pel_c_limit := limit_setup=src/control/limit.c
pel_c_limit-libpd pel_c_limit-pdlang: golden/libpd-c/pel_c_limit.out
	exact $@ $^
	trace $@ $^

EXT_PATH.pel_c_loop := descriptors
ORACLE_C.pel_c_loop := loop_setup=src/control/loop.c
pel_c_loop-libpd pel_c_loop-pdlang: golden/libpd-c/pel_c_loop.out
	exact $@ $^
	trace $@ $^

EXT_PATH.pel_c_noteinfo := descriptors
ORACLE_C.pel_c_noteinfo := noteinfo_setup=src/control/noteinfo.c
pel_c_noteinfo-libpd pel_c_noteinfo-pdlang: golden/libpd-c/pel_c_noteinfo.out
	exact $@ $^
	trace $@ $^

EXT_PATH.pel_c_order := descriptors
ORACLE_C.pel_c_order := order_setup=src/control/order.c
pel_c_order-libpd pel_c_order-pdlang: golden/libpd-c/pel_c_order.out
	exact $@ $^
	trace $@ $^

EXT_PATH.pel_c_panic := descriptors
ORACLE_C.pel_c_panic := panic_setup=src/control/panic.c
pel_c_panic-libpd pel_c_panic-pdlang: golden/libpd-c/pel_c_panic.out
	exact $@ $^
	trace $@ $^

EXT_PATH.pel_c_pol2car := descriptors
ORACLE_C.pel_c_pol2car := pol2car_setup=src/control/pol2car.c
pel_c_pol2car-libpd pel_c_pol2car-pdlang: golden/libpd-c/pel_c_pol2car.out
	exact $@ $^
	trace $@ $^

EXT_PATH.pel_c_poltocar := descriptors
ORACLE_C.pel_c_poltocar := poltocar_setup=src/control/pol2car.c
pel_c_poltocar-libpd pel_c_poltocar-pdlang: golden/libpd-c/pel_c_poltocar.out
	exact $@ $^
	trace $@ $^

EXT_PATH.pel_c_quantizer := descriptors
ORACLE_C.pel_c_quantizer := quantizer_setup=src/control/quantizer.c
pel_c_quantizer-libpd pel_c_quantizer-pdlang: golden/libpd-c/pel_c_quantizer.out
	exact $@ $^
	trace $@ $^

EXT_PATH.pel_c_rad2hz := descriptors
ORACLE_C.pel_c_rad2hz := rad2hz_setup=src/control/rad2hz.c
pel_c_rad2hz-libpd pel_c_rad2hz-pdlang: golden/libpd-c/pel_c_rad2hz.out
	exact $@ $^
	trace $@ $^

EXT_PATH.pel_c_ratio2cents := descriptors
ORACLE_C.pel_c_ratio2cents := ratio2cents_setup=src/control/ratio2cents.c
pel_c_ratio2cents-libpd pel_c_ratio2cents-pdlang: golden/libpd-c/pel_c_ratio2cents.out
	exact $@ $^
	trace $@ $^

EXT_PATH.pel_c_rescale := descriptors
ORACLE_C.pel_c_rescale := rescale_setup=src/control/rescale.c
pel_c_rescale-libpd pel_c_rescale-pdlang: golden/libpd-c/pel_c_rescale.out
	exact $@ $^
	trace $@ $^

EXT_PATH.pel_c_rint := descriptors
ORACLE_C.pel_c_rint := rint_setup=src/control/rint.c
pel_c_rint-libpd pel_c_rint-pdlang: golden/libpd-c/pel_c_rint.out
	exact $@ $^
	trace $@ $^

EXT_PATH.pel_c_routeall := descriptors
ORACLE_C.pel_c_routeall := routeall_setup=src/control/routeall.c
pel_c_routeall-libpd pel_c_routeall-pdlang: golden/libpd-c/pel_c_routeall.out
	exact $@ $^
	trace $@ $^

EXT_PATH.pel_c_separate := descriptors
ORACLE_C.pel_c_separate := separate_setup=src/control/separate.c
pel_c_separate-libpd pel_c_separate-pdlang: golden/libpd-c/pel_c_separate.out
	exact $@ $^
	trace $@ $^

EXT_PATH.pel_c_shift := descriptors
ORACLE_C.pel_c_shift := shift_setup=src/control/shift.c
pel_c_shift-libpd pel_c_shift-pdlang: golden/libpd-c/pel_c_shift.out
	exact $@ $^
	trace $@ $^

EXT_PATH.pel_c_sign := descriptors
ORACLE_C.pel_c_sign := sign_setup=src/control/sign.c
pel_c_sign-libpd pel_c_sign-pdlang: golden/libpd-c/pel_c_sign.out
	exact $@ $^
	trace $@ $^

EXT_PATH.pel_c_suspedal := descriptors
ORACLE_C.pel_c_suspedal := suspedal_setup=src/control/suspedal.c
pel_c_suspedal-libpd pel_c_suspedal-pdlang: golden/libpd-c/pel_c_suspedal.out
	exact $@ $^
	trace $@ $^

EXT_PATH.pel_c_tanh := descriptors
ORACLE_C.pel_c_tanh := tanh_setup=src/control/tanh.c
pel_c_tanh-libpd pel_c_tanh-pdlang: golden/libpd-c/pel_c_tanh.out
	exact $@ $^
	trace $@ $^

EXT_PATH.pel_c_trunc := descriptors
ORACLE_C.pel_c_trunc := trunc_setup=src/control/trunc.c
pel_c_trunc-libpd pel_c_trunc-pdlang: golden/libpd-c/pel_c_trunc.out
	exact $@ $^
	trace $@ $^

EXT_PATH.pel_c_unmerge := descriptors
ORACLE_C.pel_c_unmerge := unmerge_setup=src/control/unmerge.c
pel_c_unmerge-libpd pel_c_unmerge-pdlang: golden/libpd-c/pel_c_unmerge.out
	exact $@ $^
	trace $@ $^

EXT_PATH.pel_c_wrap2 := descriptors
ORACLE_C.pel_c_wrap2 := wrap2_setup=src/control/wrap2.c
pel_c_wrap2-libpd pel_c_wrap2-pdlang: golden/libpd-c/pel_c_wrap2.out
	exact $@ $^
	trace $@ $^

EXT_PATH.pel_l_dcblock_phasor := descriptors
ORACLE_C.pel_l_dcblock_phasor := dcblock_tilde_setup=src/audio/dcblock~.c lop2_tilde_setup=src/audio/lop2~.c
EXT_LIB.pel_l_dcblock_phasor := 1
pel_l_dcblock_phasor-libpd pel_l_dcblock_phasor-pdlang: golden/libpd-c/pel_l_dcblock_phasor.out
	exact $@ $^
	trace $@ $^

EXT_PATH.pel_m_follow_reset_loadbang := descriptors
ORACLE_C.pel_m_follow_reset_loadbang := follow_tilde_setup=src/audio/follow~.c
pel_m_follow_reset_loadbang-libpd pel_m_follow_reset_loadbang-pdlang: golden/libpd-c/pel_m_follow_reset_loadbang.out
	exact $@ $^
	trace $@ $^

EXT_PATH.pel_m_follow_reset_metro := descriptors
ORACLE_C.pel_m_follow_reset_metro := follow_tilde_setup=src/audio/follow~.c
pel_m_follow_reset_metro-libpd pel_m_follow_reset_metro-pdlang: golden/libpd-c/pel_m_follow_reset_metro.out
	exact $@ $^
	trace $@ $^

EXT_PATH.pel_m_follow_times := descriptors
ORACLE_C.pel_m_follow_times := follow_tilde_setup=src/audio/follow~.c
pel_m_follow_times-libpd pel_m_follow_times-pdlang: golden/libpd-c/pel_m_follow_times.out
	exact $@ $^
	trace $@ $^

EXT_PATH.pel_m_lastvalue_float := descriptors
ORACLE_C.pel_m_lastvalue_float := lastvalue_tilde_setup=src/audio/lastvalue~.c
pel_m_lastvalue_float-libpd pel_m_lastvalue_float-pdlang: golden/libpd-c/pel_m_lastvalue_float.out
	exact $@ $^
	trace $@ $^

EXT_PATH.pel_s_above := descriptors
ORACLE_C.pel_s_above := above_tilde_setup=src/audio/above~.c
pel_s_above-libpd pel_s_above-pdlang: golden/libpd-c/pel_s_above.out
	exact $@ $^
	trace $@ $^

EXT_PATH.pel_s_add := descriptors
ORACLE_C.pel_s_add := add_tilde_setup=src/audio/add~.c
pel_s_add-libpd pel_s_add-pdlang: golden/libpd-c/pel_s_add.out
	exact $@ $^
	trace $@ $^

EXT_PATH.pel_s_allpass_rev := descriptors
ORACLE_C.pel_s_allpass_rev := setup_allpass0x2erev_tilde=src/audio/allpass.rev~.c
pel_s_allpass_rev-libpd pel_s_allpass_rev-pdlang: golden/libpd-c/pel_s_allpass_rev.out
	exact $@ $^
	trace $@ $^

EXT_PATH.pel_s_atan2 := descriptors
ORACLE_C.pel_s_atan2 := atan2_tilde_setup=src/audio/atan2~.c
pel_s_atan2-libpd pel_s_atan2-pdlang: golden/libpd-c/pel_s_atan2.out
	exact $@ $^
	trace $@ $^

EXT_PATH.pel_s_biquads := descriptors
ORACLE_C.pel_s_biquads := biquads_tilde_setup=src/audio/biquads~.c
pel_s_biquads-libpd pel_s_biquads-pdlang: golden/libpd-c/pel_s_biquads.out
	exact $@ $^
	trace $@ $^

EXT_PATH.pel_s_bitnormal := descriptors
ORACLE_C.pel_s_bitnormal := bitnormal_tilde_setup=src/audio/bitnormal~.c
pel_s_bitnormal-libpd pel_s_bitnormal-pdlang: golden/libpd-c/pel_s_bitnormal.out
	exact $@ $^
	trace $@ $^

EXT_PATH.pel_s_car2pol := descriptors
ORACLE_C.pel_s_car2pol := car2pol_tilde_setup=src/audio/car2pol~.c
pel_s_car2pol-libpd pel_s_car2pol-pdlang: golden/libpd-c/pel_s_car2pol.out
	exact $@ $^
	trace $@ $^

EXT_PATH.pel_s_cartopol := descriptors
ORACLE_C.pel_s_cartopol := cartopol_tilde_setup=src/audio/car2pol~.c
pel_s_cartopol-libpd pel_s_cartopol-pdlang: golden/libpd-c/pel_s_cartopol.out
	exact $@ $^
	trace $@ $^

EXT_PATH.pel_s_ceil := descriptors
ORACLE_C.pel_s_ceil := ceil_tilde_setup=src/audio/ceil~.c
pel_s_ceil-libpd pel_s_ceil-pdlang: golden/libpd-c/pel_s_ceil.out
	exact $@ $^
	trace $@ $^

EXT_PATH.pel_s_cents2ratio := descriptors
ORACLE_C.pel_s_cents2ratio := cents2ratio_tilde_setup=src/audio/cents2ratio~.c
pel_s_cents2ratio-libpd pel_s_cents2ratio-pdlang: golden/libpd-c/pel_s_cents2ratio.out
	exact $@ $^
	trace $@ $^

EXT_PATH.pel_s_changed := descriptors
ORACLE_C.pel_s_changed := changed_tilde_setup=src/audio/changed~.c
pel_s_changed-libpd pel_s_changed-pdlang: golden/libpd-c/pel_s_changed.out
	exact $@ $^
	trace $@ $^

EXT_PATH.pel_s_changed2 := descriptors
ORACLE_C.pel_s_changed2 := changed2_tilde_setup=src/audio/changed2~.c
pel_s_changed2-libpd pel_s_changed2-pdlang: golden/libpd-c/pel_s_changed2.out
	exact $@ $^
	trace $@ $^

EXT_PATH.pel_s_comb_filt := descriptors
ORACLE_C.pel_s_comb_filt := setup_comb0x2efilt_tilde=src/audio/comb.filt~.c
pel_s_comb_filt-libpd pel_s_comb_filt-pdlang: golden/libpd-c/pel_s_comb_filt.out
	exact $@ $^
	trace $@ $^

EXT_PATH.pel_s_comb_rev := descriptors
ORACLE_C.pel_s_comb_rev := setup_comb0x2erev_tilde=src/audio/comb.rev~.c
pel_s_comb_rev-libpd pel_s_comb_rev-pdlang: golden/libpd-c/pel_s_comb_rev.out
	exact $@ $^
	trace $@ $^

EXT_PATH.pel_s_crackle := descriptors
ORACLE_C.pel_s_crackle := crackle_tilde_setup=src/audio/crackle~.c
pel_s_crackle-libpd pel_s_crackle-pdlang: golden/libpd-c/pel_s_crackle.out
	exact $@ $^
	trace $@ $^

EXT_PATH.pel_s_crossover := descriptors
ORACLE_C.pel_s_crossover := crossover_tilde_setup=src/audio/crossover~.c
pel_s_crossover-libpd pel_s_crossover-pdlang: golden/libpd-c/pel_s_crossover.out
	exact $@ $^
	trace $@ $^

EXT_PATH.pel_s_db2lin := descriptors
ORACLE_C.pel_s_db2lin := db2lin_tilde_setup=src/audio/db2lin~.c
pel_s_db2lin-libpd pel_s_db2lin-pdlang: golden/libpd-c/pel_s_db2lin.out
	exact $@ $^
	trace $@ $^

EXT_PATH.pel_s_dbgain := descriptors
ORACLE_C.pel_s_dbgain := dbgain_tilde_setup=src/audio/dbgain~.c
pel_s_dbgain-libpd pel_s_dbgain-pdlang: golden/libpd-c/pel_s_dbgain.out
	exact $@ $^
	trace $@ $^

EXT_PATH.pel_s_dcblock := descriptors
ORACLE_C.pel_s_dcblock := dcblock_tilde_setup=src/audio/dcblock~.c
pel_s_dcblock-libpd pel_s_dcblock-pdlang: golden/libpd-c/pel_s_dcblock.out
	exact $@ $^
	trace $@ $^

EXT_PATH.pel_s_decay := descriptors
ORACLE_C.pel_s_decay := decay_tilde_setup=src/audio/decay~.c
pel_s_decay-libpd pel_s_decay-pdlang: golden/libpd-c/pel_s_decay.out
	exact $@ $^
	trace $@ $^

EXT_PATH.pel_s_detect := descriptors
ORACLE_C.pel_s_detect := detect_tilde_setup=src/audio/detect~.c
pel_s_detect-libpd pel_s_detect-pdlang: golden/libpd-c/pel_s_detect.out
	exact $@ $^
	trace $@ $^

EXT_PATH.pel_s_downsample := descriptors
ORACLE_C.pel_s_downsample := downsample_tilde_setup=src/audio/downsample~.c
pel_s_downsample-libpd pel_s_downsample-pdlang: golden/libpd-c/pel_s_downsample.out
	exact $@ $^
	trace $@ $^

EXT_PATH.pel_s_drive := descriptors
ORACLE_C.pel_s_drive := drive_tilde_setup=src/audio/drive~.c
pel_s_drive-libpd pel_s_drive-pdlang: golden/libpd-c/pel_s_drive.out
	exact $@ $^
	trace $@ $^

EXT_PATH.pel_s_floor := descriptors
ORACLE_C.pel_s_floor := floor_tilde_setup=src/audio/floor~.c
pel_s_floor-libpd pel_s_floor-pdlang: golden/libpd-c/pel_s_floor.out
	exact $@ $^
	trace $@ $^

EXT_PATH.pel_s_fold := descriptors
ORACLE_C.pel_s_fold := fold_tilde_setup=src/audio/fold~.c
pel_s_fold-libpd pel_s_fold-pdlang: golden/libpd-c/pel_s_fold.out
	exact $@ $^
	trace $@ $^

EXT_PATH.pel_s_follow := descriptors
ORACLE_C.pel_s_follow := follow_tilde_setup=src/audio/follow~.c
pel_s_follow-libpd pel_s_follow-pdlang: golden/libpd-c/pel_s_follow.out
	exact $@ $^
	trace $@ $^

EXT_PATH.pel_s_freq_shift := descriptors
ORACLE_C.pel_s_freq_shift := setup_freq0x2eshift_tilde=src/audio/freq.shift~.c
pel_s_freq_shift-libpd pel_s_freq_shift-pdlang: golden/libpd-c/pel_s_freq_shift.out
	exact $@ $^
	trace $@ $^

EXT_PATH.pel_s_gate2imp := descriptors
ORACLE_C.pel_s_gate2imp := gate2imp_tilde_setup=src/audio/gate2imp~.c
pel_s_gate2imp-libpd pel_s_gate2imp-pdlang: golden/libpd-c/pel_s_gate2imp.out
	exact $@ $^
	trace $@ $^

EXT_PATH.pel_s_gatedelay := descriptors
ORACLE_C.pel_s_gatedelay := gatedelay_tilde_setup=src/audio/gatedelay~.c
pel_s_gatedelay-libpd pel_s_gatedelay-pdlang: golden/libpd-c/pel_s_gatedelay.out
	exact $@ $^
	trace $@ $^

EXT_PATH.pel_s_get := descriptors
ORACLE_C.pel_s_get := get_tilde_setup=src/audio/get~.c
pel_s_get-libpd pel_s_get-pdlang: golden/libpd-c/pel_s_get.out
	exact $@ $^
	trace $@ $^

EXT_PATH.pel_s_giga_rev := descriptors
ORACLE_C.pel_s_giga_rev := setup_giga0x2erev_tilde=src/audio/giga.rev~.c
pel_s_giga_rev-libpd pel_s_giga_rev-pdlang: golden/libpd-c/pel_s_giga_rev.out
	exact $@ $^
	trace $@ $^

EXT_PATH.pel_s_glide := descriptors
ORACLE_C.pel_s_glide := glide_tilde_setup=src/audio/glide~.c
pel_s_glide-libpd pel_s_glide-pdlang: golden/libpd-c/pel_s_glide.out
	exact $@ $^
	trace $@ $^

EXT_PATH.pel_s_glide2 := descriptors
ORACLE_C.pel_s_glide2 := glide2_tilde_setup=src/audio/glide2~.c
pel_s_glide2-libpd pel_s_glide2-pdlang: golden/libpd-c/pel_s_glide2.out
	exact $@ $^
	trace $@ $^

EXT_PATH.pel_s_group := descriptors
ORACLE_C.pel_s_group := group_tilde_setup=src/audio/group~.c
pel_s_group-libpd pel_s_group-pdlang: golden/libpd-c/pel_s_group.out
	exact $@ $^
	trace $@ $^

EXT_PATH.pel_s_hip2 := descriptors
ORACLE_C.pel_s_hip2 := hip2_tilde_setup=src/audio/hip2~.c
pel_s_hip2-libpd pel_s_hip2-pdlang: golden/libpd-c/pel_s_hip2.out
	exact $@ $^
	trace $@ $^

EXT_PATH.pel_s_impseq := descriptors
ORACLE_C.pel_s_impseq := impseq_tilde_setup=src/audio/impseq~.c
pel_s_impseq-libpd pel_s_impseq-pdlang: golden/libpd-c/pel_s_impseq.out
	exact $@ $^
	trace $@ $^

EXT_PATH.pel_s_lag := descriptors
ORACLE_C.pel_s_lag := lag_tilde_setup=src/audio/lag~.c
pel_s_lag-libpd pel_s_lag-pdlang: golden/libpd-c/pel_s_lag.out
	exact $@ $^
	trace $@ $^

EXT_PATH.pel_s_lag2 := descriptors
ORACLE_C.pel_s_lag2 := lag2_tilde_setup=src/audio/lag2~.c
pel_s_lag2-libpd pel_s_lag2-pdlang: golden/libpd-c/pel_s_lag2.out
	exact $@ $^
	trace $@ $^

EXT_PATH.pel_s_lastvalue := descriptors
ORACLE_C.pel_s_lastvalue := lastvalue_tilde_setup=src/audio/lastvalue~.c
pel_s_lastvalue-libpd pel_s_lastvalue-pdlang: golden/libpd-c/pel_s_lastvalue.out
	exact $@ $^
	trace $@ $^

EXT_PATH.pel_s_limit := descriptors
ORACLE_C.pel_s_limit := limit_tilde_setup=src/audio/limit~.c
pel_s_limit-libpd pel_s_limit-pdlang: golden/libpd-c/pel_s_limit.out
	exact $@ $^
	trace $@ $^

EXT_PATH.pel_s_lin2db := descriptors
ORACLE_C.pel_s_lin2db := lin2db_tilde_setup=src/audio/lin2db~.c
pel_s_lin2db-libpd pel_s_lin2db-pdlang: golden/libpd-c/pel_s_lin2db.out
	exact $@ $^
	trace $@ $^

EXT_PATH.pel_s_lop2 := descriptors
ORACLE_C.pel_s_lop2 := lop2_tilde_setup=src/audio/lop2~.c
pel_s_lop2-libpd pel_s_lop2-pdlang: golden/libpd-c/pel_s_lop2.out
	exact $@ $^
	trace $@ $^

EXT_PATH.pel_s_lop3 := descriptors
ORACLE_C.pel_s_lop3 := lop3_tilde_setup=src/audio/lop3~.c
pel_s_lop3-libpd pel_s_lop3-pdlang: golden/libpd-c/pel_s_lop3.out
	exact $@ $^
	trace $@ $^

EXT_PATH.pel_s_match := descriptors
ORACLE_C.pel_s_match := match_tilde_setup=src/audio/match~.c
pel_s_match-libpd pel_s_match-pdlang: golden/libpd-c/pel_s_match.out
	exact $@ $^
	trace $@ $^

EXT_PATH.pel_s_median := descriptors
ORACLE_C.pel_s_median := median_tilde_setup=src/audio/median~.c
pel_s_median-libpd pel_s_median-pdlang: golden/libpd-c/pel_s_median.out
	exact $@ $^
	trace $@ $^

EXT_PATH.pel_s_mov_avg := descriptors
ORACLE_C.pel_s_mov_avg := setup_mov0x2eavg_tilde=src/audio/mov.avg~.c
pel_s_mov_avg-libpd pel_s_mov_avg-pdlang: golden/libpd-c/pel_s_mov_avg.out
	exact $@ $^
	trace $@ $^

EXT_PATH.pel_s_mov_rms := descriptors
ORACLE_C.pel_s_mov_rms := setup_mov0x2erms_tilde=src/audio/mov.rms~.c
pel_s_mov_rms-libpd pel_s_mov_rms-pdlang: golden/libpd-c/pel_s_mov_rms.out
	exact $@ $^
	trace $@ $^

EXT_PATH.pel_s_mtx := descriptors
ORACLE_C.pel_s_mtx := mtx_tilde_setup=src/audio/mtx~.c
pel_s_mtx-libpd pel_s_mtx-pdlang: golden/libpd-c/pel_s_mtx.out
	exact $@ $^
	trace $@ $^

EXT_PATH.pel_s_mtx_mc := descriptors
ORACLE_C.pel_s_mtx_mc := setup_mtx0x2emc_tilde=src/audio/mtx.mc~.c
pel_s_mtx_mc-libpd pel_s_mtx_mc-pdlang: golden/libpd-c/pel_s_mtx_mc.out
	exact $@ $^
	trace $@ $^

EXT_PATH.pel_s_peak := descriptors
ORACLE_C.pel_s_peak := peak_tilde_setup=src/audio/peak~.c
pel_s_peak-libpd pel_s_peak-pdlang: golden/libpd-c/pel_s_peak.out
	exact $@ $^
	trace $@ $^

EXT_PATH.pel_s_phaseseq := descriptors
ORACLE_C.pel_s_phaseseq := phaseseq_tilde_setup=src/audio/phaseseq~.c
pel_s_phaseseq-libpd pel_s_phaseseq-pdlang: golden/libpd-c/pel_s_phaseseq.out
	exact $@ $^
	trace $@ $^

EXT_PATH.pel_s_pick := descriptors
ORACLE_C.pel_s_pick := pick_tilde_setup=src/audio/pick~.c
pel_s_pick-libpd pel_s_pick-pdlang: golden/libpd-c/pel_s_pick.out
	exact $@ $^
	trace $@ $^

EXT_PATH.pel_s_pimpmul := descriptors
ORACLE_C.pel_s_pimpmul := pimpmul_tilde_setup=src/audio/pimpmul~.c
pel_s_pimpmul-libpd pel_s_pimpmul-pdlang: golden/libpd-c/pel_s_pimpmul.out
	exact $@ $^
	trace $@ $^

EXT_PATH.pel_s_pol2car := descriptors
ORACLE_C.pel_s_pol2car := pol2car_tilde_setup=src/audio/pol2car~.c
pel_s_pol2car-libpd pel_s_pol2car-pdlang: golden/libpd-c/pel_s_pol2car.out
	exact $@ $^
	trace $@ $^

EXT_PATH.pel_s_poltocar := descriptors
ORACLE_C.pel_s_poltocar := poltocar_tilde_setup=src/audio/pol2car~.c
pel_s_poltocar-libpd pel_s_poltocar-pdlang: golden/libpd-c/pel_s_poltocar.out
	exact $@ $^
	trace $@ $^

EXT_PATH.pel_s_power := descriptors
ORACLE_C.pel_s_power := power_tilde_setup=src/audio/power~.c
pel_s_power-libpd pel_s_power-pdlang: golden/libpd-c/pel_s_power.out
	exact $@ $^
	trace $@ $^

EXT_PATH.pel_s_pulsecount := descriptors
ORACLE_C.pel_s_pulsecount := pulsecount_tilde_setup=src/audio/pulsecount~.c
pel_s_pulsecount-libpd pel_s_pulsecount-pdlang: golden/libpd-c/pel_s_pulsecount.out
	exact $@ $^
	trace $@ $^

EXT_PATH.pel_s_pulsediv := descriptors
ORACLE_C.pel_s_pulsediv := pulsediv_tilde_setup=src/audio/pulsediv~.c
pel_s_pulsediv-libpd pel_s_pulsediv-pdlang: golden/libpd-c/pel_s_pulsediv.out
	exact $@ $^
	trace $@ $^

EXT_PATH.pel_s_quantizer := descriptors
ORACLE_C.pel_s_quantizer := quantizer_tilde_setup=src/audio/quantizer~.c
pel_s_quantizer-libpd pel_s_quantizer-pdlang: golden/libpd-c/pel_s_quantizer.out
	exact $@ $^
	trace $@ $^

EXT_PATH.pel_s_range := descriptors
ORACLE_C.pel_s_range := range_tilde_setup=src/audio/range~.c
pel_s_range-libpd pel_s_range-pdlang: golden/libpd-c/pel_s_range.out
	exact $@ $^
	trace $@ $^

EXT_PATH.pel_s_ratio2cents := descriptors
ORACLE_C.pel_s_ratio2cents := ratio2cents_tilde_setup=src/audio/ratio2cents~.c
pel_s_ratio2cents-libpd pel_s_ratio2cents-pdlang: golden/libpd-c/pel_s_ratio2cents.out
	exact $@ $^
	trace $@ $^

EXT_PATH.pel_s_repeat := descriptors
ORACLE_C.pel_s_repeat := repeat_tilde_setup=src/audio/repeat~.c
pel_s_repeat-libpd pel_s_repeat-pdlang: golden/libpd-c/pel_s_repeat.out
	exact $@ $^
	trace $@ $^

EXT_PATH.pel_s_rescale := descriptors
ORACLE_C.pel_s_rescale := rescale_tilde_setup=src/audio/rescale~.c
pel_s_rescale-libpd pel_s_rescale-pdlang: golden/libpd-c/pel_s_rescale.out
	exact $@ $^
	trace $@ $^

EXT_PATH.pel_s_resonator := descriptors
ORACLE_C.pel_s_resonator := resonator_tilde_setup=src/audio/resonator~.c
pel_s_resonator-libpd pel_s_resonator-pdlang: golden/libpd-c/pel_s_resonator.out
	exact $@ $^
	trace $@ $^

EXT_PATH.pel_s_resonator2 := descriptors
ORACLE_C.pel_s_resonator2 := resonator2_tilde_setup=src/audio/resonator2~.c
pel_s_resonator2-libpd pel_s_resonator2-pdlang: golden/libpd-c/pel_s_resonator2.out
	exact $@ $^
	trace $@ $^

EXT_PATH.pel_s_rint := descriptors
ORACLE_C.pel_s_rint := rint_tilde_setup=src/audio/rint~.c
pel_s_rint-libpd pel_s_rint-pdlang: golden/libpd-c/pel_s_rint.out
	exact $@ $^
	trace $@ $^

EXT_PATH.pel_s_rms := descriptors
ORACLE_C.pel_s_rms := rms_tilde_setup=src/audio/rms~.c
pel_s_rms-libpd pel_s_rms-pdlang: golden/libpd-c/pel_s_rms.out
	exact $@ $^
	trace $@ $^

EXT_PATH.pel_s_s2f := descriptors
ORACLE_C.pel_s_s2f := s2f_tilde_setup=src/audio/sig2float~.c
pel_s_s2f-libpd pel_s_s2f-pdlang: golden/libpd-c/pel_s_s2f.out
	exact $@ $^
	trace $@ $^

EXT_PATH.pel_s_schmitt := descriptors
ORACLE_C.pel_s_schmitt := schmitt_tilde_setup=src/audio/schmitt~.c
pel_s_schmitt-libpd pel_s_schmitt-pdlang: golden/libpd-c/pel_s_schmitt.out
	exact $@ $^
	trace $@ $^

EXT_PATH.pel_s_select := descriptors
ORACLE_C.pel_s_select := select_tilde_setup=src/audio/select~.c
pel_s_select-libpd pel_s_select-pdlang: golden/libpd-c/pel_s_select.out
	exact $@ $^
	trace $@ $^

EXT_PATH.pel_s_sequencer := descriptors
ORACLE_C.pel_s_sequencer := sequencer_tilde_setup=src/audio/sequencer~.c
pel_s_sequencer-libpd pel_s_sequencer-pdlang: golden/libpd-c/pel_s_sequencer.out
	exact $@ $^
	trace $@ $^

EXT_PATH.pel_s_sh := descriptors
ORACLE_C.pel_s_sh := sh_tilde_setup=src/audio/sh~.c
pel_s_sh-libpd pel_s_sh-pdlang: golden/libpd-c/pel_s_sh.out
	exact $@ $^
	trace $@ $^

EXT_PATH.pel_s_sig2float := descriptors
ORACLE_C.pel_s_sig2float := sig2float_tilde_setup=src/audio/sig2float~.c
pel_s_sig2float-libpd pel_s_sig2float-pdlang: golden/libpd-c/pel_s_sig2float.out
	exact $@ $^
	trace $@ $^

EXT_PATH.pel_s_sign := descriptors
ORACLE_C.pel_s_sign := sign_tilde_setup=src/audio/sign~.c
pel_s_sign-libpd pel_s_sign-pdlang: golden/libpd-c/pel_s_sign.out
	exact $@ $^
	trace $@ $^

EXT_PATH.pel_s_slew := descriptors
ORACLE_C.pel_s_slew := slew_tilde_setup=src/audio/slew~.c
pel_s_slew-libpd pel_s_slew-pdlang: golden/libpd-c/pel_s_slew.out
	exact $@ $^
	trace $@ $^

EXT_PATH.pel_s_slew2 := descriptors
ORACLE_C.pel_s_slew2 := slew2_tilde_setup=src/audio/slew2~.c
pel_s_slew2-libpd pel_s_slew2-pdlang: golden/libpd-c/pel_s_slew2.out
	exact $@ $^
	trace $@ $^

EXT_PATH.pel_s_slice := descriptors
ORACLE_C.pel_s_slice := slice_tilde_setup=src/audio/slice~.c
pel_s_slice-libpd pel_s_slice-pdlang: golden/libpd-c/pel_s_slice.out
	exact $@ $^
	trace $@ $^

EXT_PATH.pel_s_smooth := descriptors
ORACLE_C.pel_s_smooth := smooth_tilde_setup=src/audio/smooth~.c
pel_s_smooth-libpd pel_s_smooth-pdlang: golden/libpd-c/pel_s_smooth.out
	exact $@ $^
	trace $@ $^

EXT_PATH.pel_s_smooth2 := descriptors
ORACLE_C.pel_s_smooth2 := smooth2_tilde_setup=src/audio/smooth2~.c
pel_s_smooth2-libpd pel_s_smooth2-pdlang: golden/libpd-c/pel_s_smooth2.out
	exact $@ $^
	trace $@ $^

EXT_PATH.pel_s_status := descriptors
ORACLE_C.pel_s_status := status_tilde_setup=src/audio/status~.c
pel_s_status-libpd pel_s_status-pdlang: golden/libpd-c/pel_s_status.out
	exact $@ $^
	trace $@ $^

EXT_PATH.pel_s_sum := descriptors
ORACLE_C.pel_s_sum := sum_tilde_setup=src/audio/sum~.c
pel_s_sum-libpd pel_s_sum-pdlang: golden/libpd-c/pel_s_sum.out
	exact $@ $^
	trace $@ $^

EXT_PATH.pel_s_svfilter := descriptors
ORACLE_C.pel_s_svfilter := svfilter_tilde_setup=src/audio/svfilter~.c
pel_s_svfilter-libpd pel_s_svfilter-pdlang: golden/libpd-c/pel_s_svfilter.out
	exact $@ $^
	trace $@ $^

EXT_PATH.pel_s_svfilter2 := descriptors
ORACLE_C.pel_s_svfilter2 := svfilter2_tilde_setup=src/audio/svfilter2~.c
pel_s_svfilter2-libpd pel_s_svfilter2-pdlang: golden/libpd-c/pel_s_svfilter2.out
	exact $@ $^
	trace $@ $^

EXT_PATH.pel_s_tanh := descriptors
ORACLE_C.pel_s_tanh := tanh_tilde_setup=src/audio/tanh~.c
pel_s_tanh-libpd pel_s_tanh-pdlang: golden/libpd-c/pel_s_tanh.out
	exact $@ $^
	trace $@ $^

EXT_PATH.pel_s_timed_gate := descriptors
ORACLE_C.pel_s_timed_gate := setup_timed0x2egate_tilde=src/audio/timed.gate~.c
pel_s_timed_gate-libpd pel_s_timed_gate-pdlang: golden/libpd-c/pel_s_timed_gate.out
	exact $@ $^
	trace $@ $^

EXT_PATH.pel_s_toggleff := descriptors
ORACLE_C.pel_s_toggleff := toggleff_tilde_setup=src/audio/toggleff~.c
pel_s_toggleff-libpd pel_s_toggleff-pdlang: golden/libpd-c/pel_s_toggleff.out
	exact $@ $^
	trace $@ $^

EXT_PATH.pel_s_trig_delay := descriptors
ORACLE_C.pel_s_trig_delay := setup_trig0x2edelay_tilde=src/audio/trig.delay~.c
pel_s_trig_delay-libpd pel_s_trig_delay-pdlang: golden/libpd-c/pel_s_trig_delay.out
	exact $@ $^
	trace $@ $^

EXT_PATH.pel_s_trig_delay2 := descriptors
ORACLE_C.pel_s_trig_delay2 := setup_trig0x2edelay2_tilde=src/aliases/trig.delay2~.c
pel_s_trig_delay2-libpd pel_s_trig_delay2-pdlang: golden/libpd-c/pel_s_trig_delay2.out
	exact $@ $^
	trace-except $@ $^ "is deprecated"

EXT_PATH.pel_s_trighold := descriptors
ORACLE_C.pel_s_trighold := trighold_tilde_setup=src/audio/trighold~.c
pel_s_trighold-libpd pel_s_trighold-pdlang: golden/libpd-c/pel_s_trighold.out
	exact $@ $^
	trace $@ $^

EXT_PATH.pel_s_trunc := descriptors
ORACLE_C.pel_s_trunc := trunc_tilde_setup=src/audio/trunc~.c
pel_s_trunc-libpd pel_s_trunc-pdlang: golden/libpd-c/pel_s_trunc.out
	exact $@ $^
	trace $@ $^

EXT_PATH.pel_s_unmerge := descriptors
ORACLE_C.pel_s_unmerge := unmerge_tilde_setup=src/audio/unmerge~.c
pel_s_unmerge-libpd pel_s_unmerge-pdlang: golden/libpd-c/pel_s_unmerge.out
	exact $@ $^
	trace $@ $^

EXT_PATH.pel_s_vu := descriptors
ORACLE_C.pel_s_vu := vu_tilde_setup=src/audio/vu~.c
pel_s_vu-libpd pel_s_vu-pdlang: golden/libpd-c/pel_s_vu.out
	exact $@ $^
	trace $@ $^

EXT_PATH.pel_s_wrap2 := descriptors
ORACLE_C.pel_s_wrap2 := wrap2_tilde_setup=src/audio/wrap2~.c
pel_s_wrap2-libpd pel_s_wrap2-pdlang: golden/libpd-c/pel_s_wrap2.out
	exact $@ $^
	trace $@ $^

EXT_PATH.pel_s_xmod2 := descriptors
ORACLE_C.pel_s_xmod2 := xmod2_tilde_setup=src/audio/xmod2~.c
pel_s_xmod2-libpd pel_s_xmod2-pdlang: golden/libpd-c/pel_s_xmod2.out
	exact $@ $^
	trace $@ $^

EXT_PATH.pel_s_zerocross := descriptors
ORACLE_C.pel_s_zerocross := zerocross_tilde_setup=src/audio/zerocross~.c
pel_s_zerocross-libpd pel_s_zerocross-pdlang: golden/libpd-c/pel_s_zerocross.out
	exact $@ $^
	trace $@ $^
