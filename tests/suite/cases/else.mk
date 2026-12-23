# The repository's test patches (tests/pd, tests/signal, tests/lib) as a family of pdlang's compliance suite,
# written by scripts/gen_suite.py from them and manifest.txt (do not edit; run the script again). `make suite`
# runs them (README.md).

ORACLE_INC.else := src/shared

EXT_PATH.p392t_chance_2 := descriptors
ORACLE_C.p392t_chance_2 := chance_setup=src/control/chance.c
ORACLE_SHARED.p392t_chance_2 := src/shared/random.c
p392t_chance_2-libpd p392t_chance_2-pdlang: golden/libpd-c/p392t_chance_2.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p392t_chance_3 := descriptors
ORACLE_C.p392t_chance_3 := chance_setup=src/control/chance.c
ORACLE_SHARED.p392t_chance_3 := src/shared/random.c
p392t_chance_3-libpd p392t_chance_3-pdlang: golden/libpd-c/p392t_chance_3.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p392t_chance_4 := descriptors
ORACLE_C.p392t_chance_4 := chance_setup=src/control/chance.c
ORACLE_SHARED.p392t_chance_4 := src/shared/random.c
p392t_chance_4-libpd p392t_chance_4-pdlang: golden/libpd-c/p392t_chance_4.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p392t_chance_5 := descriptors
ORACLE_C.p392t_chance_5 := chance_setup=src/control/chance.c
ORACLE_SHARED.p392t_chance_5 := src/shared/random.c
p392t_chance_5-libpd p392t_chance_5-pdlang: golden/libpd-c/p392t_chance_5.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p392t_chance_t_2 := descriptors
ORACLE_C.p392t_chance_t_2 := chance_tilde_setup=src/audio/chance~.c
ORACLE_SHARED.p392t_chance_t_2 := src/shared/random.c
p392t_chance_t_2-libpd p392t_chance_t_2-pdlang: golden/libpd-c/p392t_chance_t_2.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p392t_chance_t_3 := descriptors
ORACLE_C.p392t_chance_t_3 := chance_tilde_setup=src/audio/chance~.c
ORACLE_SHARED.p392t_chance_t_3 := src/shared/random.c
p392t_chance_t_3-libpd p392t_chance_t_3-pdlang: golden/libpd-c/p392t_chance_t_3.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p392t_chance_t_4 := descriptors
ORACLE_C.p392t_chance_t_4 := chance_tilde_setup=src/audio/chance~.c
ORACLE_SHARED.p392t_chance_t_4 := src/shared/random.c
p392t_chance_t_4-libpd p392t_chance_t_4-pdlang: golden/libpd-c/p392t_chance_t_4.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p392t_chance_t_5 := descriptors
ORACLE_C.p392t_chance_t_5 := chance_tilde_setup=src/audio/chance~.c
ORACLE_SHARED.p392t_chance_t_5 := src/shared/random.c
p392t_chance_t_5-libpd p392t_chance_t_5-pdlang: golden/libpd-c/p392t_chance_t_5.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p392t_match_2 := descriptors
ORACLE_C.p392t_match_2 := match_tilde_setup=src/audio/match~.c
p392t_match_2-libpd p392t_match_2-pdlang: golden/libpd-c/p392t_match_2.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p392t_match_3 := descriptors
ORACLE_C.p392t_match_3 := match_tilde_setup=src/audio/match~.c
EXT_LIB.p392t_match_3 := 1
p392t_match_3-libpd p392t_match_3-pdlang: golden/libpd-c/p392t_match_3.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p392t_match_4 := descriptors
ORACLE_C.p392t_match_4 := match_tilde_setup=src/audio/match~.c
p392t_match_4-libpd p392t_match_4-pdlang: golden/libpd-c/p392t_match_4.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p392t_match_5 := descriptors
ORACLE_C.p392t_match_5 := match_tilde_setup=src/audio/match~.c
p392t_match_5-libpd p392t_match_5-pdlang: golden/libpd-c/p392t_match_5.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p392t_pack2_1 := descriptors
ORACLE_C.p392t_pack2_1 := pack2_setup=src/control/pack2.c
p392t_pack2_1-libpd p392t_pack2_1-pdlang: golden/libpd-c/p392t_pack2_1.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p392t_pack2_3 := descriptors
ORACLE_C.p392t_pack2_3 := pack2_setup=src/control/pack2.c
p392t_pack2_3-libpd p392t_pack2_3-pdlang: golden/libpd-c/p392t_pack2_3.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p392t_pack2_8 := descriptors
ORACLE_C.p392t_pack2_8 := pack2_setup=src/control/pack2.c
p392t_pack2_8-libpd p392t_pack2_8-pdlang: golden/libpd-c/p392t_pack2_8.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p392t_rta_2 := descriptors
ORACLE_C.p392t_rta_2 := routeall_setup=src/control/routeall.c
p392t_rta_2-libpd p392t_rta_2-pdlang: golden/libpd-c/p392t_rta_2.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p392t_rta_3 := descriptors
ORACLE_C.p392t_rta_3 := routeall_setup=src/control/routeall.c
p392t_rta_3-libpd p392t_rta_3-pdlang: golden/libpd-c/p392t_rta_3.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p392t_rta_4 := descriptors
ORACLE_C.p392t_rta_4 := routeall_setup=src/control/routeall.c
p392t_rta_4-libpd p392t_rta_4-pdlang: golden/libpd-c/p392t_rta_4.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p392t_rta_5 := descriptors
ORACLE_C.p392t_rta_5 := routeall_setup=src/control/routeall.c
p392t_rta_5-libpd p392t_rta_5-pdlang: golden/libpd-c/p392t_rta_5.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p392t_rta_index := descriptors
ORACLE_C.p392t_rta_index := routeall_setup=src/control/routeall.c
p392t_rta_index-libpd p392t_rta_index-pdlang: golden/libpd-c/p392t_rta_index.out
	exact $@ $^
	trace $@ $^

EXT_PATH.p392t_rta_mix := descriptors
ORACLE_C.p392t_rta_mix := routeall_setup=src/control/routeall.c
EXT_LIB.p392t_rta_mix := 1
p392t_rta_mix-libpd p392t_rta_mix-pdlang: golden/libpd-c/p392t_rta_mix.out
	exact $@ $^
	trace $@ $^

EXT_PATH.pel_a_args_bare := descriptors
ORACLE_C.pel_a_args_bare := args_setup=src/control/args.c
pel_a_args_bare-libpd pel_a_args_bare-pdlang: golden/libpd-c/pel_a_args_bare.out
	exact $@ $^
	trace $@ $^

EXT_PATH.pel_a_args_break := descriptors
ORACLE_C.pel_a_args_break := args_setup=src/control/args.c pel_prefix_setup=tests/suite/prefix.c
pel_a_args_break-libpd pel_a_args_break-pdlang: golden/libpd-c/pel_a_args_break.out
	exact $@ $^
	trace $@ $^

EXT_PATH.pel_a_args_print := descriptors
ORACLE_C.pel_a_args_print := args_setup=src/control/args.c pel_prefix_setup=tests/suite/prefix.c
pel_a_args_print-libpd pel_a_args_print-pdlang: golden/libpd-c/pel_a_args_print.out
	exact $@ $^
	trace $@ $^

EXT_PATH.pel_a_args_route := descriptors
ORACLE_C.pel_a_args_route := args_setup=src/control/args.c pel_prefix_setup=tests/suite/prefix.c
pel_a_args_route-libpd pel_a_args_route-pdlang: golden/libpd-c/pel_a_args_route.out
	exact $@ $^
	trace $@ $^

EXT_PATH.pel_a_args_sig := descriptors
ORACLE_C.pel_a_args_sig := lb_setup=src/aliases/lb.c args_setup=src/control/args.c pel_prefix_setup=tests/suite/prefix.c
pel_a_args_sig-libpd pel_a_args_sig-pdlang: golden/libpd-c/pel_a_args_sig.out
	exact $@ $^
	trace $@ $^

EXT_PATH.pel_b_lib_comb_filt := descriptors
ORACLE_C.pel_b_lib_comb_filt := setup_comb0x2efilt_tilde=src/audio/comb.filt~.c
EXT_LIB.pel_b_lib_comb_filt := 1
pel_b_lib_comb_filt-libpd pel_b_lib_comb_filt-pdlang: golden/libpd-c/pel_b_lib_comb_filt.out
	exact $@ $^
	trace $@ $^

EXT_PATH.pel_b_moog_white := descriptors
ORACLE_C.pel_b_moog_white := white_tilde_setup=src/audio/white~.c moog_tilde_setup=src/audio/moog~.c
ORACLE_SHARED.pel_b_moog_white := src/shared/random.c src/shared/magic.c
ORACLE_ONLY.pel_b_moog_white := tests/suite/clock0.c
pel_b_moog_white-libpd pel_b_moog_white-pdlang: golden/libpd-c/pel_b_moog_white.out
	exact $@ $^
	trace $@ $^

EXT_PATH.pel_brk_a := descriptors
ORACLE_C.pel_brk_a := break_setup=src/control/break.c
EXT_LIB.pel_brk_a := 1
pel_brk_a-libpd pel_brk_a-pdlang: golden/libpd-c/pel_brk_a.out
	exact $@ $^
	trace $@ $^

EXT_PATH.pel_brk_dollar := descriptors
ORACLE_C.pel_brk_dollar := break_setup=src/control/break.c
pel_brk_dollar-libpd pel_brk_dollar-pdlang: golden/libpd-c/pel_brk_dollar.out
	exact $@ $^
	trace $@ $^

EXT_PATH.pel_brk_first := descriptors
ORACLE_C.pel_brk_first := break_setup=src/control/break.c
pel_brk_first-libpd pel_brk_first-pdlang: golden/libpd-c/pel_brk_first.out
	exact $@ $^
	trace $@ $^

EXT_PATH.pel_brk_kw := descriptors
ORACLE_C.pel_brk_kw := break_setup=src/control/break.c
pel_brk_kw-libpd pel_brk_kw-pdlang: golden/libpd-c/pel_brk_kw.out
	exact $@ $^
	trace $@ $^

EXT_PATH.pel_brk_none := descriptors
ORACLE_C.pel_brk_none := break_setup=src/control/break.c
pel_brk_none-libpd pel_brk_none-pdlang: golden/libpd-c/pel_brk_none.out
	exact $@ $^
	trace $@ $^

EXT_PATH.pel_brk_refused_parts := descriptors
pel_brk_refused_parts-libpd pel_brk_refused_parts-pdlang:
	refused $@ $^ 'for which an outlet would need more than 64 arms, is not lowered in libpd / pdlang mode'

EXT_PATH.pel_brk_refused_runsym := descriptors
pel_brk_refused_runsym-libpd pel_brk_refused_runsym-pdlang:
	refused $@ $^ 'into this object is not lowered by the run-time queue'

EXT_PATH.pel_brk_slot := descriptors
ORACLE_C.pel_brk_slot := break_setup=src/control/break.c
pel_brk_slot-libpd pel_brk_slot-pdlang: golden/libpd-c/pel_brk_slot.out
	exact $@ $^
	trace $@ $^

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

EXT_PATH.pel_c_chance := descriptors
ORACLE_C.pel_c_chance := chance_setup=src/control/chance.c
ORACLE_SHARED.pel_c_chance := src/shared/random.c
pel_c_chance-libpd pel_c_chance-pdlang: golden/libpd-c/pel_c_chance.out
	exact $@ $^
	trace $@ $^

EXT_PATH.pel_c_changed := descriptors
ORACLE_C.pel_c_changed := changed_setup=src/control/changed.c
pel_c_changed-libpd pel_c_changed-pdlang: golden/libpd-c/pel_c_changed.out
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

EXT_PATH.pel_c_initmess := descriptors
ORACLE_C.pel_c_initmess := initmess_setup=src/control/initmess.c
pel_c_initmess-libpd pel_c_initmess-pdlang: golden/libpd-c/pel_c_initmess.out
	exact $@ $^
	trace $@ $^

EXT_PATH.pel_c_lb := descriptors
ORACLE_C.pel_c_lb := lb_setup=src/aliases/lb.c
pel_c_lb-libpd pel_c_lb-pdlang: golden/libpd-c/pel_c_lb.out
	exact $@ $^
	trace $@ $^

EXT_PATH.pel_c_limit := descriptors
ORACLE_C.pel_c_limit := limit_setup=src/control/limit.c
pel_c_limit-libpd pel_c_limit-pdlang: golden/libpd-c/pel_c_limit.out
	exact $@ $^
	trace $@ $^

EXT_PATH.pel_c_loadbanger := descriptors
ORACLE_C.pel_c_loadbanger := loadbanger_setup=src/control/loadbanger.c
pel_c_loadbanger-libpd pel_c_loadbanger-pdlang: golden/libpd-c/pel_c_loadbanger.out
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

EXT_PATH.pel_c_op := descriptors
ORACLE_C.pel_c_op := op_setup=src/control/op.c
pel_c_op-libpd pel_c_op-pdlang: golden/libpd-c/pel_c_op.out
	exact $@ $^
	trace $@ $^

EXT_PATH.pel_c_order := descriptors
ORACLE_C.pel_c_order := order_setup=src/control/order.c
pel_c_order-libpd pel_c_order-pdlang: golden/libpd-c/pel_c_order.out
	exact $@ $^
	trace $@ $^

EXT_PATH.pel_c_pack2 := descriptors
ORACLE_C.pel_c_pack2 := pack2_setup=src/control/pack2.c
pel_c_pack2-libpd pel_c_pack2-pdlang: golden/libpd-c/pel_c_pack2.out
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

EXT_PATH.pel_c_rand_f := descriptors
ORACLE_C.pel_c_rand_f := setup_rand0x2ef=src/control/rand.f.c
ORACLE_SHARED.pel_c_rand_f := src/shared/random.c
pel_c_rand_f-libpd pel_c_rand_f-pdlang: golden/libpd-c/pel_c_rand_f.out
	exact $@ $^
	trace $@ $^

EXT_PATH.pel_c_rand_hist := descriptors
ORACLE_C.pel_c_rand_hist := setup_rand0x2ehist=src/control/rand.hist.c
ORACLE_SHARED.pel_c_rand_hist := src/shared/random.c
pel_c_rand_hist-libpd pel_c_rand_hist-pdlang: golden/libpd-c/pel_c_rand_hist.out
	exact $@ $^
	trace $@ $^

EXT_PATH.pel_c_rand_i := descriptors
ORACLE_C.pel_c_rand_i := setup_rand0x2ei=src/control/rand.i.c
ORACLE_SHARED.pel_c_rand_i := src/shared/random.c
pel_c_rand_i-libpd pel_c_rand_i-pdlang: golden/libpd-c/pel_c_rand_i.out
	exact $@ $^
	trace $@ $^

EXT_PATH.pel_c_rand_u := descriptors
ORACLE_C.pel_c_rand_u := setup_rand0x2eu=src/control/rand.u.c
ORACLE_SHARED.pel_c_rand_u := src/shared/random.c
pel_c_rand_u-libpd pel_c_rand_u-pdlang: golden/libpd-c/pel_c_rand_u.out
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

EXT_PATH.pel_c_robin := descriptors
ORACLE_C.pel_c_robin := robin_setup=src/control/robin.c
pel_c_robin-libpd pel_c_robin-pdlang: golden/libpd-c/pel_c_robin.out
	exact $@ $^
	trace $@ $^

EXT_PATH.pel_c_routeall := descriptors
ORACLE_C.pel_c_routeall := routeall_setup=src/control/routeall.c
pel_c_routeall-libpd pel_c_routeall-pdlang: golden/libpd-c/pel_c_routeall.out
	exact $@ $^
	trace $@ $^

EXT_PATH.pel_c_router := descriptors
ORACLE_C.pel_c_router := router_setup=src/control/router.c
pel_c_router-libpd pel_c_router-pdlang: golden/libpd-c/pel_c_router.out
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

EXT_PATH.pel_c_tempo := descriptors
ORACLE_C.pel_c_tempo := tempo_setup=src/control/tempo.c
ORACLE_SHARED.pel_c_tempo := src/shared/random.c
pel_c_tempo-libpd pel_c_tempo-pdlang: golden/libpd-c/pel_c_tempo.out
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

EXT_PATH.pel_cb_abs := descriptors
pel_cb_abs-libpd pel_cb_abs-pdlang:
	refused $@ $^ '`closebang` in a sub-patch or an abstraction: Pd calls the `loadbang` method of the C external with `LB_CLOSE` when the patch closes, and pdlang builds no close-time call'

EXT_PATH.pel_cb_bare := descriptors
ORACLE_C.pel_cb_bare := closebang_setup=src/control/closebang.c
pel_cb_bare-libpd pel_cb_bare-pdlang: golden/libpd-c/pel_cb_bare.out
	exact $@ $^
	trace $@ $^

EXT_PATH.pel_cb_else := descriptors
ORACLE_C.pel_cb_else := closebang_setup=src/control/closebang.c pel_prefix_setup=tests/suite/prefix.c
pel_cb_else-libpd pel_cb_else-pdlang: golden/libpd-c/pel_cb_else.out
	exact $@ $^
	trace $@ $^

EXT_PATH.pel_cb_refused_in := descriptors
pel_cb_refused_in-libpd pel_cb_refused_in-pdlang:
	refused $@ $^ 'a connection into inlet 0 of `closebang`, a C external with no inlet'

EXT_PATH.pel_cb_sub := descriptors
pel_cb_sub-libpd pel_cb_sub-pdlang:
	refused $@ $^ '`closebang` in a sub-patch or an abstraction: Pd calls the `loadbang` method of the C external with `LB_CLOSE` when the patch closes, and pdlang builds no close-time call'

EXT_PATH.pel_ceil_word := descriptors
ORACLE_C.pel_ceil_word := ceil_setup=src/control/ceil.c
pel_ceil_word-libpd pel_ceil_word-pdlang: golden/libpd-c/pel_ceil_word.out
	exact $@ $^
	trace $@ $^

EXT_PATH.pel_cf_abs := descriptors
ORACLE_C.pel_cf_abs := setup_conv0x2efilt_tilde=src/audio/conv.filt~.c
ORACLE_SHARED.pel_cf_abs := src/shared/buffer.c
pel_cf_abs-libpd pel_cf_abs-pdlang: golden/libpd-c/pel_cf_abs.out
	exact $@ $^
	trace $@ $^

EXT_PATH.pel_cf_arr := descriptors
ORACLE_C.pel_cf_arr := setup_conv0x2efilt_tilde=src/audio/conv.filt~.c
ORACLE_SHARED.pel_cf_arr := src/shared/buffer.c
pel_cf_arr-libpd pel_cf_arr-pdlang: golden/libpd-c/pel_cf_arr.out
	exact $@ $^
	trace $@ $^

EXT_PATH.pel_cf_cap := descriptors
ORACLE_C.pel_cf_cap := setup_conv0x2efilt_tilde=src/audio/conv.filt~.c
ORACLE_SHARED.pel_cf_cap := src/shared/buffer.c
pel_cf_cap-libpd pel_cf_cap-pdlang: golden/libpd-c/pel_cf_cap.out
	exact $@ $^
	trace $@ $^

EXT_PATH.pel_cf_clear := descriptors
ORACLE_C.pel_cf_clear := setup_conv0x2efilt_tilde=src/audio/conv.filt~.c
ORACLE_SHARED.pel_cf_clear := src/shared/buffer.c
pel_cf_clear-libpd pel_cf_clear-pdlang: golden/libpd-c/pel_cf_clear.out
	exact $@ $^
	trace $@ $^

EXT_PATH.pel_cf_lib_ir := descriptors
ORACLE_C.pel_cf_lib_ir := setup_conv0x2efilt_tilde=src/audio/conv.filt~.c
ORACLE_SHARED.pel_cf_lib_ir := src/shared/buffer.c
EXT_LIB.pel_cf_lib_ir := 1
pel_cf_lib_ir-libpd pel_cf_lib_ir-pdlang: golden/libpd-c/pel_cf_lib_ir.out
	exact $@ $^
	trace $@ $^

EXT_PATH.pel_cf_none := descriptors
ORACLE_C.pel_cf_none := setup_conv0x2efilt_tilde=src/audio/conv.filt~.c
ORACLE_SHARED.pel_cf_none := src/shared/buffer.c
pel_cf_none-libpd pel_cf_none-pdlang: golden/libpd-c/pel_cf_none.out
	exact $@ $^
	trace $@ $^

EXT_PATH.pel_cf_pre := descriptors
ORACLE_C.pel_cf_pre := setup_conv0x2efilt_tilde=src/audio/conv.filt~.c
ORACLE_SHARED.pel_cf_pre := src/shared/buffer.c
pel_cf_pre-libpd pel_cf_pre-pdlang: golden/libpd-c/pel_cf_pre.out
	exact $@ $^
	trace $@ $^

EXT_PATH.pel_cf_refused_set := descriptors
pel_cf_refused_set-libpd pel_cf_refused_set-pdlang:
	refused $@ $^ 'a `set` message into `conv.filt~` names its table at run time'

EXT_PATH.pel_chg_chain := descriptors
ORACLE_C.pel_chg_chain := router_setup=src/control/router.c changed_setup=src/control/changed.c
pel_chg_chain-libpd pel_chg_chain-pdlang: golden/libpd-c/pel_chg_chain.out
	exact $@ $^
	trace $@ $^

EXT_PATH.pel_chg_f := descriptors
ORACLE_C.pel_chg_f := changed_setup=src/control/changed.c
pel_chg_f-libpd pel_chg_f-pdlang: golden/libpd-c/pel_chg_f.out
	exact $@ $^
	trace $@ $^

EXT_PATH.pel_chg_fresh := descriptors
ORACLE_C.pel_chg_fresh := changed_setup=src/control/changed.c
pel_chg_fresh-libpd pel_chg_fresh-pdlang: golden/libpd-c/pel_chg_fresh.out
	exact $@ $^
	trace $@ $^

EXT_PATH.pel_chg_init := descriptors
ORACLE_C.pel_chg_init := changed_setup=src/control/changed.c
pel_chg_init-libpd pel_chg_init-pdlang: golden/libpd-c/pel_chg_init.out
	exact $@ $^
	trace $@ $^

EXT_PATH.pel_chg_mix := descriptors
ORACLE_C.pel_chg_mix := changed_setup=src/control/changed.c
EXT_LIB.pel_chg_mix := 1
pel_chg_mix-libpd pel_chg_mix-pdlang: golden/libpd-c/pel_chg_mix.out
	exact $@ $^
	trace $@ $^

EXT_PATH.pel_chg_one := descriptors
ORACLE_C.pel_chg_one := changed_setup=src/control/changed.c
pel_chg_one-libpd pel_chg_one-pdlang: golden/libpd-c/pel_chg_one.out
	exact $@ $^
	trace $@ $^

EXT_PATH.pel_chg_rin := descriptors
ORACLE_C.pel_chg_rin := changed_setup=src/control/changed.c
pel_chg_rin-libpd pel_chg_rin-pdlang: golden/libpd-c/pel_chg_rin.out
	exact $@ $^
	trace $@ $^

EXT_PATH.pel_chg_rkinds := descriptors
ORACLE_C.pel_chg_rkinds := changed_setup=src/control/changed.c
pel_chg_rkinds-libpd pel_chg_rkinds-pdlang: golden/libpd-c/pel_chg_rkinds.out
	exact $@ $^
	trace $@ $^

EXT_PATH.pel_chg_twice := descriptors
ORACLE_C.pel_chg_twice := changed_setup=src/control/changed.c
pel_chg_twice-libpd pel_chg_twice-pdlang: golden/libpd-c/pel_chg_twice.out
	exact $@ $^
	trace $@ $^

EXT_PATH.pel_d_default_args := descriptors
ORACLE_C.pel_d_default_args := args_setup=src/control/args.c default_setup=src/control/default.c pel_prefix_setup=tests/suite/prefix.c
pel_d_default_args-libpd pel_d_default_args-pdlang: golden/libpd-c/pel_d_default_args.out
	exact $@ $^
	trace $@ $^

EXT_PATH.pel_d_default_pass := descriptors
ORACLE_C.pel_d_default_pass := default_setup=src/control/default.c pel_prefix_setup=tests/suite/prefix.c
pel_d_default_pass-libpd pel_d_default_pass-pdlang: golden/libpd-c/pel_d_default_pass.out
	exact $@ $^
	trace $@ $^

EXT_PATH.pel_d_default_print := descriptors
ORACLE_C.pel_d_default_print := default_setup=src/control/default.c pel_prefix_setup=tests/suite/prefix.c
pel_d_default_print-libpd pel_d_default_print-pdlang: golden/libpd-c/pel_d_default_print.out
	exact $@ $^
	trace $@ $^

EXT_PATH.pel_d_default_sig := descriptors
ORACLE_C.pel_d_default_sig := args_setup=src/control/args.c default_setup=src/control/default.c pel_prefix_setup=tests/suite/prefix.c
pel_d_default_sig-libpd pel_d_default_sig-pdlang: golden/libpd-c/pel_d_default_sig.out
	exact $@ $^
	trace $@ $^

EXT_PATH.pel_del_chain := descriptors
ORACLE_C.pel_del_chain := delace_setup=src/control/delace.c changed_setup=src/control/changed.c
pel_del_chain-libpd pel_del_chain-pdlang: golden/libpd-c/pel_del_chain.out
	exact $@ $^
	trace $@ $^

EXT_PATH.pel_del_mix := descriptors
ORACLE_C.pel_del_mix := delace_setup=src/control/delace.c
EXT_LIB.pel_del_mix := 1
pel_del_mix-libpd pel_del_mix-pdlang: golden/libpd-c/pel_del_mix.out
	exact $@ $^
	trace $@ $^

EXT_PATH.pel_del_one := descriptors
ORACLE_C.pel_del_one := delace_setup=src/control/delace.c
pel_del_one-libpd pel_del_one-pdlang: golden/libpd-c/pel_del_one.out
	exact $@ $^
	trace $@ $^

EXT_PATH.pel_del_post := descriptors
ORACLE_C.pel_del_post := delace_setup=src/control/delace.c
pel_del_post-libpd pel_del_post-pdlang: golden/libpd-c/pel_del_post.out
	exact $@ $^
	trace $@ $^

EXT_PATH.pel_del_refused_runsym := descriptors
pel_del_refused_runsym-libpd pel_del_refused_runsym-pdlang:
	refused $@ $^ 'into this object is not lowered by the run-time queue'

EXT_PATH.pel_del_run := descriptors
ORACLE_C.pel_del_run := delace_setup=src/control/delace.c
pel_del_run-libpd pel_del_run-pdlang: golden/libpd-c/pel_del_run.out
	exact $@ $^
	trace $@ $^

EXT_PATH.pel_del_word := descriptors
ORACLE_C.pel_del_word := delace_setup=src/control/delace.c
pel_del_word-libpd pel_del_word-pdlang: golden/libpd-c/pel_del_word.out
	exact $@ $^
	trace $@ $^

EXT_PATH.pel_e_dsymc := descriptors
ORACLE_C.pel_e_dsymc := loadbanger_setup=src/control/loadbanger.c dollsym_setup=src/control/dollsym.c pel_prefix_setup=tests/suite/prefix.c
pel_e_dsymc-libpd pel_e_dsymc-pdlang: golden/libpd-c/pel_e_dsymc.out
	exact $@ $^
	trace $@ $^

EXT_PATH.pel_e_fmt := descriptors
ORACLE_C.pel_e_fmt := loadbanger_setup=src/control/loadbanger.c format_setup=src/control/format.c receiver_setup=src/control/receiver.c sender_setup=src/control/sender.c pel_prefix_setup=tests/suite/prefix.c
pel_e_fmt-libpd pel_e_fmt-pdlang: golden/libpd-c/pel_e_fmt.out
	exact $@ $^
	trace $@ $^

EXT_PATH.pel_egn_list := descriptors
ORACLE_C.pel_egn_list := envgen_tilde_setup=src/audio/envgen~.c
ORACLE_SHARED.pel_egn_list := src/shared/buffer.c
pel_egn_list-libpd pel_egn_list-pdlang: golden/libpd-c/pel_egn_list.out
	exact $@ $^
	trace $@ $^

EXT_PATH.pel_egn_pf := descriptors
ORACLE_C.pel_egn_pf := envgen_tilde_setup=src/audio/envgen~.c
ORACLE_SHARED.pel_egn_pf := src/shared/buffer.c
pel_egn_pf-libpd pel_egn_pf-pdlang: golden/libpd-c/pel_egn_pf.out
	exact $@ $^
	trace $@ $^

EXT_PATH.pel_egn_retrig := descriptors
ORACLE_C.pel_egn_retrig := envgen_tilde_setup=src/audio/envgen~.c
ORACLE_SHARED.pel_egn_retrig := src/shared/buffer.c
pel_egn_retrig-libpd pel_egn_retrig-pdlang: golden/libpd-c/pel_egn_retrig.out
	exact $@ $^
	trace $@ $^

EXT_PATH.pel_egn_sig := descriptors
ORACLE_C.pel_egn_sig := envgen_tilde_setup=src/audio/envgen~.c
ORACLE_SHARED.pel_egn_sig := src/shared/buffer.c
pel_egn_sig-libpd pel_egn_sig-pdlang: golden/libpd-c/pel_egn_sig.out
	exact $@ $^
	trace $@ $^

EXT_PATH.pel_egs_flag := descriptors
pel_egs_flag-libpd pel_egs_flag-pdlang:
	refused $@ $^ 'has the flag `-suspoint` with 2 after it at creation argument 0: a value other than 0 turns on a heap leak of `envgen~`, where each `attack` keeps a block the C external never frees'

EXT_PATH.pel_egs_flagm := descriptors
pel_egs_flagm-libpd pel_egs_flagm-pdlang:
	refused $@ $^ 'has the flag `-suspoint` with 2 after it at creation argument 0: a value other than 0 turns on a heap leak of `envgen~`, where each `attack` keeps a block the C external never frees'

EXT_PATH.pel_egs_msg := descriptors
pel_egs_msg-libpd pel_egs_msg-pdlang:
	refused $@ $^ 'a `suspoint` message into `envgen~` turns on a heap leak, where each `attack` keeps a block the C external never frees'

EXT_PATH.pel_f_before := descriptors
ORACLE_C.pel_f_before := receiver_setup=src/control/receiver.c pel_prefix_setup=tests/suite/prefix.c
pel_f_before-libpd pel_f_before-pdlang: golden/libpd-c/pel_f_before.out
	exact $@ $^
	trace $@ $^

EXT_PATH.pel_f_dsym := descriptors
ORACLE_C.pel_f_dsym := loadbanger_setup=src/control/loadbanger.c dollsym_setup=src/control/dollsym.c receiver_setup=src/control/receiver.c pel_prefix_setup=tests/suite/prefix.c
pel_f_dsym-libpd pel_f_dsym-pdlang: golden/libpd-c/pel_f_dsym.out
	exact $@ $^
	trace $@ $^

EXT_PATH.pel_f_fmt := descriptors
ORACLE_C.pel_f_fmt := loadbanger_setup=src/control/loadbanger.c format_setup=src/control/format.c receiver_setup=src/control/receiver.c pel_prefix_setup=tests/suite/prefix.c
pel_f_fmt-libpd pel_f_fmt-pdlang: golden/libpd-c/pel_f_fmt.out
	exact $@ $^
	trace $@ $^

EXT_PATH.pel_f_symobj := descriptors
ORACLE_C.pel_f_symobj := receiver_setup=src/control/receiver.c pel_prefix_setup=tests/suite/prefix.c
pel_f_symobj-libpd pel_f_symobj-pdlang: golden/libpd-c/pel_f_symobj.out
	exact $@ $^
	trace $@ $^

EXT_PATH.pel_f_twice := descriptors
ORACLE_C.pel_f_twice := receiver_setup=src/control/receiver.c pel_prefix_setup=tests/suite/prefix.c
pel_f_twice-libpd pel_f_twice-pdlang: golden/libpd-c/pel_f_twice.out
	exact $@ $^
	trace $@ $^

EXT_PATH.pel_fac_24 := descriptors
ORACLE_C.pel_fac_24 := factor_setup=src/control/factor.c
pel_fac_24-libpd pel_fac_24-pdlang: golden/libpd-c/pel_fac_24.out
	exact $@ $^
	trace $@ $^

EXT_PATH.pel_fac_a := descriptors
ORACLE_C.pel_fac_a := factor_setup=src/control/factor.c
EXT_LIB.pel_fac_a := 1
pel_fac_a-libpd pel_fac_a-pdlang: golden/libpd-c/pel_fac_a.out
	exact $@ $^
	trace $@ $^

EXT_PATH.pel_fac_prime := descriptors
ORACLE_C.pel_fac_prime := factor_setup=src/control/factor.c
pel_fac_prime-libpd pel_fac_prime-pdlang: golden/libpd-c/pel_fac_prime.out
	exact $@ $^
	trace $@ $^

EXT_PATH.pel_fb_rin := descriptors
ORACLE_C.pel_fb_rin := float2bits_setup=src/control/float2bits.c
pel_fb_rin-libpd pel_fb_rin-pdlang: golden/libpd-c/pel_fb_rin.out
	exact $@ $^
	trace $@ $^

EXT_PATH.pel_fb_route := descriptors
ORACLE_C.pel_fb_route := float2bits_setup=src/control/float2bits.c
EXT_LIB.pel_fb_route := 1
pel_fb_route-libpd pel_fb_route-pdlang: golden/libpd-c/pel_fb_route.out
	exact $@ $^
	trace $@ $^

EXT_PATH.pel_fb_set := descriptors
ORACLE_C.pel_fb_set := float2bits_setup=src/control/float2bits.c
pel_fb_set-libpd pel_fb_set-pdlang: golden/libpd-c/pel_fb_set.out
	exact $@ $^
	trace $@ $^

EXT_PATH.pel_fb_split := descriptors
ORACLE_C.pel_fb_split := float2bits_setup=src/control/float2bits.c
EXT_LIB.pel_fb_split := 1
pel_fb_split-libpd pel_fb_split-pdlang: golden/libpd-c/pel_fb_split.out
	exact $@ $^
	trace $@ $^

EXT_PATH.pel_fdn_16 := descriptors
ORACLE_C.pel_fdn_16 := setup_fdn0x2erev_tilde=src/audio/fdn.rev~.c
pel_fdn_16-libpd pel_fdn_16-pdlang: golden/libpd-c/pel_fdn_16.out
	exact $@ $^
	trace $@ $^

EXT_PATH.pel_fdn_20 := descriptors
ORACLE_C.pel_fdn_20 := setup_fdn0x2erev_tilde=src/audio/fdn.rev~.c
pel_fdn_20-libpd pel_fdn_20-pdlang: golden/libpd-c/pel_fdn_20.out
	exact $@ $^
	trace $@ $^

EXT_PATH.pel_fdn_msg := descriptors
ORACLE_C.pel_fdn_msg := setup_fdn0x2erev_tilde=src/audio/fdn.rev~.c
pel_fdn_msg-libpd pel_fdn_msg-pdlang: golden/libpd-c/pel_fdn_msg.out
	exact $@ $^
	trace $@ $^

EXT_PATH.pel_fdn_refused_21 := descriptors
pel_fdn_refused_21-libpd pel_fdn_refused_21-pdlang:
	refused $@ $^ '`fdn.rev~ -size 21`: its descriptor'\''s `heap_pow2` line gives 8417392 bytes of heap, past the 8388608 the externals runtime measured the line in'

EXT_PATH.pel_fdn_refused_bare := descriptors
pel_fdn_refused_bare-libpd pel_fdn_refused_bare-pdlang:
	refused $@ $^ '`fdn.rev~`: its descriptor'\''s `heap_pow2` line gives 33583216 bytes of heap, past the 8388608 the externals runtime measured the line in'

EXT_PATH.pel_fdn_refused_exp := descriptors
pel_fdn_refused_exp-libpd pel_fdn_refused_exp-pdlang:
	refused $@ $^ 'has the flag `-exp` at creation argument 2: with it the constructor of `fdn.rev~` never returns'

EXT_PATH.pel_g_empty := descriptors
ORACLE_C.pel_g_empty := receiver_setup=src/control/receiver.c pel_prefix_setup=tests/suite/prefix.c
pel_g_empty-libpd pel_g_empty-pdlang: golden/libpd-c/pel_g_empty.out
	exact $@ $^
	trace $@ $^

EXT_PATH.pel_g_head := descriptors
ORACLE_C.pel_g_head := receiver_setup=src/control/receiver.c pel_prefix_setup=tests/suite/prefix.c
pel_g_head-libpd pel_g_head-pdlang: golden/libpd-c/pel_g_head.out
	exact $@ $^
	trace $@ $^

EXT_PATH.pel_g_m13 := descriptors
ORACLE_C.pel_g_m13 := receiver_setup=src/control/receiver.c pel_prefix_setup=tests/suite/prefix.c
pel_g_m13-libpd pel_g_m13-pdlang: golden/libpd-c/pel_g_m13.out
	exact $@ $^
	trace $@ $^

EXT_PATH.pel_g_refused_open := descriptors
pel_g_refused_open-libpd pel_g_refused_open-pdlang:
	refused $@ $^ 'whose ids the run-time queue'\''s interval analysis does not bound'

EXT_PATH.pel_g_shared := descriptors
ORACLE_C.pel_g_shared := receiver_setup=src/control/receiver.c pel_prefix_setup=tests/suite/prefix.c
pel_g_shared-libpd pel_g_shared-pdlang: golden/libpd-c/pel_g_shared.out
	exact $@ $^
	trace $@ $^

EXT_PATH.pel_h_lb_order := descriptors
ORACLE_C.pel_h_lb_order := lb_setup=src/aliases/lb.c
pel_h_lb_order-libpd pel_h_lb_order-pdlang: golden/libpd-c/pel_h_lb_order.out
	exact $@ $^
	trace $@ $^

EXT_PATH.pel_h_loadbanger := descriptors
ORACLE_C.pel_h_loadbanger := loadbanger_setup=src/control/loadbanger.c
pel_h_loadbanger-libpd pel_h_loadbanger-pdlang: golden/libpd-c/pel_h_loadbanger.out
	exact $@ $^
	trace $@ $^

EXT_PATH.pel_hf_avg5000 := descriptors
ORACLE_C.pel_hf_avg5000 := setup_mov0x2eavg_tilde=src/audio/mov.avg~.c
EXT_LIB.pel_hf_avg5000 := 1
pel_hf_avg5000-libpd pel_hf_avg5000-pdlang: golden/libpd-c/pel_hf_avg5000.out
	exact $@ $^
	trace $@ $^

EXT_PATH.pel_hf_comb2000 := descriptors
ORACLE_C.pel_hf_comb2000 := setup_comb0x2erev_tilde=src/audio/comb.rev~.c
EXT_LIB.pel_hf_comb2000 := 1
pel_hf_comb2000-libpd pel_hf_comb2000-pdlang: golden/libpd-c/pel_hf_comb2000.out
	exact $@ $^
	trace $@ $^

EXT_PATH.pel_hf_refused_filt := descriptors
pel_hf_refused_filt-libpd pel_hf_refused_filt-pdlang:
	refused $@ $^ 'creation argument 0 (200000) sizes the heap of `allpass.filt~`, which its descriptor'\''s `heap_args` line measured from 0 to 100000'

EXT_PATH.pel_hot_bang := descriptors
ORACLE_C.pel_hot_bang := hot_setup=src/control/hot.c
pel_hot_bang-libpd pel_hot_bang-pdlang: golden/libpd-c/pel_hot_bang.out
	exact $@ $^
	trace $@ $^

EXT_PATH.pel_hot_f := descriptors
ORACLE_C.pel_hot_f := hot_setup=src/control/hot.c
pel_hot_f-libpd pel_hot_f-pdlang: golden/libpd-c/pel_hot_f.out
	exact $@ $^
	trace $@ $^

EXT_PATH.pel_hot_kinds := descriptors
ORACLE_C.pel_hot_kinds := hot_setup=src/control/hot.c
pel_hot_kinds-libpd pel_hot_kinds-pdlang: golden/libpd-c/pel_hot_kinds.out
	exact $@ $^
	trace $@ $^

EXT_PATH.pel_hot_mix := descriptors
ORACLE_C.pel_hot_mix := hot_setup=src/control/hot.c
EXT_LIB.pel_hot_mix := 1
pel_hot_mix-libpd pel_hot_mix-pdlang: golden/libpd-c/pel_hot_mix.out
	exact $@ $^
	trace $@ $^

EXT_PATH.pel_hot_refused_made := descriptors
pel_hot_refused_made-libpd pel_hot_refused_made-pdlang:
	refused $@ $^ 'a message into a C external that keeps it and sends it later, from a source whose messages are not all known'

EXT_PATH.pel_hot_run := descriptors
ORACLE_C.pel_hot_run := hot_setup=src/control/hot.c
pel_hot_run-libpd pel_hot_run-pdlang: golden/libpd-c/pel_hot_run.out
	exact $@ $^
	trace $@ $^

EXT_PATH.pel_hot_set := descriptors
ORACLE_C.pel_hot_set := hot_setup=src/control/hot.c
pel_hot_set-libpd pel_hot_set-pdlang: golden/libpd-c/pel_hot_set.out
	exact $@ $^
	trace $@ $^

EXT_PATH.pel_hot_src := descriptors
ORACLE_C.pel_hot_src := hot_setup=src/control/hot.c
pel_hot_src-libpd pel_hot_src-pdlang: golden/libpd-c/pel_hot_src.out
	exact $@ $^
	trace $@ $^

EXT_PATH.pel_hp_apr_size := descriptors
ORACLE_C.pel_hp_apr_size := setup_allpass0x2erev_tilde=src/audio/allpass.rev~.c
EXT_LIB.pel_hp_apr_size := 1
pel_hp_apr_size-libpd pel_hp_apr_size-pdlang: golden/libpd-c/pel_hp_apr_size.out
	exact $@ $^
	trace $@ $^

EXT_PATH.pel_hp_avg_grow := descriptors
ORACLE_C.pel_hp_avg_grow := setup_mov0x2eavg_tilde=src/audio/mov.avg~.c
EXT_LIB.pel_hp_avg_grow := 1
pel_hp_avg_grow-libpd pel_hp_avg_grow-pdlang: golden/libpd-c/pel_hp_avg_grow.out
	exact $@ $^
	trace $@ $^

EXT_PATH.pel_hp_avg_shrink := descriptors
ORACLE_C.pel_hp_avg_shrink := setup_mov0x2eavg_tilde=src/audio/mov.avg~.c
EXT_LIB.pel_hp_avg_shrink := 1
pel_hp_avg_shrink-libpd pel_hp_avg_shrink-pdlang: golden/libpd-c/pel_hp_avg_shrink.out
	exact $@ $^
	trace $@ $^

EXT_PATH.pel_hp_limit_quiet := descriptors
ORACLE_C.pel_hp_limit_quiet := limit_setup=src/control/limit.c
EXT_LIB.pel_hp_limit_quiet := 1
pel_hp_limit_quiet-libpd pel_hp_limit_quiet-pdlang: golden/libpd-c/pel_hp_limit_quiet.out
	exact $@ $^
	trace $@ $^

EXT_PATH.pel_hp_seq_set := descriptors
ORACLE_C.pel_hp_seq_set := sequencer_tilde_setup=src/audio/sequencer~.c
EXT_LIB.pel_hp_seq_set := 1
pel_hp_seq_set-libpd pel_hp_seq_set-pdlang: golden/libpd-c/pel_hp_seq_set.out
	exact $@ $^
	trace $@ $^

EXT_PATH.pel_hq_avg_size := descriptors
ORACLE_C.pel_hq_avg_size := setup_mov0x2eavg_tilde=src/audio/mov.avg~.c
# pel_hq_avg_size-pdlang-extlib: a run-time `size 4000` (a host event) needs 32,016 bytes past the 864 of pdlang_heap_size(), which counts no run-time message: the library build drops it with one post and keeps its buffer (the deviation ext-heap-cap, pdlang's docs/DESIGN-compat.md); the size arrives before the first block, so the audio is exact.
EXT_LIB.pel_hq_avg_size := 1
EXT_LIB_TRACE_EXTRA.pel_hq_avg_size := ^pdlang: mov\.avg~ heap full \(32016 bytes requested\), message dropped
pel_hq_avg_size-libpd pel_hq_avg_size-pdlang: golden/libpd-c/pel_hq_avg_size.out
	exact $@ $^
	trace $@ $^

EXT_PATH.pel_hq_avg_size_room := descriptors
ORACLE_C.pel_hq_avg_size_room := setup_mov0x2eavg_tilde=src/audio/mov.avg~.c
EXT_LIB.pel_hq_avg_size_room := 1
HOST_HEAP.pel_hq_avg_size_room := 32928
pel_hq_avg_size_room-libpd pel_hq_avg_size_room-pdlang: golden/libpd-c/pel_hq_avg_size_room.out
	exact $@ $^
	trace $@ $^

EXT_PATH.pel_hs_comb := descriptors
ORACLE_C.pel_hs_comb := setup_comb0x2erev_tilde=src/audio/comb.rev~.c
EXT_LIB.pel_hs_comb := 1
pel_hs_comb-libpd pel_hs_comb-pdlang: golden/libpd-c/pel_hs_comb.out
	exact $@ $^
	trace $@ $^

EXT_PATH.pel_hs_fbdel := descriptors
ORACLE_C.pel_hs_fbdel := fbdelay_tilde_setup=src/audio/fbdelay~.c
ORACLE_SHARED.pel_hs_fbdel := src/shared/buffer.c
EXT_LIB.pel_hs_fbdel := 1
pel_hs_fbdel-libpd pel_hs_fbdel-pdlang: golden/libpd-c/pel_hs_fbdel.out
	exact $@ $^
	trace $@ $^

EXT_PATH.pel_i_args_lb2 := descriptors
ORACLE_C.pel_i_args_lb2 := lb_setup=src/aliases/lb.c args_setup=src/control/args.c pel_prefix_setup=tests/suite/prefix.c
pel_i_args_lb2-libpd pel_i_args_lb2-pdlang: golden/libpd-c/pel_i_args_lb2.out
	exact $@ $^
	trace $@ $^

EXT_PATH.pel_i_fin := descriptors
ORACLE_C.pel_i_fin := lb_setup=src/aliases/lb.c loadbanger_setup=src/control/loadbanger.c pel_prefix_setup=tests/suite/prefix.c
pel_i_fin-libpd pel_i_fin-pdlang: golden/libpd-c/pel_i_fin.out
	exact $@ $^
	trace $@ $^

EXT_PATH.pel_i_init_abs := descriptors
ORACLE_C.pel_i_init_abs := lb_setup=src/aliases/lb.c loadbanger_setup=src/control/loadbanger.c
pel_i_init_abs-libpd pel_i_init_abs-pdlang: golden/libpd-c/pel_i_init_abs.out
	exact $@ $^
	trace $@ $^

EXT_PATH.pel_i_init_root := descriptors
ORACLE_C.pel_i_init_root := lb_setup=src/aliases/lb.c loadbanger_setup=src/control/loadbanger.c pel_prefix_setup=tests/suite/prefix.c
pel_i_init_root-libpd pel_i_init_root-pdlang: golden/libpd-c/pel_i_init_root.out
	exact $@ $^
	trace $@ $^

EXT_PATH.pel_i_lb_n := descriptors
ORACLE_C.pel_i_lb_n := lb_setup=src/aliases/lb.c pel_prefix_setup=tests/suite/prefix.c
pel_i_lb_n-libpd pel_i_lb_n-pdlang: golden/libpd-c/pel_i_lb_n.out
	exact $@ $^
	trace $@ $^

EXT_PATH.pel_i_loadbanger_n := descriptors
ORACLE_C.pel_i_loadbanger_n := loadbanger_setup=src/control/loadbanger.c pel_prefix_setup=tests/suite/prefix.c
pel_i_loadbanger_n-libpd pel_i_loadbanger_n-pdlang: golden/libpd-c/pel_i_loadbanger_n.out
	exact $@ $^
	trace $@ $^

EXT_PATH.pel_i_refused_init_out := descriptors
pel_i_refused_init_out-libpd pel_i_refused_init_out-pdlang:
	refused $@ $^ 'box inside an abstraction bangs when Pd has read the abstraction'\''s file'

EXT_PATH.pel_ic_f := descriptors
ORACLE_C.pel_ic_f := lb_setup=src/aliases/lb.c args_setup=src/control/args.c pel_prefix_setup=tests/suite/prefix.c
pel_ic_f-libpd pel_ic_f-pdlang: golden/libpd-c/pel_ic_f.out
	exact $@ $^
	trace $@ $^

EXT_PATH.pel_ic_insert := descriptors
ORACLE_C.pel_ic_insert := lb_setup=src/aliases/lb.c args_setup=src/control/args.c pel_prefix_setup=tests/suite/prefix.c
pel_ic_insert-libpd pel_ic_insert-pdlang: golden/libpd-c/pel_ic_insert.out
	exact $@ $^
	trace $@ $^

EXT_PATH.pel_ic_lsplit := descriptors
ORACLE_C.pel_ic_lsplit := lb_setup=src/aliases/lb.c args_setup=src/control/args.c pel_prefix_setup=tests/suite/prefix.c
pel_ic_lsplit-libpd pel_ic_lsplit-pdlang: golden/libpd-c/pel_ic_lsplit.out
	exact $@ $^
	trace $@ $^

EXT_PATH.pel_ic_refused_hot := descriptors
pel_ic_refused_hot-libpd pel_ic_refused_hot-pdlang:
	refused $@ $^ 'its bang reaches `print` ('

EXT_PATH.pel_j_im_abs := descriptors
ORACLE_C.pel_j_im_abs := initmess_setup=src/control/initmess.c
pel_j_im_abs-libpd pel_j_im_abs-pdlang: golden/libpd-c/pel_j_im_abs.out
	exact $@ $^
	trace $@ $^

EXT_PATH.pel_j_im_bang := descriptors
ORACLE_C.pel_j_im_bang := initmess_setup=src/control/initmess.c
pel_j_im_bang-libpd pel_j_im_bang-pdlang: golden/libpd-c/pel_j_im_bang.out
	exact $@ $^
	trace $@ $^

EXT_PATH.pel_j_im_order := descriptors
ORACLE_C.pel_j_im_order := initmess_setup=src/control/initmess.c pel_prefix_setup=tests/suite/prefix.c
pel_j_im_order-libpd pel_j_im_order-pdlang: golden/libpd-c/pel_j_im_order.out
	exact $@ $^
	trace $@ $^

EXT_PATH.pel_j_im_parts := descriptors
ORACLE_C.pel_j_im_parts := initmess_setup=src/control/initmess.c
pel_j_im_parts-libpd pel_j_im_parts-pdlang: golden/libpd-c/pel_j_im_parts.out
	exact $@ $^
	trace $@ $^

EXT_PATH.pel_j_ny := descriptors
ORACLE_C.pel_j_ny := nyquist_tilde_setup=src/audio/nyquist~.c pel_prefix_setup=tests/suite/prefix.c
pel_j_ny-libpd pel_j_ny-pdlang: golden/libpd-c/pel_j_ny.out
	exact $@ $^
	trace $@ $^

EXT_PATH.pel_j_refused_sr_out := descriptors
pel_j_refused_sr_out-libpd pel_j_refused_sr_out-pdlang:
	refused $@ $^ 'box inside an abstraction bangs when Pd has read the abstraction'\''s file'

EXT_PATH.pel_j_sr := descriptors
ORACLE_C.pel_j_sr := sr_tilde_setup=src/audio/sr~.c pel_prefix_setup=tests/suite/prefix.c
pel_j_sr-libpd pel_j_sr-pdlang: golden/libpd-c/pel_j_sr.out
	exact $@ $^
	trace $@ $^

EXT_PATH.pel_j_sr_abs := descriptors
ORACLE_C.pel_j_sr_abs := lb_setup=src/aliases/lb.c sr_tilde_setup=src/audio/sr~.c
pel_j_sr_abs-libpd pel_j_sr_abs-pdlang: golden/libpd-c/pel_j_sr_abs.out
	exact $@ $^
	trace $@ $^

EXT_PATH.pel_k_click := descriptors
ORACLE_C.pel_k_click := click_setup=src/control/click.c pel_prefix_setup=tests/suite/prefix.c
pel_k_click-libpd pel_k_click-pdlang: golden/libpd-c/pel_k_click.out
	exact $@ $^
	trace $@ $^

EXT_PATH.pel_k_msg := descriptors
ORACLE_C.pel_k_msg := message_setup=src/control/message.c pel_prefix_setup=tests/suite/prefix.c
pel_k_msg-libpd pel_k_msg-pdlang: golden/libpd-c/pel_k_msg.out
	exact $@ $^
	trace $@ $^

EXT_PATH.pel_k_msg_abs := descriptors
ORACLE_C.pel_k_msg_abs := message_setup=src/control/message.c pel_prefix_setup=tests/suite/prefix.c
pel_k_msg_abs-libpd pel_k_msg_abs-pdlang: golden/libpd-c/pel_k_msg_abs.out
	exact $@ $^
	trace $@ $^

EXT_PATH.pel_k_msg_parts := descriptors
ORACLE_C.pel_k_msg_parts := message_setup=src/control/message.c pel_prefix_setup=tests/suite/prefix.c
pel_k_msg_parts-libpd pel_k_msg_parts-pdlang: golden/libpd-c/pel_k_msg_parts.out
	exact $@ $^
	trace $@ $^

EXT_PATH.pel_k_refused_msg_in := descriptors
pel_k_refused_msg_in-libpd pel_k_refused_msg_in-pdlang:
	refused $@ $^ 'which may send something other than a bang'

EXT_PATH.pel_l_blsaw := descriptors
ORACLE_C.pel_l_blsaw := setup_bl0x2esaw_tilde=src/audio/bl.saw~.c
ORACLE_SHARED.pel_l_blsaw := src/shared/magic.c
# pel_l_blsaw-pdlang-extlib-wasm32: blep.h's pole table, made by bl.saw~'s constructor, calls cexpf and divides float complex numbers (__divsc3), which wasi-libc and compiler-rt round otherwise than glibc and libgcc (15 of 1024 cexpf values and 17 of 32 quotients differ in their last bits): the wasm32 render is at most 7.15e-07 from the native one (147 dB), within 1e-6 a sample.
EXT_LIB.pel_l_blsaw := 1
EXT_LIB_WASM32_TOL.pel_l_blsaw := ch0:max_abs=1e-6 ch1:max_abs=1e-6
pel_l_blsaw-libpd pel_l_blsaw-pdlang: golden/libpd-c/pel_l_blsaw.out
	exact $@ $^
	trace $@ $^

EXT_PATH.pel_l_ce_bang := descriptors
ORACLE_C.pel_l_ce_bang := setup_canvas0x2eedit=src/control/canvas.edit.c pel_prefix_setup=tests/suite/prefix.c
pel_l_ce_bang-libpd pel_l_ce_bang-pdlang: golden/libpd-c/pel_l_ce_bang.out
	exact $@ $^
	trace $@ $^

EXT_PATH.pel_l_ce_load := descriptors
ORACLE_C.pel_l_ce_load := setup_canvas0x2eedit=src/control/canvas.edit.c pel_prefix_setup=tests/suite/prefix.c
pel_l_ce_load-libpd pel_l_ce_load-pdlang: golden/libpd-c/pel_l_ce_load.out
	exact $@ $^
	trace $@ $^

EXT_PATH.pel_l_dcblock_phasor := descriptors
ORACLE_C.pel_l_dcblock_phasor := dcblock_tilde_setup=src/audio/dcblock~.c lop2_tilde_setup=src/audio/lop2~.c
EXT_LIB.pel_l_dcblock_phasor := 1
pel_l_dcblock_phasor-libpd pel_l_dcblock_phasor-pdlang: golden/libpd-c/pel_l_dcblock_phasor.out
	exact $@ $^
	trace $@ $^

EXT_PATH.pel_l_refused_ce_in := descriptors
pel_l_refused_ce_in-libpd pel_l_refused_ce_in-pdlang:
	refused $@ $^ 'only for a bang into it (from'

EXT_PATH.pel_l_refused_var_noname := descriptors
pel_l_refused_var_noname-libpd pel_l_refused_var_noname-pdlang:
	refused $@ $^ 'has no name: pdlang lowers ELSE'\''s'

EXT_PATH.pel_l_refused_var_sel := descriptors
pel_l_refused_var_sel-libpd pel_l_refused_var_sel-pdlang:
	refused $@ $^ 'set 3'

EXT_PATH.pel_l_refused_var_sym := descriptors
pel_l_refused_var_sym-libpd pel_l_refused_var_sym-pdlang:
	refused $@ $^ 'symbol foo'

EXT_PATH.pel_l_sin_white := descriptors
ORACLE_C.pel_l_sin_white := sin_tilde_setup=src/audio/sin~.c white_tilde_setup=src/audio/white~.c
ORACLE_SHARED.pel_l_sin_white := src/shared/random.c src/shared/buffer.c
EXT_LIB.pel_l_sin_white := 1
pel_l_sin_white-libpd pel_l_sin_white-pdlang: golden/libpd-c/pel_l_sin_white.out
	exact $@ $^
	trace $@ $^

EXT_PATH.pel_l_var_n1 := descriptors
ORACLE_C.pel_l_var_n1 := var_setup=src/control/var.c pel_prefix_setup=tests/suite/prefix.c
pel_l_var_n1-libpd pel_l_var_n1-pdlang: golden/libpd-c/pel_l_var_n1.out
	exact $@ $^
	trace $@ $^

EXT_PATH.pel_l_var_n2 := descriptors
ORACLE_C.pel_l_var_n2 := var_setup=src/control/var.c pel_prefix_setup=tests/suite/prefix.c
pel_l_var_n2-libpd pel_l_var_n2-pdlang: golden/libpd-c/pel_l_var_n2.out
	exact $@ $^
	trace $@ $^

EXT_PATH.pel_l_var_n3 := descriptors
ORACLE_C.pel_l_var_n3 := var_setup=src/control/var.c pel_prefix_setup=tests/suite/prefix.c
pel_l_var_n3-libpd pel_l_var_n3-pdlang: golden/libpd-c/pel_l_var_n3.out
	exact $@ $^
	trace $@ $^

EXT_PATH.pel_l_var_value := descriptors
ORACLE_C.pel_l_var_value := var_setup=src/control/var.c pel_prefix_setup=tests/suite/prefix.c
pel_l_var_value-libpd pel_l_var_value-pdlang: golden/libpd-c/pel_l_var_value.out
	exact $@ $^
	trace $@ $^

EXT_PATH.pel_l_vosim_gendyn := descriptors
ORACLE_C.pel_l_vosim_gendyn := gendyn_tilde_setup=src/audio/gendyn~.c vosim_tilde_setup=src/audio/vosim~.c
ORACLE_SHARED.pel_l_vosim_gendyn := src/shared/random.c src/shared/buffer.c src/shared/magic.c
EXT_LIB.pel_l_vosim_gendyn := 1
pel_l_vosim_gendyn-libpd pel_l_vosim_gendyn-pdlang: golden/libpd-c/pel_l_vosim_gendyn.out
	exact $@ $^
	trace $@ $^

EXT_PATH.pel_lim_f := descriptors
ORACLE_C.pel_lim_f := limit_setup=src/control/limit.c
pel_lim_f-libpd pel_lim_f-pdlang: golden/libpd-c/pel_lim_f.out
	exact $@ $^
	trace $@ $^

EXT_PATH.pel_lim_kinds := descriptors
ORACLE_C.pel_lim_kinds := limit_setup=src/control/limit.c
pel_lim_kinds-libpd pel_lim_kinds-pdlang: golden/libpd-c/pel_lim_kinds.out
	exact $@ $^
	trace $@ $^

EXT_PATH.pel_lim_mix := descriptors
ORACLE_C.pel_lim_mix := limit_setup=src/control/limit.c
pel_lim_mix-libpd pel_lim_mix-pdlang: golden/libpd-c/pel_lim_mix.out
	exact $@ $^
	trace $@ $^

EXT_PATH.pel_lim_run := descriptors
ORACLE_C.pel_lim_run := limit_setup=src/control/limit.c
pel_lim_run-libpd pel_lim_run-pdlang: golden/libpd-c/pel_lim_run.out
	exact $@ $^
	trace $@ $^

EXT_PATH.pel_ll_ceil := descriptors
ORACLE_C.pel_ll_ceil := ceil_setup=src/control/ceil.c
pel_ll_ceil-libpd pel_ll_ceil-pdlang: golden/libpd-c/pel_ll_ceil.out
	exact $@ $^
	trace $@ $^

EXT_PATH.pel_ll_delace_2 := descriptors
ORACLE_C.pel_ll_delace_2 := delace_setup=src/control/delace.c
pel_ll_delace_2-libpd pel_ll_delace_2-pdlang: golden/libpd-c/pel_ll_delace_2.out
	exact $@ $^
	trace $@ $^

EXT_PATH.pel_ll_delace_3 := descriptors
ORACLE_C.pel_ll_delace_3 := delace_setup=src/control/delace.c
pel_ll_delace_3-libpd pel_ll_delace_3-pdlang: golden/libpd-c/pel_ll_delace_3.out
	exact $@ $^
	trace $@ $^

EXT_PATH.pel_ll_delace_4 := descriptors
ORACLE_C.pel_ll_delace_4 := delace_setup=src/control/delace.c
pel_ll_delace_4-libpd pel_ll_delace_4-pdlang: golden/libpd-c/pel_ll_delace_4.out
	exact $@ $^
	trace $@ $^

EXT_PATH.pel_ll_fold := descriptors
ORACLE_C.pel_ll_fold := fold_setup=src/control/fold.c
pel_ll_fold-libpd pel_ll_fold-pdlang: golden/libpd-c/pel_ll_fold.out
	exact $@ $^
	trace $@ $^

EXT_PATH.pel_ll_loop_refused_list := descriptors
pel_ll_loop_refused_list-libpd pel_ll_loop_refused_list-pdlang:
	refused $@ $^ 'a list of two or more floats into a C external that sends a list as long as the one it got'

EXT_PATH.pel_ll_op_1 := descriptors
ORACLE_C.pel_ll_op_1 := op_setup=src/control/op.c
pel_ll_op_1-libpd pel_ll_op_1-pdlang: golden/libpd-c/pel_ll_op_1.out
	exact $@ $^
	trace $@ $^

EXT_PATH.pel_ll_op_2_float := descriptors
ORACLE_C.pel_ll_op_2_float := op_setup=src/control/op.c
pel_ll_op_2_float-libpd pel_ll_op_2_float-pdlang: golden/libpd-c/pel_ll_op_2_float.out
	exact $@ $^
	trace $@ $^

EXT_PATH.pel_ll_op_3 := descriptors
ORACLE_C.pel_ll_op_3 := op_setup=src/control/op.c
pel_ll_op_3-libpd pel_ll_op_3-pdlang: golden/libpd-c/pel_ll_op_3.out
	exact $@ $^
	trace $@ $^

EXT_PATH.pel_ll_op_refused_rin := descriptors
pel_ll_op_refused_rin-libpd pel_ll_op_refused_rin-pdlang:
	refused $@ $^ 'a list of two or more floats into a C external whose outlets send lists of a length set by a message into another of its inlets'

EXT_PATH.pel_ll_quantizer_bang := descriptors
ORACLE_C.pel_ll_quantizer_bang := quantizer_setup=src/control/quantizer.c
pel_ll_quantizer_bang-libpd pel_ll_quantizer_bang-pdlang: golden/libpd-c/pel_ll_quantizer_bang.out
	exact $@ $^
	trace $@ $^

EXT_PATH.pel_ll_rescale := descriptors
ORACLE_C.pel_ll_rescale := rescale_setup=src/control/rescale.c
pel_ll_rescale-libpd pel_ll_rescale-pdlang: golden/libpd-c/pel_ll_rescale.out
	exact $@ $^
	trace $@ $^

EXT_PATH.pel_ll_routeall := descriptors
ORACLE_C.pel_ll_routeall := routeall_setup=src/control/routeall.c
pel_ll_routeall-libpd pel_ll_routeall-pdlang: golden/libpd-c/pel_ll_routeall.out
	exact $@ $^
	trace $@ $^

EXT_PATH.pel_ll_sort := descriptors
ORACLE_C.pel_ll_sort := sort_setup=src/control/sort.c
pel_ll_sort-libpd pel_ll_sort-pdlang: golden/libpd-c/pel_ll_sort.out
	exact $@ $^
	trace $@ $^

EXT_PATH.pel_ll_sort_drop := descriptors
ORACLE_C.pel_ll_sort_drop := sort_setup=src/control/sort.c
pel_ll_sort_drop-libpd pel_ll_sort_drop-pdlang: golden/libpd-c/pel_ll_sort_drop.out
	exact $@ $^
	trace-extra $@ $^ '^pdlang: sort outlet 1 emitted a message of an undeclared shape, dropped$$'

EXT_PATH.pel_ll_unmerge_2_0 := descriptors
ORACLE_C.pel_ll_unmerge_2_0 := unmerge_setup=src/control/unmerge.c
pel_ll_unmerge_2_0-libpd pel_ll_unmerge_2_0-pdlang: golden/libpd-c/pel_ll_unmerge_2_0.out
	exact $@ $^
	trace $@ $^

EXT_PATH.pel_ll_unmerge_3 := descriptors
ORACLE_C.pel_ll_unmerge_3 := unmerge_setup=src/control/unmerge.c
pel_ll_unmerge_3-libpd pel_ll_unmerge_3-pdlang: golden/libpd-c/pel_ll_unmerge_3.out
	exact $@ $^
	trace $@ $^

EXT_PATH.pel_ll_unmerge_3_1 := descriptors
ORACLE_C.pel_ll_unmerge_3_1 := unmerge_setup=src/control/unmerge.c
pel_ll_unmerge_3_1-libpd pel_ll_unmerge_3_1-pdlang: golden/libpd-c/pel_ll_unmerge_3_1.out
	exact $@ $^
	trace $@ $^

EXT_PATH.pel_ll_unmerge_4_3 := descriptors
ORACLE_C.pel_ll_unmerge_4_3 := unmerge_setup=src/control/unmerge.c
pel_ll_unmerge_4_3-libpd pel_ll_unmerge_4_3-pdlang: golden/libpd-c/pel_ll_unmerge_4_3.out
	exact $@ $^
	trace $@ $^

EXT_PATH.pel_ll_unmerge_bare := descriptors
ORACLE_C.pel_ll_unmerge_bare := unmerge_setup=src/control/unmerge.c
pel_ll_unmerge_bare-libpd pel_ll_unmerge_bare-pdlang: golden/libpd-c/pel_ll_unmerge_bare.out
	exact $@ $^
	trace $@ $^

EXT_PATH.pel_ll_unmerge_refused_rin := descriptors
pel_ll_unmerge_refused_rin-libpd pel_ll_unmerge_refused_rin-pdlang:
	refused $@ $^ 'a list of two or more floats into a C external whose outlets send lists of a length set by a message into another of its inlets'

EXT_PATH.pel_lr_deact := descriptors
ORACLE_C.pel_lr_deact := receiver_setup=src/control/receiver.c sender_setup=src/control/sender.c pel_prefix_setup=tests/suite/prefix.c
pel_lr_deact-libpd pel_lr_deact-pdlang: golden/libpd-c/pel_lr_deact.out
	exact $@ $^
	trace $@ $^

EXT_PATH.pel_lr_empty := descriptors
ORACLE_C.pel_lr_empty := receiver_setup=src/control/receiver.c sender_setup=src/control/sender.c pel_prefix_setup=tests/suite/prefix.c
pel_lr_empty-libpd pel_lr_empty-pdlang: golden/libpd-c/pel_lr_empty.out
	exact $@ $^
	trace $@ $^

EXT_PATH.pel_lr_forget := descriptors
ORACLE_C.pel_lr_forget := receiver_setup=src/control/receiver.c sender_setup=src/control/sender.c pel_prefix_setup=tests/suite/prefix.c
pel_lr_forget-libpd pel_lr_forget-pdlang: golden/libpd-c/pel_lr_forget.out
	exact $@ $^
	trace $@ $^

EXT_PATH.pel_lr_learn := descriptors
ORACLE_C.pel_lr_learn := receiver_setup=src/control/receiver.c sender_setup=src/control/sender.c pel_prefix_setup=tests/suite/prefix.c
pel_lr_learn-libpd pel_lr_learn-pdlang: golden/libpd-c/pel_lr_learn.out
	exact $@ $^
	trace $@ $^

EXT_PATH.pel_lr_local := descriptors
ORACLE_C.pel_lr_local := receiver_setup=src/control/receiver.c sender_setup=src/control/sender.c pel_prefix_setup=tests/suite/prefix.c
pel_lr_local-libpd pel_lr_local-pdlang: golden/libpd-c/pel_lr_local.out
	exact $@ $^
	trace $@ $^

EXT_PATH.pel_lr_nameless := descriptors
ORACLE_C.pel_lr_nameless := receiver_setup=src/control/receiver.c sender_setup=src/control/sender.c pel_prefix_setup=tests/suite/prefix.c
pel_lr_nameless-libpd pel_lr_nameless-pdlang: golden/libpd-c/pel_lr_nameless.out
	exact $@ $^
	trace $@ $^

EXT_PATH.pel_lr_nosender := descriptors
ORACLE_C.pel_lr_nosender := receiver_setup=src/control/receiver.c pel_prefix_setup=tests/suite/prefix.c
pel_lr_nosender-libpd pel_lr_nosender-pdlang: golden/libpd-c/pel_lr_nosender.out
	exact $@ $^
	trace $@ $^

EXT_PATH.pel_lr_refused_knob := descriptors
pel_lr_refused_knob-libpd pel_lr_refused_knob-pdlang:
	refused $@ $^ 'in a patch holding a `knob`'

EXT_PATH.pel_lr_refused_ping := descriptors
pel_lr_refused_ping-libpd pel_lr_refused_ping-pdlang:
	refused $@ $^ 'while a ping to the link name is delivered'

EXT_PATH.pel_lr_refused_relearn := descriptors
pel_lr_refused_relearn-libpd pel_lr_refused_relearn-pdlang:
	refused $@ $^ 'does not show it out of learn mode'

EXT_PATH.pel_lr_refused_two := descriptors
pel_lr_refused_two-libpd pel_lr_refused_two-pdlang:
	refused $@ $^ 'as another `receiver` of the patch does'

EXT_PATH.pel_lsp_1 := descriptors
ORACLE_C.pel_lsp_1 := listspread_setup=src/control/listspread.c
pel_lsp_1-libpd pel_lsp_1-pdlang: golden/libpd-c/pel_lsp_1.out
	exact $@ $^
	trace $@ $^

EXT_PATH.pel_lsp_a := descriptors
ORACLE_C.pel_lsp_a := listspread_setup=src/control/listspread.c
EXT_LIB.pel_lsp_a := 1
pel_lsp_a-libpd pel_lsp_a-pdlang: golden/libpd-c/pel_lsp_a.out
	exact $@ $^
	trace $@ $^

EXT_PATH.pel_lsp_bad := descriptors
ORACLE_C.pel_lsp_bad := listspread_setup=src/control/listspread.c
pel_lsp_bad-libpd pel_lsp_bad-pdlang: golden/libpd-c/pel_lsp_bad.out
	exact $@ $^
	trace $@ $^

EXT_PATH.pel_lsp_d := descriptors
ORACLE_C.pel_lsp_d := listspread_setup=src/control/listspread.c
pel_lsp_d-libpd pel_lsp_d-pdlang: golden/libpd-c/pel_lsp_d.out
	exact $@ $^
	trace $@ $^

EXT_PATH.pel_lsp_one := descriptors
ORACLE_C.pel_lsp_one := listspread_setup=src/control/listspread.c
pel_lsp_one-libpd pel_lsp_one-pdlang: golden/libpd-c/pel_lsp_one.out
	exact $@ $^
	trace $@ $^

EXT_PATH.pel_lsp_run := descriptors
ORACLE_C.pel_lsp_run := listspread_setup=src/control/listspread.c
pel_lsp_run-libpd pel_lsp_run-pdlang: golden/libpd-c/pel_lsp_run.out
	exact $@ $^
	trace $@ $^

EXT_PATH.pel_lsp_sym := descriptors
ORACLE_C.pel_lsp_sym := listspread_setup=src/control/listspread.c
EXT_LIB.pel_lsp_sym := 1
pel_lsp_sym-libpd pel_lsp_sym-pdlang: golden/libpd-c/pel_lsp_sym.out
	exact $@ $^
	trace $@ $^

EXT_PATH.pel_lsp_word := descriptors
ORACLE_C.pel_lsp_word := listspread_setup=src/control/listspread.c
pel_lsp_word-libpd pel_lsp_word-pdlang: golden/libpd-c/pel_lsp_word.out
	exact $@ $^
	trace $@ $^

EXT_PATH.pel_m_ffdelay_freeze_clear := descriptors
ORACLE_C.pel_m_ffdelay_freeze_clear := ffdelay_tilde_setup=src/audio/ffdelay~.c
ORACLE_SHARED.pel_m_ffdelay_freeze_clear := src/shared/buffer.c src/shared/magic.c
pel_m_ffdelay_freeze_clear-libpd pel_m_ffdelay_freeze_clear-pdlang: golden/libpd-c/pel_m_ffdelay_freeze_clear.out
	exact $@ $^
	trace $@ $^

EXT_PATH.pel_m_ffdelay_size_time := descriptors
ORACLE_C.pel_m_ffdelay_size_time := ffdelay_tilde_setup=src/audio/ffdelay~.c
ORACLE_SHARED.pel_m_ffdelay_size_time := src/shared/buffer.c src/shared/magic.c
pel_m_ffdelay_size_time-libpd pel_m_ffdelay_size_time-pdlang: golden/libpd-c/pel_m_ffdelay_size_time.out
	exact $@ $^
	trace $@ $^

EXT_PATH.pel_m_ffdelay_time_metro := descriptors
ORACLE_C.pel_m_ffdelay_time_metro := ffdelay_tilde_setup=src/audio/ffdelay~.c
ORACLE_SHARED.pel_m_ffdelay_time_metro := src/shared/buffer.c src/shared/magic.c
pel_m_ffdelay_time_metro-libpd pel_m_ffdelay_time_metro-pdlang: golden/libpd-c/pel_m_ffdelay_time_metro.out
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

EXT_PATH.pel_m_pm2_free := descriptors
ORACLE_C.pel_m_pm2_free := pm2_tilde_setup=src/audio/pm2~.c
ORACLE_SHARED.pel_m_pm2_free := src/shared/buffer.c
pel_m_pm2_free-libpd pel_m_pm2_free-pdlang: golden/libpd-c/pel_m_pm2_free.out
	exact $@ $^
	trace $@ $^

EXT_PATH.pel_m_pm4_free := descriptors
ORACLE_C.pel_m_pm4_free := pm4_tilde_setup=src/audio/pm4~.c
ORACLE_SHARED.pel_m_pm4_free := src/shared/buffer.c
pel_m_pm4_free-libpd pel_m_pm4_free-pdlang: golden/libpd-c/pel_m_pm4_free.out
	exact $@ $^
	trace $@ $^

EXT_PATH.pel_m_pm6_free := descriptors
ORACLE_C.pel_m_pm6_free := pm6_tilde_setup=src/audio/pm6~.c
ORACLE_SHARED.pel_m_pm6_free := src/shared/buffer.c
pel_m_pm6_free-libpd pel_m_pm6_free-pdlang: golden/libpd-c/pel_m_pm6_free.out
	exact $@ $^
	trace $@ $^

EXT_PATH.pel_m_pm6_pan6 := descriptors
ORACLE_C.pel_m_pm6_pan6 := pm6_tilde_setup=src/audio/pm6~.c
ORACLE_SHARED.pel_m_pm6_pan6 := src/shared/buffer.c
pel_m_pm6_pan6-libpd pel_m_pm6_pan6-pdlang: golden/libpd-c/pel_m_pm6_pan6.out
	exact $@ $^
	trace $@ $^

EXT_PATH.pel_m_pm6_wired := descriptors
ORACLE_C.pel_m_pm6_wired := pm6_tilde_setup=src/audio/pm6~.c
ORACLE_SHARED.pel_m_pm6_wired := src/shared/buffer.c
pel_m_pm6_wired-libpd pel_m_pm6_wired-pdlang: golden/libpd-c/pel_m_pm6_wired.out
	exact $@ $^
	trace $@ $^

EXT_PATH.pel_m_saw_sync_metro := descriptors
ORACLE_C.pel_m_saw_sync_metro := saw_tilde_setup=src/audio/saw~.c
ORACLE_SHARED.pel_m_saw_sync_metro := src/shared/magic.c
pel_m_saw_sync_metro-libpd pel_m_saw_sync_metro-pdlang: golden/libpd-c/pel_m_saw_sync_metro.out
	exact $@ $^
	trace $@ $^

EXT_PATH.pel_m_sine_sync_float := descriptors
ORACLE_C.pel_m_sine_sync_float := sine_tilde_setup=src/audio/sine~.c
ORACLE_SHARED.pel_m_sine_sync_float := src/shared/buffer.c src/shared/magic.c
pel_m_sine_sync_float-libpd pel_m_sine_sync_float-pdlang: golden/libpd-c/pel_m_sine_sync_float.out
	exact $@ $^
	trace $@ $^

EXT_PATH.pel_m_sine_sync_metro := descriptors
ORACLE_C.pel_m_sine_sync_metro := sine_tilde_setup=src/audio/sine~.c
ORACLE_SHARED.pel_m_sine_sync_metro := src/shared/buffer.c src/shared/magic.c
pel_m_sine_sync_metro-libpd pel_m_sine_sync_metro-pdlang: golden/libpd-c/pel_m_sine_sync_metro.out
	exact $@ $^
	trace $@ $^

EXT_PATH.pel_m_xfade_ctor_float := descriptors
ORACLE_C.pel_m_xfade_ctor_float := xfade_tilde_setup=src/audio/xfade~.c
ORACLE_SHARED.pel_m_xfade_ctor_float := src/shared/buffer.c
pel_m_xfade_ctor_float-libpd pel_m_xfade_ctor_float-pdlang: golden/libpd-c/pel_m_xfade_ctor_float.out
	exact $@ $^
	trace $@ $^

EXT_PATH.pel_m_xfade_ctor_metro := descriptors
ORACLE_C.pel_m_xfade_ctor_metro := xfade_tilde_setup=src/audio/xfade~.c
ORACLE_SHARED.pel_m_xfade_ctor_metro := src/shared/buffer.c
pel_m_xfade_ctor_metro-libpd pel_m_xfade_ctor_metro-pdlang: golden/libpd-c/pel_m_xfade_ctor_metro.out
	exact $@ $^
	trace $@ $^

EXT_PATH.pel_mf_ceil := descriptors
ORACLE_C.pel_mf_ceil := ceil_setup=src/control/ceil.c
pel_mf_ceil-libpd pel_mf_ceil-pdlang: golden/libpd-c/pel_mf_ceil.out
	exact $@ $^
	trace $@ $^

EXT_PATH.pel_mf_refused_del := descriptors
pel_mf_refused_del-libpd pel_mf_refused_del-pdlang:
	refused $@ $^ 'this C external'\''s outlet reaches a statement enqueuing a message'

EXT_PATH.pel_mf_rescale := descriptors
ORACLE_C.pel_mf_rescale := rescale_setup=src/control/rescale.c
pel_mf_rescale-libpd pel_mf_rescale-pdlang: golden/libpd-c/pel_mf_rescale.out
	exact $@ $^
	trace $@ $^

EXT_PATH.pel_mi_fm := descriptors
ORACLE_C.pel_mi_fm := fm_tilde_setup=src/audio/fm~.c
ORACLE_SHARED.pel_mi_fm := src/shared/buffer.c
pel_mi_fm-libpd pel_mi_fm-pdlang: golden/libpd-c/pel_mi_fm.out
	exact $@ $^
	trace $@ $^

EXT_PATH.pel_mi_pm := descriptors
ORACLE_C.pel_mi_pm := pm_tilde_setup=src/audio/pm~.c
ORACLE_SHARED.pel_mi_pm := src/shared/buffer.c
pel_mi_pm-libpd pel_mi_pm-pdlang: golden/libpd-c/pel_mi_pm.out
	exact $@ $^
	trace $@ $^

EXT_PATH.pel_mi_xmod := descriptors
ORACLE_C.pel_mi_xmod := xmod_tilde_setup=src/audio/xmod~.c sine_tilde_setup=src/audio/sine~.c
ORACLE_SHARED.pel_mi_xmod := src/shared/buffer.c src/shared/magic.c
pel_mi_xmod-libpd pel_mi_xmod-pdlang: golden/libpd-c/pel_mi_xmod.out
	exact $@ $^
	trace $@ $^

EXT_PATH.pel_n_d0 := descriptors
ORACLE_C.pel_n_d0 := receiver_setup=src/control/receiver.c sender_setup=src/control/sender.c pel_prefix_setup=tests/suite/prefix.c
pel_n_d0-libpd pel_n_d0-pdlang: golden/libpd-c/pel_n_d0.out
	exact $@ $^
	trace $@ $^

EXT_PATH.pel_n_depth := descriptors
ORACLE_C.pel_n_depth := receiver_setup=src/control/receiver.c sender_setup=src/control/sender.c pel_prefix_setup=tests/suite/prefix.c
pel_n_depth-libpd pel_n_depth-pdlang: golden/libpd-c/pel_n_depth.out
	exact $@ $^
	trace $@ $^

EXT_PATH.pel_n_local := descriptors
ORACLE_C.pel_n_local := receiver_setup=src/control/receiver.c sender_setup=src/control/sender.c pel_prefix_setup=tests/suite/prefix.c
pel_n_local-libpd pel_n_local-pdlang: golden/libpd-c/pel_n_local.out
	exact $@ $^
	trace $@ $^

EXT_PATH.pel_n_none := descriptors
ORACLE_C.pel_n_none := receiver_setup=src/control/receiver.c sender_setup=src/control/sender.c pel_prefix_setup=tests/suite/prefix.c
pel_n_none-libpd pel_n_none-pdlang: golden/libpd-c/pel_n_none.out
	exact $@ $^
	trace $@ $^

EXT_PATH.pel_n_refused_sin1 := descriptors
pel_n_refused_sin1-libpd pel_n_refused_sin1-pdlang:
	refused $@ $^ 'only with nothing wired into its name inlets'

EXT_PATH.pel_n_refused_sin2 := descriptors
pel_n_refused_sin2-libpd pel_n_refused_sin2-pdlang:
	refused $@ $^ 'gets messages into its inlet 2 from'

EXT_PATH.pel_n_rin := descriptors
ORACLE_C.pel_n_rin := receiver_setup=src/control/receiver.c pel_prefix_setup=tests/suite/prefix.c
pel_n_rin-libpd pel_n_rin-pdlang: golden/libpd-c/pel_n_rin.out
	exact $@ $^
	trace $@ $^

EXT_PATH.pel_n_two := descriptors
ORACLE_C.pel_n_two := receiver_setup=src/control/receiver.c sender_setup=src/control/sender.c pel_prefix_setup=tests/suite/prefix.c
pel_n_two-libpd pel_n_two-pdlang: golden/libpd-c/pel_n_two.out
	exact $@ $^
	trace $@ $^

EXT_PATH.pel_o_abs := descriptors
ORACLE_C.pel_o_abs := dollsym_setup=src/control/dollsym.c pel_prefix_setup=tests/suite/prefix.c
pel_o_abs-libpd pel_o_abs-pdlang: golden/libpd-c/pel_o_abs.out
	exact $@ $^
	trace $@ $^

EXT_PATH.pel_o_refused_name := descriptors
pel_o_refused_name-libpd pel_o_refused_name-pdlang:
	refused $@ $^ 'which is not one plain symbol'

EXT_PATH.pel_o_refused_open := descriptors
pel_o_refused_open-libpd pel_o_refused_open-pdlang:
	refused $@ $^ '(an id from an open set)'

EXT_PATH.pel_o_root := descriptors
ORACLE_C.pel_o_root := dollsym_setup=src/control/dollsym.c pel_prefix_setup=tests/suite/prefix.c
pel_o_root-libpd pel_o_root-pdlang: golden/libpd-c/pel_o_root.out
	exact $@ $^
	trace $@ $^

EXT_PATH.pel_o_sel := descriptors
ORACLE_C.pel_o_sel := dollsym_setup=src/control/dollsym.c pel_prefix_setup=tests/suite/prefix.c
pel_o_sel-libpd pel_o_sel-pdlang: golden/libpd-c/pel_o_sel.out
	exact $@ $^
	trace $@ $^

EXT_PATH.pel_o_static := descriptors
ORACLE_C.pel_o_static := dollsym_setup=src/control/dollsym.c pel_prefix_setup=tests/suite/prefix.c
pel_o_static-libpd pel_o_static-pdlang: golden/libpd-c/pel_o_static.out
	exact $@ $^
	trace $@ $^

EXT_PATH.pel_p_ceil := descriptors
ORACLE_C.pel_p_ceil := ceil_tilde_setup=src/audio/ceil~.c pel_prefix_setup=tests/suite/prefix.c
pel_p_ceil-libpd pel_p_ceil-pdlang: golden/libpd-c/pel_p_ceil.out
	exact $@ $^
	trace $@ $^

EXT_PATH.pel_p_order := descriptors
ORACLE_C.pel_p_order := order_setup=src/control/order.c pel_prefix_setup=tests/suite/prefix.c
pel_p_order-libpd pel_p_order-pdlang: golden/libpd-c/pel_p_order.out
	exact $@ $^
	trace $@ $^

EXT_PATH.pel_pf_adsr_ctl := descriptors
ORACLE_C.pel_pf_adsr_ctl := adsr_tilde_setup=src/audio/adsr~.c
pel_pf_adsr_ctl-libpd pel_pf_adsr_ctl-pdlang: golden/libpd-c/pel_pf_adsr_ctl.out
	exact $@ $^
	trace $@ $^

EXT_PATH.pel_pf_adsr_sig := descriptors
ORACLE_C.pel_pf_adsr_sig := adsr_tilde_setup=src/audio/adsr~.c
pel_pf_adsr_sig-libpd pel_pf_adsr_sig-pdlang: golden/libpd-c/pel_pf_adsr_sig.out
	exact $@ $^
	trace $@ $^

EXT_PATH.pel_pf_asr := descriptors
ORACLE_C.pel_pf_asr := asr_tilde_setup=src/audio/asr~.c
pel_pf_asr-libpd pel_pf_asr-pdlang: golden/libpd-c/pel_pf_asr.out
	exact $@ $^
	trace $@ $^

EXT_PATH.pel_pf_refused_osc := descriptors
pel_pf_refused_osc-libpd pel_pf_refused_osc-pdlang:
	refused $@ $^ 'sends from its perform routine reaches a box other than a print'

EXT_PATH.pel_pf_susloop := descriptors
ORACLE_C.pel_pf_susloop := susloop_tilde_setup=src/audio/susloop~.c
pel_pf_susloop-libpd pel_pf_susloop-pdlang: golden/libpd-c/pel_pf_susloop.out
	exact $@ $^
	trace $@ $^

EXT_PATH.pel_q_abs := descriptors
ORACLE_C.pel_q_abs := format_setup=src/control/format.c pel_prefix_setup=tests/suite/prefix.c
pel_q_abs-libpd pel_q_abs-pdlang: golden/libpd-c/pel_q_abs.out
	exact $@ $^
	trace $@ $^

EXT_PATH.pel_q_bare := descriptors
ORACLE_C.pel_q_bare := format_setup=src/control/format.c
pel_q_bare-libpd pel_q_bare-pdlang: golden/libpd-c/pel_q_bare.out
	exact $@ $^
	trace $@ $^

EXT_PATH.pel_q_refused_float := descriptors
pel_q_refused_float-libpd pel_q_refused_float-pdlang:
	refused $@ $^ 'or float slot (`%f %e %g`)'

EXT_PATH.pel_q_refused_open := descriptors
pel_q_refused_open-libpd pel_q_refused_open-pdlang:
	refused $@ $^ 'may be unbounded, NaN or past its slot'\''s range'

EXT_PATH.pel_q_refused_sym := descriptors
pel_q_refused_sym-libpd pel_q_refused_sym-pdlang:
	refused $@ $^ 'number slot (it posts'

EXT_PATH.pel_q_refused_type := descriptors
pel_q_refused_type-libpd pel_q_refused_type-pdlang:
	refused $@ $^ 'slot of `%c`, `%a` / `%A` or an `L` modifier'

EXT_PATH.pel_q_root := descriptors
ORACLE_C.pel_q_root := format_setup=src/control/format.c pel_prefix_setup=tests/suite/prefix.c
pel_q_root-libpd pel_q_root-pdlang: golden/libpd-c/pel_q_root.out
	exact $@ $^
	trace $@ $^

EXT_PATH.pel_q_sel := descriptors
ORACLE_C.pel_q_sel := format_setup=src/control/format.c pel_prefix_setup=tests/suite/prefix.c
pel_q_sel-libpd pel_q_sel-pdlang: golden/libpd-c/pel_q_sel.out
	exact $@ $^
	trace $@ $^

EXT_PATH.pel_r_bang := descriptors
ORACLE_C.pel_r_bang := receiver_setup=src/control/receiver.c pel_prefix_setup=tests/suite/prefix.c
pel_r_bang-libpd pel_r_bang-pdlang: golden/libpd-c/pel_r_bang.out
	exact $@ $^
	trace $@ $^

EXT_PATH.pel_r_clear := descriptors
ORACLE_C.pel_r_clear := receiver_setup=src/control/receiver.c pel_prefix_setup=tests/suite/prefix.c
pel_r_clear-libpd pel_r_clear-pdlang: golden/libpd-c/pel_r_clear.out
	exact $@ $^
	trace $@ $^

EXT_PATH.pel_r_list := descriptors
ORACLE_C.pel_r_list := receiver_setup=src/control/receiver.c pel_prefix_setup=tests/suite/prefix.c
pel_r_list-libpd pel_r_list-pdlang: golden/libpd-c/pel_r_list.out
	exact $@ $^
	trace $@ $^

EXT_PATH.pel_r_local := descriptors
ORACLE_C.pel_r_local := receiver_setup=src/control/receiver.c sender_setup=src/control/sender.c pel_prefix_setup=tests/suite/prefix.c
pel_r_local-libpd pel_r_local-pdlang: golden/libpd-c/pel_r_local.out
	exact $@ $^
	trace $@ $^

EXT_PATH.pel_r_rt := descriptors
ORACLE_C.pel_r_rt := receiver_setup=src/control/receiver.c pel_prefix_setup=tests/suite/prefix.c
pel_r_rt-libpd pel_r_rt-pdlang: golden/libpd-c/pel_r_rt.out
	exact $@ $^
	trace $@ $^

EXT_PATH.pel_r_sym := descriptors
ORACLE_C.pel_r_sym := receiver_setup=src/control/receiver.c pel_prefix_setup=tests/suite/prefix.c
pel_r_sym-libpd pel_r_sym-pdlang: golden/libpd-c/pel_r_sym.out
	exact $@ $^
	trace $@ $^

EXT_PATH.pel_r_twice := descriptors
ORACLE_C.pel_r_twice := receiver_setup=src/control/receiver.c pel_prefix_setup=tests/suite/prefix.c
pel_r_twice-libpd pel_r_twice-pdlang: golden/libpd-c/pel_r_twice.out
	exact $@ $^
	trace $@ $^

EXT_PATH.pel_r_two := descriptors
ORACLE_C.pel_r_two := receiver_setup=src/control/receiver.c pel_prefix_setup=tests/suite/prefix.c
pel_r_two-libpd pel_r_two-pdlang: golden/libpd-c/pel_r_two.out
	exact $@ $^
	trace $@ $^

EXT_PATH.pel_rh_zero_sum := descriptors
ORACLE_C.pel_rh_zero_sum := setup_rand0x2ehist=src/control/rand.hist.c
ORACLE_SHARED.pel_rh_zero_sum := src/shared/random.c
pel_rh_zero_sum-libpd pel_rh_zero_sum-pdlang: golden/libpd-c/pel_rh_zero_sum.out
	exact $@ $^
	trace $@ $^

EXT_PATH.pel_rl_bang := descriptors
ORACLE_C.pel_rl_bang := receiver_setup=src/control/receiver.c pel_prefix_setup=tests/suite/prefix.c
pel_rl_bang-libpd pel_rl_bang-pdlang: golden/libpd-c/pel_rl_bang.out
	exact $@ $^
	trace $@ $^

EXT_PATH.pel_rl_clear := descriptors
ORACLE_C.pel_rl_clear := receiver_setup=src/control/receiver.c pel_prefix_setup=tests/suite/prefix.c
pel_rl_clear-libpd pel_rl_clear-pdlang: golden/libpd-c/pel_rl_clear.out
	exact $@ $^
	trace $@ $^

EXT_PATH.pel_rl_list1 := descriptors
ORACLE_C.pel_rl_list1 := receiver_setup=src/control/receiver.c pel_prefix_setup=tests/suite/prefix.c
pel_rl_list1-libpd pel_rl_list1-pdlang: golden/libpd-c/pel_rl_list1.out
	exact $@ $^
	trace $@ $^

EXT_PATH.pel_rl_list2 := descriptors
ORACLE_C.pel_rl_list2 := receiver_setup=src/control/receiver.c pel_prefix_setup=tests/suite/prefix.c
pel_rl_list2-libpd pel_rl_list2-pdlang: golden/libpd-c/pel_rl_list2.out
	exact $@ $^
	trace $@ $^

EXT_PATH.pel_rl_refused_empty := descriptors
pel_rl_refused_empty-libpd pel_rl_refused_empty-pdlang:
	refused $@ $^ 'posts `[receiver]: invalid symbol name`'

EXT_PATH.pel_rl_refused_float := descriptors
pel_rl_refused_float-libpd pel_rl_refused_float-pdlang:
	refused $@ $^ 'posts `[receiver]: can'\''t take float as a name argument`'

EXT_PATH.pel_rl_refused_long := descriptors
pel_rl_refused_long-libpd pel_rl_refused_long-pdlang:
	refused $@ $^ 'posts `[receiver]: too many name arguments`'

EXT_PATH.pel_rl_twice := descriptors
ORACLE_C.pel_rl_twice := receiver_setup=src/control/receiver.c pel_prefix_setup=tests/suite/prefix.c
pel_rl_twice-libpd pel_rl_twice-pdlang: golden/libpd-c/pel_rl_twice.out
	exact $@ $^
	trace $@ $^

EXT_PATH.pel_rmp_clip := descriptors
ORACLE_C.pel_rmp_clip := ramp_tilde_setup=src/audio/ramp~.c
pel_rmp_clip-libpd pel_rmp_clip-pdlang: golden/libpd-c/pel_rmp_clip.out
	exact $@ $^
	trace $@ $^

EXT_PATH.pel_rmp_loop := descriptors
ORACLE_C.pel_rmp_loop := ramp_tilde_setup=src/audio/ramp~.c
pel_rmp_loop-libpd pel_rmp_loop-pdlang: golden/libpd-c/pel_rmp_loop.out
	exact $@ $^
	trace $@ $^

EXT_PATH.pel_rmp_reset := descriptors
ORACLE_C.pel_rmp_reset := ramp_tilde_setup=src/audio/ramp~.c
pel_rmp_reset-libpd pel_rmp_reset-pdlang: golden/libpd-c/pel_rmp_reset.out
	exact $@ $^
	trace $@ $^

EXT_PATH.pel_rmp_sig := descriptors
ORACLE_C.pel_rmp_sig := ramp_tilde_setup=src/audio/ramp~.c
pel_rmp_sig-libpd pel_rmp_sig-pdlang: golden/libpd-c/pel_rmp_sig.out
	exact $@ $^
	trace $@ $^

EXT_PATH.pel_rob_f := descriptors
ORACLE_C.pel_rob_f := robin_setup=src/control/robin.c
pel_rob_f-libpd pel_rob_f-pdlang: golden/libpd-c/pel_rob_f.out
	exact $@ $^
	trace $@ $^

EXT_PATH.pel_rob_mix := descriptors
ORACLE_C.pel_rob_mix := robin_setup=src/control/robin.c
EXT_LIB.pel_rob_mix := 1
pel_rob_mix-libpd pel_rob_mix-pdlang: golden/libpd-c/pel_rob_mix.out
	exact $@ $^
	trace $@ $^

EXT_PATH.pel_rob_names := descriptors
ORACLE_C.pel_rob_names := robin_setup=src/control/robin.c
pel_rob_names-libpd pel_rob_names-pdlang: golden/libpd-c/pel_rob_names.out
	exact $@ $^
	trace $@ $^

EXT_PATH.pel_rob_one := descriptors
ORACLE_C.pel_rob_one := robin_setup=src/control/robin.c
pel_rob_one-libpd pel_rob_one-pdlang: golden/libpd-c/pel_rob_one.out
	exact $@ $^
	trace $@ $^

EXT_PATH.pel_rob_refused_runsym := descriptors
pel_rob_refused_runsym-libpd pel_rob_refused_runsym-pdlang:
	refused $@ $^ 'into this object is not lowered by the run-time queue'

EXT_PATH.pel_rob_set := descriptors
ORACLE_C.pel_rob_set := robin_setup=src/control/robin.c
pel_rob_set-libpd pel_rob_set-pdlang: golden/libpd-c/pel_rob_set.out
	exact $@ $^
	trace $@ $^

EXT_PATH.pel_rob_six := descriptors
ORACLE_C.pel_rob_six := robin_setup=src/control/robin.c
pel_rob_six-libpd pel_rob_six-pdlang: golden/libpd-c/pel_rob_six.out
	exact $@ $^
	trace $@ $^

EXT_PATH.pel_rob_type := descriptors
ORACLE_C.pel_rob_type := robin_setup=src/control/robin.c
pel_rob_type-libpd pel_rob_type-pdlang: golden/libpd-c/pel_rob_type.out
	exact $@ $^
	trace $@ $^

EXT_PATH.pel_rou_f := descriptors
ORACLE_C.pel_rou_f := router_setup=src/control/router.c
pel_rou_f-libpd pel_rou_f-pdlang: golden/libpd-c/pel_rou_f.out
	exact $@ $^
	trace $@ $^

EXT_PATH.pel_rou_mix := descriptors
ORACLE_C.pel_rou_mix := router_setup=src/control/router.c
pel_rou_mix-libpd pel_rou_mix-pdlang: golden/libpd-c/pel_rou_mix.out
	exact $@ $^
	trace $@ $^

EXT_PATH.pel_rou_off := descriptors
ORACLE_C.pel_rou_off := router_setup=src/control/router.c
pel_rou_off-libpd pel_rou_off-pdlang: golden/libpd-c/pel_rou_off.out
	exact $@ $^
	trace $@ $^

EXT_PATH.pel_rou_one := descriptors
ORACLE_C.pel_rou_one := router_setup=src/control/router.c
pel_rou_one-libpd pel_rou_one-pdlang: golden/libpd-c/pel_rou_one.out
	exact $@ $^
	trace $@ $^

EXT_PATH.pel_rou_six := descriptors
ORACLE_C.pel_rou_six := router_setup=src/control/router.c
pel_rou_six-libpd pel_rou_six-pdlang: golden/libpd-c/pel_rou_six.out
	exact $@ $^
	trace $@ $^

EXT_PATH.pel_rs_load := descriptors
ORACLE_C.pel_rs_load := receiver_setup=src/control/receiver.c pel_prefix_setup=tests/suite/prefix.c
pel_rs_load-libpd pel_rs_load-pdlang: golden/libpd-c/pel_rs_load.out
	exact $@ $^
	trace $@ $^

EXT_PATH.pel_rs_loadfirst := descriptors
ORACLE_C.pel_rs_loadfirst := receiver_setup=src/control/receiver.c pel_prefix_setup=tests/suite/prefix.c
pel_rs_loadfirst-libpd pel_rs_loadfirst-pdlang: golden/libpd-c/pel_rs_loadfirst.out
	exact $@ $^
	trace $@ $^

EXT_PATH.pel_rs_refused_cap := descriptors
pel_rs_refused_cap-libpd pel_rs_refused_cap-pdlang:
	refused $@ $^ 'is one of more than 8 `receiver` name slots linked through names'

EXT_PATH.pel_rs_refused_value := descriptors
pel_rs_refused_value-libpd pel_rs_refused_value-pdlang:
	refused $@ $^ 'to a name that a nameless `value` takes at load'

EXT_PATH.pel_rs_two := descriptors
ORACLE_C.pel_rs_two := receiver_setup=src/control/receiver.c pel_prefix_setup=tests/suite/prefix.c
pel_rs_two-libpd pel_rs_two-pdlang: golden/libpd-c/pel_rs_two.out
	exact $@ $^
	trace $@ $^

EXT_PATH.pel_rta_chain := descriptors
ORACLE_C.pel_rta_chain := routeall_setup=src/control/routeall.c changed_setup=src/control/changed.c
pel_rta_chain-libpd pel_rta_chain-pdlang: golden/libpd-c/pel_rta_chain.out
	exact $@ $^
	trace $@ $^

EXT_PATH.pel_rta_index := descriptors
ORACLE_C.pel_rta_index := routeall_setup=src/control/routeall.c
pel_rta_index-libpd pel_rta_index-pdlang: golden/libpd-c/pel_rta_index.out
	exact $@ $^
	trace $@ $^

EXT_PATH.pel_rta_mix := descriptors
ORACLE_C.pel_rta_mix := routeall_setup=src/control/routeall.c
EXT_LIB.pel_rta_mix := 1
pel_rta_mix-libpd pel_rta_mix-pdlang: golden/libpd-c/pel_rta_mix.out
	exact $@ $^
	trace $@ $^

EXT_PATH.pel_rta_one := descriptors
ORACLE_C.pel_rta_one := routeall_setup=src/control/routeall.c
pel_rta_one-libpd pel_rta_one-pdlang: golden/libpd-c/pel_rta_one.out
	exact $@ $^
	trace $@ $^

EXT_PATH.pel_rta_refused_runsym := descriptors
pel_rta_refused_runsym-libpd pel_rta_refused_runsym-pdlang:
	refused $@ $^ 'into this object is not lowered by the run-time queue'

EXT_PATH.pel_rta_run := descriptors
ORACLE_C.pel_rta_run := routeall_setup=src/control/routeall.c
pel_rta_run-libpd pel_rta_run-pdlang: golden/libpd-c/pel_rta_run.out
	exact $@ $^
	trace $@ $^

EXT_PATH.pel_rta_types := descriptors
ORACLE_C.pel_rta_types := routeall_setup=src/control/routeall.c
pel_rta_types-libpd pel_rta_types-pdlang: golden/libpd-c/pel_rta_types.out
	exact $@ $^
	trace $@ $^

EXT_PATH.pel_s2a_empty := descriptors
ORACLE_C.pel_s2a_empty := symbol2any_setup=src/control/symbol2any.c
pel_s2a_empty-libpd pel_s2a_empty-pdlang: golden/libpd-c/pel_s2a_empty.out
	exact $@ $^
	trace $@ $^

EXT_PATH.pel_s2a_refused_kw := descriptors
pel_s2a_refused_kw-libpd pel_s2a_refused_kw-pdlang:
	refused $@ $^ 'a C external that makes a symbol at run time and sends it out of an outlet'

EXT_PATH.pel_s2a_refused_num := descriptors
pel_s2a_refused_num-libpd pel_s2a_refused_num-pdlang:
	refused $@ $^ 'a C external that makes a symbol at run time and sends it out of an outlet'

EXT_PATH.pel_s2a_refused_space := descriptors
pel_s2a_refused_space-libpd pel_s2a_refused_space-pdlang:
	refused $@ $^ 'a C external that makes a symbol at run time and sends it out of an outlet'

EXT_PATH.pel_s2a_route := descriptors
ORACLE_C.pel_s2a_route := symbol2any_setup=src/control/symbol2any.c
pel_s2a_route-libpd pel_s2a_route-pdlang: golden/libpd-c/pel_s2a_route.out
	exact $@ $^
	trace $@ $^

EXT_PATH.pel_s2a_sym := descriptors
ORACLE_C.pel_s2a_sym := symbol2any_setup=src/control/symbol2any.c
EXT_LIB.pel_s2a_sym := 1
pel_s2a_sym-libpd pel_s2a_sym-pdlang: golden/libpd-c/pel_s2a_sym.out
	exact $@ $^
	trace $@ $^

EXT_PATH.pel_s2a_t := descriptors
ORACLE_C.pel_s2a_t := symbol2any_setup=src/control/symbol2any.c
pel_s2a_t-libpd pel_s2a_t-pdlang: golden/libpd-c/pel_s2a_t.out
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

EXT_PATH.pel_s_allpass_2nd := descriptors
ORACLE_C.pel_s_allpass_2nd := setup_allpass0x2e2nd_tilde=src/audio/allpass.2nd~.c
ORACLE_SHARED.pel_s_allpass_2nd := src/shared/magic.c
pel_s_allpass_2nd-libpd pel_s_allpass_2nd-pdlang: golden/libpd-c/pel_s_allpass_2nd.out
	exact $@ $^
	trace $@ $^

EXT_PATH.pel_s_allpass_filt := descriptors
ORACLE_C.pel_s_allpass_filt := setup_allpass0x2efilt_tilde=src/audio/allpass.filt~.c
ORACLE_SHARED.pel_s_allpass_filt := src/shared/magic.c
pel_s_allpass_filt-libpd pel_s_allpass_filt-pdlang: golden/libpd-c/pel_s_allpass_filt.out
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

EXT_PATH.pel_s_autofade := descriptors
ORACLE_C.pel_s_autofade := autofade_tilde_setup=src/audio/autofade~.c
ORACLE_SHARED.pel_s_autofade := src/shared/buffer.c
pel_s_autofade-libpd pel_s_autofade-pdlang: golden/libpd-c/pel_s_autofade.out
	exact $@ $^
	trace $@ $^

EXT_PATH.pel_s_autofade2 := descriptors
ORACLE_C.pel_s_autofade2 := autofade2_tilde_setup=src/audio/autofade2~.c
ORACLE_SHARED.pel_s_autofade2 := src/shared/buffer.c
pel_s_autofade2-libpd pel_s_autofade2-pdlang: golden/libpd-c/pel_s_autofade2.out
	exact $@ $^
	trace $@ $^

EXT_PATH.pel_s_autofade2_mc := descriptors
ORACLE_C.pel_s_autofade2_mc := setup_autofade20x2emc_tilde=src/audio/autofade2.mc~.c
ORACLE_SHARED.pel_s_autofade2_mc := src/shared/buffer.c
pel_s_autofade2_mc-libpd pel_s_autofade2_mc-pdlang: golden/libpd-c/pel_s_autofade2_mc.out
	exact $@ $^
	trace $@ $^

EXT_PATH.pel_s_autofade_mc := descriptors
ORACLE_C.pel_s_autofade_mc := setup_autofade0x2emc_tilde=src/audio/autofade.mc~.c
ORACLE_SHARED.pel_s_autofade_mc := src/shared/buffer.c
pel_s_autofade_mc-libpd pel_s_autofade_mc-pdlang: golden/libpd-c/pel_s_autofade_mc.out
	exact $@ $^
	trace $@ $^

EXT_PATH.pel_s_balance := descriptors
ORACLE_C.pel_s_balance := balance_tilde_setup=src/audio/balance~.c
ORACLE_SHARED.pel_s_balance := src/shared/buffer.c
pel_s_balance-libpd pel_s_balance-pdlang: golden/libpd-c/pel_s_balance.out
	exact $@ $^
	trace $@ $^

EXT_PATH.pel_s_bandpass := descriptors
ORACLE_C.pel_s_bandpass := bandpass_tilde_setup=src/audio/bandpass~.c
ORACLE_SHARED.pel_s_bandpass := src/shared/magic.c
pel_s_bandpass-libpd pel_s_bandpass-pdlang: golden/libpd-c/pel_s_bandpass.out
	exact $@ $^
	trace $@ $^

EXT_PATH.pel_s_bandstop := descriptors
ORACLE_C.pel_s_bandstop := bandstop_tilde_setup=src/audio/bandstop~.c
ORACLE_SHARED.pel_s_bandstop := src/shared/magic.c
pel_s_bandstop-libpd pel_s_bandstop-pdlang: golden/libpd-c/pel_s_bandstop.out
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

EXT_PATH.pel_s_bl_imp := descriptors
ORACLE_C.pel_s_bl_imp := setup_bl0x2eimp_tilde=src/audio/bl.imp~.c
ORACLE_SHARED.pel_s_bl_imp := src/shared/magic.c
pel_s_bl_imp-libpd pel_s_bl_imp-pdlang: golden/libpd-c/pel_s_bl_imp.out
	exact $@ $^
	trace $@ $^

EXT_PATH.pel_s_bl_imp2 := descriptors
ORACLE_C.pel_s_bl_imp2 := setup_bl0x2eimp2_tilde=src/audio/bl.imp2~.c
ORACLE_SHARED.pel_s_bl_imp2 := src/shared/magic.c
pel_s_bl_imp2-libpd pel_s_bl_imp2-pdlang: golden/libpd-c/pel_s_bl_imp2.out
	exact $@ $^
	trace $@ $^

EXT_PATH.pel_s_bl_saw := descriptors
ORACLE_C.pel_s_bl_saw := setup_bl0x2esaw_tilde=src/audio/bl.saw~.c
ORACLE_SHARED.pel_s_bl_saw := src/shared/magic.c
pel_s_bl_saw-libpd pel_s_bl_saw-pdlang: golden/libpd-c/pel_s_bl_saw.out
	exact $@ $^
	trace $@ $^

EXT_PATH.pel_s_bl_saw2 := descriptors
ORACLE_C.pel_s_bl_saw2 := setup_bl0x2esaw2_tilde=src/audio/bl.saw2~.c
ORACLE_SHARED.pel_s_bl_saw2 := src/shared/magic.c
pel_s_bl_saw2-libpd pel_s_bl_saw2-pdlang: golden/libpd-c/pel_s_bl_saw2.out
	exact $@ $^
	trace $@ $^

EXT_PATH.pel_s_bl_square := descriptors
ORACLE_C.pel_s_bl_square := setup_bl0x2esquare_tilde=src/audio/bl.square~.c
ORACLE_SHARED.pel_s_bl_square := src/shared/magic.c
pel_s_bl_square-libpd pel_s_bl_square-pdlang: golden/libpd-c/pel_s_bl_square.out
	exact $@ $^
	trace $@ $^

EXT_PATH.pel_s_bl_tri := descriptors
ORACLE_C.pel_s_bl_tri := setup_bl0x2etri_tilde=src/audio/bl.tri~.c
ORACLE_SHARED.pel_s_bl_tri := src/shared/magic.c
pel_s_bl_tri-libpd pel_s_bl_tri-pdlang: golden/libpd-c/pel_s_bl_tri.out
	exact $@ $^
	trace $@ $^

EXT_PATH.pel_s_bl_vsaw := descriptors
ORACLE_C.pel_s_bl_vsaw := setup_bl0x2evsaw_tilde=src/audio/bl.vsaw~.c
ORACLE_SHARED.pel_s_bl_vsaw := src/shared/magic.c
pel_s_bl_vsaw-libpd pel_s_bl_vsaw-pdlang: golden/libpd-c/pel_s_bl_vsaw.out
	exact $@ $^
	trace $@ $^

EXT_PATH.pel_s_brown := descriptors
ORACLE_C.pel_s_brown := brown_tilde_setup=src/audio/brown~.c
ORACLE_SHARED.pel_s_brown := src/shared/random.c src/shared/magic.c
pel_s_brown-libpd pel_s_brown-pdlang: golden/libpd-c/pel_s_brown.out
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

EXT_PATH.pel_s_chance := descriptors
ORACLE_C.pel_s_chance := chance_tilde_setup=src/audio/chance~.c
ORACLE_SHARED.pel_s_chance := src/shared/random.c
pel_s_chance-libpd pel_s_chance-pdlang: golden/libpd-c/pel_s_chance.out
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

EXT_PATH.pel_s_cosine := descriptors
ORACLE_C.pel_s_cosine := cosine_tilde_setup=src/audio/cosine~.c
ORACLE_SHARED.pel_s_cosine := src/shared/buffer.c src/shared/magic.c
pel_s_cosine-libpd pel_s_cosine-pdlang: golden/libpd-c/pel_s_cosine.out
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

EXT_PATH.pel_s_cusp := descriptors
ORACLE_C.pel_s_cusp := cusp_tilde_setup=src/audio/cusp~.c
ORACLE_SHARED.pel_s_cusp := src/shared/magic.c
pel_s_cusp-libpd pel_s_cusp-pdlang: golden/libpd-c/pel_s_cusp.out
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

EXT_PATH.pel_s_dust := descriptors
ORACLE_C.pel_s_dust := dust_tilde_setup=src/audio/dust~.c
ORACLE_SHARED.pel_s_dust := src/shared/random.c src/shared/magic.c
pel_s_dust-libpd pel_s_dust-pdlang: golden/libpd-c/pel_s_dust.out
	exact $@ $^
	trace $@ $^

EXT_PATH.pel_s_dust2 := descriptors
ORACLE_C.pel_s_dust2 := dust2_tilde_setup=src/audio/dust2~.c
ORACLE_SHARED.pel_s_dust2 := src/shared/random.c
pel_s_dust2-libpd pel_s_dust2-pdlang: golden/libpd-c/pel_s_dust2.out
	exact $@ $^
	trace $@ $^

EXT_PATH.pel_s_eq := descriptors
ORACLE_C.pel_s_eq := eq_tilde_setup=src/audio/eq~.c
ORACLE_SHARED.pel_s_eq := src/shared/magic.c
pel_s_eq-libpd pel_s_eq-pdlang: golden/libpd-c/pel_s_eq.out
	exact $@ $^
	trace $@ $^

EXT_PATH.pel_s_fader := descriptors
ORACLE_C.pel_s_fader := fader_tilde_setup=src/audio/fader~.c
ORACLE_SHARED.pel_s_fader := src/shared/buffer.c
pel_s_fader-libpd pel_s_fader-pdlang: golden/libpd-c/pel_s_fader.out
	exact $@ $^
	trace $@ $^

EXT_PATH.pel_s_fbdelay := descriptors
ORACLE_C.pel_s_fbdelay := fbdelay_tilde_setup=src/audio/fbdelay~.c
ORACLE_SHARED.pel_s_fbdelay := src/shared/buffer.c
pel_s_fbdelay-libpd pel_s_fbdelay-pdlang: golden/libpd-c/pel_s_fbdelay.out
	exact $@ $^
	trace $@ $^

EXT_PATH.pel_s_fbdelay2 := descriptors
ORACLE_C.pel_s_fbdelay2 := fbdelay2_tilde_setup=src/audio/fbdelay2~.c
ORACLE_SHARED.pel_s_fbdelay2 := src/shared/buffer.c
pel_s_fbdelay2-libpd pel_s_fbdelay2-pdlang: golden/libpd-c/pel_s_fbdelay2.out
	exact $@ $^
	trace $@ $^

EXT_PATH.pel_s_fbsine := descriptors
ORACLE_C.pel_s_fbsine := fbsine_tilde_setup=src/audio/fbsine~.c
ORACLE_SHARED.pel_s_fbsine := src/shared/buffer.c src/shared/magic.c
pel_s_fbsine-libpd pel_s_fbsine-pdlang: golden/libpd-c/pel_s_fbsine.out
	exact $@ $^
	trace $@ $^

EXT_PATH.pel_s_fbsine2 := descriptors
ORACLE_C.pel_s_fbsine2 := fbsine2_tilde_setup=src/audio/fbsine2~.c
ORACLE_SHARED.pel_s_fbsine2 := src/shared/magic.c
pel_s_fbsine2-libpd pel_s_fbsine2-pdlang: golden/libpd-c/pel_s_fbsine2.out
	exact $@ $^
	trace $@ $^

EXT_PATH.pel_s_ffdelay := descriptors
ORACLE_C.pel_s_ffdelay := ffdelay_tilde_setup=src/audio/ffdelay~.c
ORACLE_SHARED.pel_s_ffdelay := src/shared/buffer.c src/shared/magic.c
pel_s_ffdelay-libpd pel_s_ffdelay-pdlang: golden/libpd-c/pel_s_ffdelay.out
	exact $@ $^
	trace $@ $^

EXT_PATH.pel_s_filterdelay := descriptors
ORACLE_C.pel_s_filterdelay := filterdelay_tilde_setup=src/audio/filterdelay~.c
ORACLE_SHARED.pel_s_filterdelay := src/shared/buffer.c
pel_s_filterdelay-libpd pel_s_filterdelay-pdlang: golden/libpd-c/pel_s_filterdelay.out
	exact $@ $^
	trace $@ $^

EXT_PATH.pel_s_floor := descriptors
ORACLE_C.pel_s_floor := floor_tilde_setup=src/audio/floor~.c
pel_s_floor-libpd pel_s_floor-pdlang: golden/libpd-c/pel_s_floor.out
	exact $@ $^
	trace $@ $^

EXT_PATH.pel_s_fm := descriptors
ORACLE_C.pel_s_fm := fm_tilde_setup=src/audio/fm~.c
ORACLE_SHARED.pel_s_fm := src/shared/buffer.c
pel_s_fm-libpd pel_s_fm-pdlang: golden/libpd-c/pel_s_fm.out
	exact $@ $^
	trace $@ $^

EXT_PATH.pel_s_fold := descriptors
ORACLE_C.pel_s_fold := fold_tilde_setup=src/audio/fold~.c
pel_s_fold-libpd pel_s_fold-pdlang: golden/libpd-c/pel_s_fold.out
	exact $@ $^
	trace $@ $^

EXT_PATH.pel_s_fold_ctor := descriptors
ORACLE_C.pel_s_fold_ctor := fold_tilde_setup=src/audio/fold~.c
pel_s_fold_ctor-libpd pel_s_fold_ctor-pdlang: golden/libpd-c/pel_s_fold_ctor.out
	exact $@ $^
	trace $@ $^

EXT_PATH.pel_s_follow := descriptors
ORACLE_C.pel_s_follow := follow_tilde_setup=src/audio/follow~.c
pel_s_follow-libpd pel_s_follow-pdlang: golden/libpd-c/pel_s_follow.out
	exact $@ $^
	trace $@ $^

EXT_PATH.pel_s_formant := descriptors
ORACLE_C.pel_s_formant := formant_tilde_setup=src/audio/formant~.c
ORACLE_SHARED.pel_s_formant := src/shared/buffer.c src/shared/magic.c
pel_s_formant-libpd pel_s_formant-pdlang: golden/libpd-c/pel_s_formant.out
	exact $@ $^
	trace $@ $^

EXT_PATH.pel_s_formlet := descriptors
ORACLE_C.pel_s_formlet := formlet_tilde_setup=src/audio/formlet~.c
ORACLE_SHARED.pel_s_formlet := src/shared/magic.c
pel_s_formlet-libpd pel_s_formlet-pdlang: golden/libpd-c/pel_s_formlet.out
	exact $@ $^
	trace $@ $^

EXT_PATH.pel_s_freq_shift := descriptors
ORACLE_C.pel_s_freq_shift := setup_freq0x2eshift_tilde=src/audio/freq.shift~.c
pel_s_freq_shift-libpd pel_s_freq_shift-pdlang: golden/libpd-c/pel_s_freq_shift.out
	exact $@ $^
	trace $@ $^

EXT_PATH.pel_s_function := descriptors
ORACLE_C.pel_s_function := function_tilde_setup=src/audio/function~.c
ORACLE_SHARED.pel_s_function := src/shared/buffer.c
pel_s_function-libpd pel_s_function-pdlang: golden/libpd-c/pel_s_function.out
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

EXT_PATH.pel_s_gaussian := descriptors
ORACLE_C.pel_s_gaussian := gaussian_tilde_setup=src/audio/gaussian~.c
ORACLE_SHARED.pel_s_gaussian := src/shared/magic.c
pel_s_gaussian-libpd pel_s_gaussian-pdlang: golden/libpd-c/pel_s_gaussian.out
	exact $@ $^
	trace $@ $^

EXT_PATH.pel_s_gbman := descriptors
ORACLE_C.pel_s_gbman := gbman_tilde_setup=src/audio/gbman~.c
ORACLE_SHARED.pel_s_gbman := src/shared/magic.c
pel_s_gbman-libpd pel_s_gbman-pdlang: golden/libpd-c/pel_s_gbman.out
	exact $@ $^
	trace $@ $^

EXT_PATH.pel_s_gendyn := descriptors
ORACLE_C.pel_s_gendyn := gendyn_tilde_setup=src/audio/gendyn~.c
ORACLE_SHARED.pel_s_gendyn := src/shared/random.c src/shared/buffer.c src/shared/magic.c
pel_s_gendyn-libpd pel_s_gendyn-pdlang: golden/libpd-c/pel_s_gendyn.out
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

EXT_PATH.pel_s_gray := descriptors
ORACLE_C.pel_s_gray := gray_tilde_setup=src/audio/gray~.c
ORACLE_SHARED.pel_s_gray := src/shared/random.c
pel_s_gray-libpd pel_s_gray-pdlang: golden/libpd-c/pel_s_gray.out
	exact $@ $^
	trace $@ $^

EXT_PATH.pel_s_group := descriptors
ORACLE_C.pel_s_group := group_tilde_setup=src/audio/group~.c
pel_s_group-libpd pel_s_group-pdlang: golden/libpd-c/pel_s_group.out
	exact $@ $^
	trace $@ $^

EXT_PATH.pel_s_henon := descriptors
ORACLE_C.pel_s_henon := henon_tilde_setup=src/audio/henon~.c
ORACLE_SHARED.pel_s_henon := src/shared/magic.c
pel_s_henon-libpd pel_s_henon-pdlang: golden/libpd-c/pel_s_henon.out
	exact $@ $^
	trace $@ $^

EXT_PATH.pel_s_highpass := descriptors
ORACLE_C.pel_s_highpass := highpass_tilde_setup=src/audio/highpass~.c
ORACLE_SHARED.pel_s_highpass := src/shared/magic.c
pel_s_highpass-libpd pel_s_highpass-pdlang: golden/libpd-c/pel_s_highpass.out
	exact $@ $^
	trace $@ $^

EXT_PATH.pel_s_highshelf := descriptors
ORACLE_C.pel_s_highshelf := highshelf_tilde_setup=src/audio/highshelf~.c
ORACLE_SHARED.pel_s_highshelf := src/shared/magic.c
pel_s_highshelf-libpd pel_s_highshelf-pdlang: golden/libpd-c/pel_s_highshelf.out
	exact $@ $^
	trace $@ $^

EXT_PATH.pel_s_hip2 := descriptors
ORACLE_C.pel_s_hip2 := hip2_tilde_setup=src/audio/hip2~.c
pel_s_hip2-libpd pel_s_hip2-pdlang: golden/libpd-c/pel_s_hip2.out
	exact $@ $^
	trace $@ $^

EXT_PATH.pel_s_ikeda := descriptors
ORACLE_C.pel_s_ikeda := ikeda_tilde_setup=src/audio/ikeda~.c
ORACLE_SHARED.pel_s_ikeda := src/shared/magic.c
pel_s_ikeda-libpd pel_s_ikeda-pdlang: golden/libpd-c/pel_s_ikeda.out
	exact $@ $^
	trace $@ $^

EXT_PATH.pel_s_imp := descriptors
ORACLE_C.pel_s_imp := imp_tilde_setup=src/aliases/imp~.c
ORACLE_SHARED.pel_s_imp := src/shared/magic.c
pel_s_imp-libpd pel_s_imp-pdlang: golden/libpd-c/pel_s_imp.out
	exact $@ $^
	trace $@ $^

EXT_PATH.pel_s_imp2 := descriptors
ORACLE_C.pel_s_imp2 := imp2_tilde_setup=src/aliases/imp2~.c
ORACLE_SHARED.pel_s_imp2 := src/shared/magic.c
pel_s_imp2-libpd pel_s_imp2-pdlang: golden/libpd-c/pel_s_imp2.out
	exact $@ $^
	trace $@ $^

EXT_PATH.pel_s_impseq := descriptors
ORACLE_C.pel_s_impseq := impseq_tilde_setup=src/audio/impseq~.c
pel_s_impseq-libpd pel_s_impseq-pdlang: golden/libpd-c/pel_s_impseq.out
	exact $@ $^
	trace $@ $^

EXT_PATH.pel_s_impulse := descriptors
ORACLE_C.pel_s_impulse := impulse_tilde_setup=src/audio/impulse~.c
ORACLE_SHARED.pel_s_impulse := src/shared/magic.c
pel_s_impulse-libpd pel_s_impulse-pdlang: golden/libpd-c/pel_s_impulse.out
	exact $@ $^
	trace $@ $^

EXT_PATH.pel_s_impulse2 := descriptors
ORACLE_C.pel_s_impulse2 := impulse2_tilde_setup=src/audio/impulse2~.c
ORACLE_SHARED.pel_s_impulse2 := src/shared/magic.c
pel_s_impulse2-libpd pel_s_impulse2-pdlang: golden/libpd-c/pel_s_impulse2.out
	exact $@ $^
	trace $@ $^

EXT_PATH.pel_s_impulse_ctor := descriptors
ORACLE_C.pel_s_impulse_ctor := impulse_tilde_setup=src/audio/impulse~.c
ORACLE_SHARED.pel_s_impulse_ctor := src/shared/magic.c
pel_s_impulse_ctor-libpd pel_s_impulse_ctor-pdlang: golden/libpd-c/pel_s_impulse_ctor.out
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

EXT_PATH.pel_s_latoocarfian := descriptors
ORACLE_C.pel_s_latoocarfian := latoocarfian_tilde_setup=src/audio/latoocarfian~.c
ORACLE_SHARED.pel_s_latoocarfian := src/shared/magic.c
pel_s_latoocarfian-libpd pel_s_latoocarfian-pdlang: golden/libpd-c/pel_s_latoocarfian.out
	exact $@ $^
	trace $@ $^

EXT_PATH.pel_s_lfnoise := descriptors
ORACLE_C.pel_s_lfnoise := lfnoise_tilde_setup=src/audio/lfnoise~.c
ORACLE_SHARED.pel_s_lfnoise := src/shared/random.c src/shared/magic.c
pel_s_lfnoise-libpd pel_s_lfnoise-pdlang: golden/libpd-c/pel_s_lfnoise.out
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

EXT_PATH.pel_s_lincong := descriptors
ORACLE_C.pel_s_lincong := lincong_tilde_setup=src/audio/lincong~.c
ORACLE_SHARED.pel_s_lincong := src/shared/magic.c
pel_s_lincong-libpd pel_s_lincong-pdlang: golden/libpd-c/pel_s_lincong.out
	exact $@ $^
	trace $@ $^

EXT_PATH.pel_s_logistic := descriptors
ORACLE_C.pel_s_logistic := logistic_tilde_setup=src/audio/logistic~.c
ORACLE_SHARED.pel_s_logistic := src/shared/magic.c
pel_s_logistic-libpd pel_s_logistic-pdlang: golden/libpd-c/pel_s_logistic.out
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

EXT_PATH.pel_s_lorenz := descriptors
ORACLE_C.pel_s_lorenz := lorenz_tilde_setup=src/audio/lorenz~.c
ORACLE_SHARED.pel_s_lorenz := src/shared/magic.c
pel_s_lorenz-libpd pel_s_lorenz-pdlang: golden/libpd-c/pel_s_lorenz.out
	exact $@ $^
	trace $@ $^

EXT_PATH.pel_s_lowpass := descriptors
ORACLE_C.pel_s_lowpass := lowpass_tilde_setup=src/audio/lowpass~.c
ORACLE_SHARED.pel_s_lowpass := src/shared/magic.c
pel_s_lowpass-libpd pel_s_lowpass-pdlang: golden/libpd-c/pel_s_lowpass.out
	exact $@ $^
	trace $@ $^

EXT_PATH.pel_s_lowshelf := descriptors
ORACLE_C.pel_s_lowshelf := lowshelf_tilde_setup=src/audio/lowshelf~.c
ORACLE_SHARED.pel_s_lowshelf := src/shared/magic.c
pel_s_lowshelf-libpd pel_s_lowshelf-pdlang: golden/libpd-c/pel_s_lowshelf.out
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

EXT_PATH.pel_s_mix := descriptors
ORACLE_C.pel_s_mix := mix_tilde_setup=src/audio/mix~.c
ORACLE_SHARED.pel_s_mix := src/shared/buffer.c src/shared/magic.c
pel_s_mix-libpd pel_s_mix-pdlang: golden/libpd-c/pel_s_mix.out
	exact $@ $^
	trace $@ $^

EXT_PATH.pel_s_moog := descriptors
ORACLE_C.pel_s_moog := moog_tilde_setup=src/audio/moog~.c
ORACLE_SHARED.pel_s_moog := src/shared/random.c src/shared/magic.c
ORACLE_ONLY.pel_s_moog := tests/suite/clock0.c
pel_s_moog-libpd pel_s_moog-pdlang: golden/libpd-c/pel_s_moog.out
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

EXT_PATH.pel_s_op := descriptors
ORACLE_C.pel_s_op := op_tilde_setup=src/audio/op~.c
ORACLE_SHARED.pel_s_op := src/shared/magic.c
pel_s_op-libpd pel_s_op-pdlang: golden/libpd-c/pel_s_op.out
	exact $@ $^
	trace $@ $^

EXT_PATH.pel_s_paf := descriptors
ORACLE_C.pel_s_paf := paf_tilde_setup=src/audio/paf~.c
ORACLE_SHARED.pel_s_paf := src/shared/buffer.c src/shared/magic.c
pel_s_paf-libpd pel_s_paf-pdlang: golden/libpd-c/pel_s_paf.out
	exact $@ $^
	trace $@ $^

EXT_PATH.pel_s_pan := descriptors
ORACLE_C.pel_s_pan := pan_tilde_setup=src/audio/pan~.c
ORACLE_SHARED.pel_s_pan := src/shared/buffer.c src/shared/magic.c
pel_s_pan-libpd pel_s_pan-pdlang: golden/libpd-c/pel_s_pan.out
	exact $@ $^
	trace $@ $^

EXT_PATH.pel_s_pan2 := descriptors
ORACLE_C.pel_s_pan2 := pan2_tilde_setup=src/audio/pan2~.c
ORACLE_SHARED.pel_s_pan2 := src/shared/buffer.c src/shared/magic.c
pel_s_pan2-libpd pel_s_pan2-pdlang: golden/libpd-c/pel_s_pan2.out
	exact $@ $^
	trace $@ $^

EXT_PATH.pel_s_pan4 := descriptors
ORACLE_C.pel_s_pan4 := pan4_tilde_setup=src/audio/pan4~.c
ORACLE_SHARED.pel_s_pan4 := src/shared/buffer.c
pel_s_pan4-libpd pel_s_pan4-pdlang: golden/libpd-c/pel_s_pan4.out
	exact $@ $^
	trace $@ $^

EXT_PATH.pel_s_pan_stereo := descriptors
ORACLE_C.pel_s_pan_stereo := setup_pan0x2estereo_tilde=src/audio/pan.stereo~.c
ORACLE_SHARED.pel_s_pan_stereo := src/shared/buffer.c src/shared/magic.c
pel_s_pan_stereo-libpd pel_s_pan_stereo-pdlang: golden/libpd-c/pel_s_pan_stereo.out
	exact $@ $^
	trace $@ $^

EXT_PATH.pel_s_parabolic := descriptors
ORACLE_C.pel_s_parabolic := parabolic_tilde_setup=src/audio/parabolic~.c
ORACLE_SHARED.pel_s_parabolic := src/shared/buffer.c src/shared/magic.c
pel_s_parabolic-libpd pel_s_parabolic-pdlang: golden/libpd-c/pel_s_parabolic.out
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

EXT_PATH.pel_s_pimp := descriptors
ORACLE_C.pel_s_pimp := pimp_tilde_setup=src/audio/pimp~.c
ORACLE_SHARED.pel_s_pimp := src/shared/magic.c
pel_s_pimp-libpd pel_s_pimp-pdlang: golden/libpd-c/pel_s_pimp.out
	exact $@ $^
	trace $@ $^

EXT_PATH.pel_s_pimpmul := descriptors
ORACLE_C.pel_s_pimpmul := pimpmul_tilde_setup=src/audio/pimpmul~.c
pel_s_pimpmul-libpd pel_s_pimpmul-pdlang: golden/libpd-c/pel_s_pimpmul.out
	exact $@ $^
	trace $@ $^

EXT_PATH.pel_s_pink := descriptors
ORACLE_C.pel_s_pink := pink_tilde_setup=src/audio/pink~.c
ORACLE_SHARED.pel_s_pink := src/shared/random.c
pel_s_pink-libpd pel_s_pink-pdlang: golden/libpd-c/pel_s_pink.out
	exact $@ $^
	trace $@ $^

EXT_PATH.pel_s_pluck := descriptors
ORACLE_C.pel_s_pluck := pluck_tilde_setup=src/audio/pluck~.c
ORACLE_SHARED.pel_s_pluck := src/shared/random.c src/shared/magic.c
pel_s_pluck-libpd pel_s_pluck-pdlang: golden/libpd-c/pel_s_pluck.out
	exact $@ $^
	trace $@ $^

EXT_PATH.pel_s_pluck_refused_in := descriptors
pel_s_pluck_refused_in-libpd pel_s_pluck_refused_in-pdlang:
	refused $@ $^ 'give `pluck~ -in` the lets `in s s s s s out s` (a row of its descriptor'\''s `variadic` table): a C external with lets other than its `inlets` / `outlets` lines'

EXT_PATH.pel_s_pluck_trig := descriptors
ORACLE_C.pel_s_pluck_trig := pluck_tilde_setup=src/audio/pluck~.c
ORACLE_SHARED.pel_s_pluck_trig := src/shared/random.c src/shared/magic.c
pel_s_pluck_trig-libpd pel_s_pluck_trig-pdlang: golden/libpd-c/pel_s_pluck_trig.out
	exact $@ $^
	trace $@ $^

EXT_PATH.pel_s_pm := descriptors
ORACLE_C.pel_s_pm := pm_tilde_setup=src/audio/pm~.c
ORACLE_SHARED.pel_s_pm := src/shared/buffer.c
pel_s_pm-libpd pel_s_pm-pdlang: golden/libpd-c/pel_s_pm.out
	exact $@ $^
	trace $@ $^

EXT_PATH.pel_s_pm2 := descriptors
ORACLE_C.pel_s_pm2 := pm2_tilde_setup=src/audio/pm2~.c
ORACLE_SHARED.pel_s_pm2 := src/shared/buffer.c
pel_s_pm2-libpd pel_s_pm2-pdlang: golden/libpd-c/pel_s_pm2.out
	exact $@ $^
	trace $@ $^

EXT_PATH.pel_s_pm4 := descriptors
ORACLE_C.pel_s_pm4 := pm4_tilde_setup=src/audio/pm4~.c
ORACLE_SHARED.pel_s_pm4 := src/shared/buffer.c
pel_s_pm4-libpd pel_s_pm4-pdlang: golden/libpd-c/pel_s_pm4.out
	exact $@ $^
	trace $@ $^

EXT_PATH.pel_s_pm6 := descriptors
ORACLE_C.pel_s_pm6 := pm6_tilde_setup=src/audio/pm6~.c
ORACLE_SHARED.pel_s_pm6 := src/shared/buffer.c
pel_s_pm6-libpd pel_s_pm6-pdlang: golden/libpd-c/pel_s_pm6.out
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

EXT_PATH.pel_s_pulse := descriptors
ORACLE_C.pel_s_pulse := pulse_tilde_setup=src/audio/pulse~.c
ORACLE_SHARED.pel_s_pulse := src/shared/magic.c
pel_s_pulse-libpd pel_s_pulse-pdlang: golden/libpd-c/pel_s_pulse.out
	exact $@ $^
	trace $@ $^

EXT_PATH.pel_s_pulse_ctor := descriptors
ORACLE_C.pel_s_pulse_ctor := pulse_tilde_setup=src/audio/pulse~.c
ORACLE_SHARED.pel_s_pulse_ctor := src/shared/magic.c
pel_s_pulse_ctor-libpd pel_s_pulse_ctor-pdlang: golden/libpd-c/pel_s_pulse_ctor.out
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

EXT_PATH.pel_s_quad := descriptors
ORACLE_C.pel_s_quad := quad_tilde_setup=src/audio/quad~.c
ORACLE_SHARED.pel_s_quad := src/shared/magic.c
pel_s_quad-libpd pel_s_quad-pdlang: golden/libpd-c/pel_s_quad.out
	exact $@ $^
	trace $@ $^

EXT_PATH.pel_s_quantizer := descriptors
ORACLE_C.pel_s_quantizer := quantizer_tilde_setup=src/audio/quantizer~.c
pel_s_quantizer-libpd pel_s_quantizer-pdlang: golden/libpd-c/pel_s_quantizer.out
	exact $@ $^
	trace $@ $^

EXT_PATH.pel_s_rampnoise := descriptors
ORACLE_C.pel_s_rampnoise := rampnoise_tilde_setup=src/audio/rampnoise~.c
ORACLE_SHARED.pel_s_rampnoise := src/shared/random.c src/shared/magic.c
pel_s_rampnoise-libpd pel_s_rampnoise-pdlang: golden/libpd-c/pel_s_rampnoise.out
	exact $@ $^
	trace $@ $^

EXT_PATH.pel_s_rand_f := descriptors
ORACLE_C.pel_s_rand_f := setup_rand0x2ef_tilde=src/audio/rand.f~.c
ORACLE_SHARED.pel_s_rand_f := src/shared/random.c
pel_s_rand_f-libpd pel_s_rand_f-pdlang: golden/libpd-c/pel_s_rand_f.out
	exact $@ $^
	trace $@ $^

EXT_PATH.pel_s_rand_f_ctor := descriptors
ORACLE_C.pel_s_rand_f_ctor := setup_rand0x2ef_tilde=src/audio/rand.f~.c
ORACLE_SHARED.pel_s_rand_f_ctor := src/shared/random.c
pel_s_rand_f_ctor-libpd pel_s_rand_f_ctor-pdlang: golden/libpd-c/pel_s_rand_f_ctor.out
	exact $@ $^
	trace $@ $^

EXT_PATH.pel_s_rand_i := descriptors
ORACLE_C.pel_s_rand_i := setup_rand0x2ei_tilde=src/audio/rand.i~.c
ORACLE_SHARED.pel_s_rand_i := src/shared/random.c
pel_s_rand_i-libpd pel_s_rand_i-pdlang: golden/libpd-c/pel_s_rand_i.out
	exact $@ $^
	trace $@ $^

EXT_PATH.pel_s_rand_i_ctor := descriptors
ORACLE_C.pel_s_rand_i_ctor := setup_rand0x2ei_tilde=src/audio/rand.i~.c
ORACLE_SHARED.pel_s_rand_i_ctor := src/shared/random.c
pel_s_rand_i_ctor-libpd pel_s_rand_i_ctor-pdlang: golden/libpd-c/pel_s_rand_i_ctor.out
	exact $@ $^
	trace $@ $^

EXT_PATH.pel_s_randpulse := descriptors
ORACLE_C.pel_s_randpulse := randpulse_tilde_setup=src/audio/randpulse~.c
ORACLE_SHARED.pel_s_randpulse := src/shared/random.c src/shared/magic.c
pel_s_randpulse-libpd pel_s_randpulse-pdlang: golden/libpd-c/pel_s_randpulse.out
	exact $@ $^
	trace $@ $^

EXT_PATH.pel_s_randpulse2 := descriptors
ORACLE_C.pel_s_randpulse2 := randpulse2_tilde_setup=src/audio/randpulse2~.c
ORACLE_SHARED.pel_s_randpulse2 := src/shared/random.c src/shared/magic.c
pel_s_randpulse2-libpd pel_s_randpulse2-pdlang: golden/libpd-c/pel_s_randpulse2.out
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

EXT_PATH.pel_s_resonant := descriptors
ORACLE_C.pel_s_resonant := resonant_tilde_setup=src/audio/resonant~.c
ORACLE_SHARED.pel_s_resonant := src/shared/magic.c
pel_s_resonant-libpd pel_s_resonant-pdlang: golden/libpd-c/pel_s_resonant.out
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

EXT_PATH.pel_s_rotate := descriptors
ORACLE_C.pel_s_rotate := rotate_tilde_setup=src/audio/rotate~.c
ORACLE_SHARED.pel_s_rotate := src/shared/buffer.c
pel_s_rotate-libpd pel_s_rotate-pdlang: golden/libpd-c/pel_s_rotate.out
	exact $@ $^
	trace $@ $^

EXT_PATH.pel_s_rotate_ctor := descriptors
ORACLE_C.pel_s_rotate_ctor := rotate_tilde_setup=src/audio/rotate~.c
ORACLE_SHARED.pel_s_rotate_ctor := src/shared/buffer.c
pel_s_rotate_ctor-libpd pel_s_rotate_ctor-pdlang: golden/libpd-c/pel_s_rotate_ctor.out
	exact $@ $^
	trace $@ $^

EXT_PATH.pel_s_rotate_mc := descriptors
ORACLE_C.pel_s_rotate_mc := setup_rotate0x2emc_tilde=src/audio/rotate.mc~.c
ORACLE_SHARED.pel_s_rotate_mc := src/shared/buffer.c
pel_s_rotate_mc-libpd pel_s_rotate_mc-pdlang: golden/libpd-c/pel_s_rotate_mc.out
	exact $@ $^
	trace $@ $^

EXT_PATH.pel_s_s2f := descriptors
ORACLE_C.pel_s_s2f := s2f_tilde_setup=src/audio/sig2float~.c
pel_s_s2f-libpd pel_s_s2f-pdlang: golden/libpd-c/pel_s_s2f.out
	exact $@ $^
	trace $@ $^

EXT_PATH.pel_s_saw := descriptors
ORACLE_C.pel_s_saw := saw_tilde_setup=src/audio/saw~.c
ORACLE_SHARED.pel_s_saw := src/shared/magic.c
pel_s_saw-libpd pel_s_saw-pdlang: golden/libpd-c/pel_s_saw.out
	exact $@ $^
	trace $@ $^

EXT_PATH.pel_s_saw2 := descriptors
ORACLE_C.pel_s_saw2 := saw2_tilde_setup=src/audio/saw2~.c
ORACLE_SHARED.pel_s_saw2 := src/shared/magic.c
pel_s_saw2-libpd pel_s_saw2-pdlang: golden/libpd-c/pel_s_saw2.out
	exact $@ $^
	trace $@ $^

EXT_PATH.pel_s_saw_ctor := descriptors
ORACLE_C.pel_s_saw_ctor := saw_tilde_setup=src/audio/saw~.c
ORACLE_SHARED.pel_s_saw_ctor := src/shared/magic.c
pel_s_saw_ctor-libpd pel_s_saw_ctor-pdlang: golden/libpd-c/pel_s_saw_ctor.out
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

EXT_PATH.pel_s_sin := descriptors
ORACLE_C.pel_s_sin := sin_tilde_setup=src/audio/sin~.c
ORACLE_SHARED.pel_s_sin := src/shared/buffer.c
pel_s_sin-libpd pel_s_sin-pdlang: golden/libpd-c/pel_s_sin.out
	exact $@ $^
	trace $@ $^

EXT_PATH.pel_s_sine := descriptors
ORACLE_C.pel_s_sine := sine_tilde_setup=src/audio/sine~.c
ORACLE_SHARED.pel_s_sine := src/shared/buffer.c src/shared/magic.c
pel_s_sine-libpd pel_s_sine-pdlang: golden/libpd-c/pel_s_sine.out
	exact $@ $^
	trace $@ $^

EXT_PATH.pel_s_sine_ctor := descriptors
ORACLE_C.pel_s_sine_ctor := sine_tilde_setup=src/audio/sine~.c
ORACLE_SHARED.pel_s_sine_ctor := src/shared/buffer.c src/shared/magic.c
pel_s_sine_ctor-libpd pel_s_sine_ctor-pdlang: golden/libpd-c/pel_s_sine_ctor.out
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

EXT_PATH.pel_s_spread := descriptors
ORACLE_C.pel_s_spread := spread_tilde_setup=src/audio/spread~.c
ORACLE_SHARED.pel_s_spread := src/shared/buffer.c
pel_s_spread-libpd pel_s_spread-pdlang: golden/libpd-c/pel_s_spread.out
	exact $@ $^
	trace $@ $^

EXT_PATH.pel_s_spread_ctor := descriptors
ORACLE_C.pel_s_spread_ctor := spread_tilde_setup=src/audio/spread~.c
ORACLE_SHARED.pel_s_spread_ctor := src/shared/buffer.c
pel_s_spread_ctor-libpd pel_s_spread_ctor-pdlang: golden/libpd-c/pel_s_spread_ctor.out
	exact $@ $^
	trace $@ $^

EXT_PATH.pel_s_square := descriptors
ORACLE_C.pel_s_square := square_tilde_setup=src/audio/square~.c
ORACLE_SHARED.pel_s_square := src/shared/magic.c
pel_s_square-libpd pel_s_square-pdlang: golden/libpd-c/pel_s_square.out
	exact $@ $^
	trace $@ $^

EXT_PATH.pel_s_square_ctor := descriptors
ORACLE_C.pel_s_square_ctor := square_tilde_setup=src/audio/square~.c
ORACLE_SHARED.pel_s_square_ctor := src/shared/magic.c
pel_s_square_ctor-libpd pel_s_square_ctor-pdlang: golden/libpd-c/pel_s_square_ctor.out
	exact $@ $^
	trace $@ $^

EXT_PATH.pel_s_standard := descriptors
ORACLE_C.pel_s_standard := standard_tilde_setup=src/audio/standard~.c
ORACLE_SHARED.pel_s_standard := src/shared/magic.c
pel_s_standard-libpd pel_s_standard-pdlang: golden/libpd-c/pel_s_standard.out
	exact $@ $^
	trace $@ $^

EXT_PATH.pel_s_status := descriptors
ORACLE_C.pel_s_status := status_tilde_setup=src/audio/status~.c
pel_s_status-libpd pel_s_status-pdlang: golden/libpd-c/pel_s_status.out
	exact $@ $^
	trace $@ $^

EXT_PATH.pel_s_stepnoise := descriptors
ORACLE_C.pel_s_stepnoise := stepnoise_tilde_setup=src/audio/stepnoise~.c
ORACLE_SHARED.pel_s_stepnoise := src/shared/random.c src/shared/magic.c
pel_s_stepnoise-libpd pel_s_stepnoise-pdlang: golden/libpd-c/pel_s_stepnoise.out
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

EXT_PATH.pel_s_tempo := descriptors
ORACLE_C.pel_s_tempo := tempo_tilde_setup=src/audio/tempo~.c
ORACLE_SHARED.pel_s_tempo := src/shared/random.c src/shared/magic.c
pel_s_tempo-libpd pel_s_tempo-pdlang: golden/libpd-c/pel_s_tempo.out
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

EXT_PATH.pel_s_tri := descriptors
ORACLE_C.pel_s_tri := tri_tilde_setup=src/audio/tri~.c
ORACLE_SHARED.pel_s_tri := src/shared/magic.c
pel_s_tri-libpd pel_s_tri-pdlang: golden/libpd-c/pel_s_tri.out
	exact $@ $^
	trace $@ $^

EXT_PATH.pel_s_tri_ctor := descriptors
ORACLE_C.pel_s_tri_ctor := tri_tilde_setup=src/audio/tri~.c
ORACLE_SHARED.pel_s_tri_ctor := src/shared/magic.c
pel_s_tri_ctor-libpd pel_s_tri_ctor-pdlang: golden/libpd-c/pel_s_tri_ctor.out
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
	trace $@ $^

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

EXT_PATH.pel_s_velvet := descriptors
ORACLE_C.pel_s_velvet := velvet_tilde_setup=src/audio/velvet~.c
ORACLE_SHARED.pel_s_velvet := src/shared/random.c
pel_s_velvet-libpd pel_s_velvet-pdlang: golden/libpd-c/pel_s_velvet.out
	exact $@ $^
	trace $@ $^

EXT_PATH.pel_s_vosim := descriptors
ORACLE_C.pel_s_vosim := vosim_tilde_setup=src/audio/vosim~.c
ORACLE_SHARED.pel_s_vosim := src/shared/buffer.c src/shared/magic.c
pel_s_vosim-libpd pel_s_vosim-pdlang: golden/libpd-c/pel_s_vosim.out
	exact $@ $^
	trace $@ $^

EXT_PATH.pel_s_vsaw := descriptors
ORACLE_C.pel_s_vsaw := vsaw_tilde_setup=src/audio/vsaw~.c
ORACLE_SHARED.pel_s_vsaw := src/shared/magic.c
pel_s_vsaw-libpd pel_s_vsaw-pdlang: golden/libpd-c/pel_s_vsaw.out
	exact $@ $^
	trace $@ $^

EXT_PATH.pel_s_vsaw_switch := descriptors
ORACLE_C.pel_s_vsaw_switch := vsaw_tilde_setup=src/audio/vsaw~.c pel_prefix_setup=tests/suite/prefix.c
ORACLE_SHARED.pel_s_vsaw_switch := src/shared/magic.c
pel_s_vsaw_switch-libpd pel_s_vsaw_switch-pdlang: golden/libpd-c/pel_s_vsaw_switch.out
	exact $@ $^
	trace $@ $^

EXT_PATH.pel_s_vsaw_switch_white := descriptors
ORACLE_C.pel_s_vsaw_switch_white := white_tilde_setup=src/audio/white~.c
ORACLE_SHARED.pel_s_vsaw_switch_white := src/shared/random.c
pel_s_vsaw_switch_white-libpd pel_s_vsaw_switch_white-pdlang: golden/libpd-c/pel_s_vsaw_switch_white.out
	exact $@ $^
	trace $@ $^

EXT_PATH.pel_s_vu := descriptors
ORACLE_C.pel_s_vu := vu_tilde_setup=src/audio/vu~.c
pel_s_vu-libpd pel_s_vu-pdlang: golden/libpd-c/pel_s_vu.out
	exact $@ $^
	trace $@ $^

EXT_PATH.pel_s_white := descriptors
ORACLE_C.pel_s_white := white_tilde_setup=src/audio/white~.c
ORACLE_SHARED.pel_s_white := src/shared/random.c
pel_s_white-libpd pel_s_white-pdlang: golden/libpd-c/pel_s_white.out
	exact $@ $^
	trace $@ $^

EXT_PATH.pel_s_width := descriptors
ORACLE_C.pel_s_width := width_tilde_setup=src/audio/width~.c
ORACLE_SHARED.pel_s_width := src/shared/buffer.c src/shared/magic.c
pel_s_width-libpd pel_s_width-pdlang: golden/libpd-c/pel_s_width.out
	exact $@ $^
	trace $@ $^

EXT_PATH.pel_s_wrap2 := descriptors
ORACLE_C.pel_s_wrap2 := wrap2_tilde_setup=src/audio/wrap2~.c
pel_s_wrap2-libpd pel_s_wrap2-pdlang: golden/libpd-c/pel_s_wrap2.out
	exact $@ $^
	trace $@ $^

EXT_PATH.pel_s_wrap2_ctor := descriptors
ORACLE_C.pel_s_wrap2_ctor := wrap2_tilde_setup=src/audio/wrap2~.c
pel_s_wrap2_ctor-libpd pel_s_wrap2_ctor-pdlang: golden/libpd-c/pel_s_wrap2_ctor.out
	exact $@ $^
	trace $@ $^

EXT_PATH.pel_s_xfade := descriptors
ORACLE_C.pel_s_xfade := xfade_tilde_setup=src/audio/xfade~.c
ORACLE_SHARED.pel_s_xfade := src/shared/buffer.c
pel_s_xfade-libpd pel_s_xfade-pdlang: golden/libpd-c/pel_s_xfade.out
	exact $@ $^
	trace $@ $^

EXT_PATH.pel_s_xfade_ctor := descriptors
ORACLE_C.pel_s_xfade_ctor := xfade_tilde_setup=src/audio/xfade~.c
ORACLE_SHARED.pel_s_xfade_ctor := src/shared/buffer.c
pel_s_xfade_ctor-libpd pel_s_xfade_ctor-pdlang: golden/libpd-c/pel_s_xfade_ctor.out
	exact $@ $^
	trace $@ $^

EXT_PATH.pel_s_xfade_mc := descriptors
ORACLE_C.pel_s_xfade_mc := setup_xfade0x2emc_tilde=src/audio/xfade.mc~.c
ORACLE_SHARED.pel_s_xfade_mc := src/shared/buffer.c
pel_s_xfade_mc-libpd pel_s_xfade_mc-pdlang: golden/libpd-c/pel_s_xfade_mc.out
	exact $@ $^
	trace $@ $^

EXT_PATH.pel_s_xgate2 := descriptors
ORACLE_C.pel_s_xgate2 := xgate2_tilde_setup=src/audio/xgate2~.c
ORACLE_SHARED.pel_s_xgate2 := src/shared/buffer.c
pel_s_xgate2-libpd pel_s_xgate2-pdlang: golden/libpd-c/pel_s_xgate2.out
	exact $@ $^
	trace $@ $^

EXT_PATH.pel_s_xgate_mc := descriptors
ORACLE_C.pel_s_xgate_mc := setup_xgate0x2emc_tilde=src/audio/xgate.mc~.c
ORACLE_SHARED.pel_s_xgate_mc := src/shared/buffer.c
pel_s_xgate_mc-libpd pel_s_xgate_mc-pdlang: golden/libpd-c/pel_s_xgate_mc.out
	exact $@ $^
	trace $@ $^

EXT_PATH.pel_s_xmod2 := descriptors
ORACLE_C.pel_s_xmod2 := xmod2_tilde_setup=src/audio/xmod2~.c
pel_s_xmod2-libpd pel_s_xmod2-pdlang: golden/libpd-c/pel_s_xmod2.out
	exact $@ $^
	trace $@ $^

EXT_PATH.pel_s_xselect2 := descriptors
ORACLE_C.pel_s_xselect2 := xselect2_tilde_setup=src/audio/xselect2~.c
ORACLE_SHARED.pel_s_xselect2 := src/shared/buffer.c
pel_s_xselect2-libpd pel_s_xselect2-pdlang: golden/libpd-c/pel_s_xselect2.out
	exact $@ $^
	trace $@ $^

EXT_PATH.pel_s_xselect2_ctor := descriptors
ORACLE_C.pel_s_xselect2_ctor := xselect2_tilde_setup=src/audio/xselect2~.c
ORACLE_SHARED.pel_s_xselect2_ctor := src/shared/buffer.c
pel_s_xselect2_ctor-libpd pel_s_xselect2_ctor-pdlang: golden/libpd-c/pel_s_xselect2_ctor.out
	exact $@ $^
	trace $@ $^

EXT_PATH.pel_s_xselect2_mc := descriptors
ORACLE_C.pel_s_xselect2_mc := setup_xselect20x2emc_tilde=src/audio/xselect2.mc~.c
ORACLE_SHARED.pel_s_xselect2_mc := src/shared/buffer.c
pel_s_xselect2_mc-libpd pel_s_xselect2_mc-pdlang: golden/libpd-c/pel_s_xselect2_mc.out
	exact $@ $^
	trace $@ $^

EXT_PATH.pel_s_xselect_mc := descriptors
ORACLE_C.pel_s_xselect_mc := setup_xselect0x2emc_tilde=src/audio/xselect.mc~.c
ORACLE_SHARED.pel_s_xselect_mc := src/shared/buffer.c
pel_s_xselect_mc-libpd pel_s_xselect_mc-pdlang: golden/libpd-c/pel_s_xselect_mc.out
	exact $@ $^
	trace $@ $^

EXT_PATH.pel_s_zerocross := descriptors
ORACLE_C.pel_s_zerocross := zerocross_tilde_setup=src/audio/zerocross~.c
pel_s_zerocross-libpd pel_s_zerocross-pdlang: golden/libpd-c/pel_s_zerocross.out
	exact $@ $^
	trace $@ $^

EXT_PATH.pel_shp_abs := descriptors
ORACLE_C.pel_shp_abs := shaper_tilde_setup=src/audio/shaper~.c
ORACLE_SHARED.pel_shp_abs := src/shared/buffer.c
pel_shp_abs-libpd pel_shp_abs-pdlang: golden/libpd-c/pel_shp_abs.out
	exact $@ $^
	trace $@ $^

EXT_PATH.pel_shp_arr := descriptors
ORACLE_C.pel_shp_arr := shaper_tilde_setup=src/audio/shaper~.c
ORACLE_SHARED.pel_shp_arr := src/shared/buffer.c
pel_shp_arr-libpd pel_shp_arr-pdlang: golden/libpd-c/pel_shp_arr.out
	exact $@ $^
	trace $@ $^

EXT_PATH.pel_shp_cheb := descriptors
ORACLE_C.pel_shp_cheb := shaper_tilde_setup=src/audio/shaper~.c
ORACLE_SHARED.pel_shp_cheb := src/shared/buffer.c
pel_shp_cheb-libpd pel_shp_cheb-pdlang: golden/libpd-c/pel_shp_cheb.out
	exact $@ $^
	trace $@ $^

EXT_PATH.pel_shp_flags := descriptors
ORACLE_C.pel_shp_flags := shaper_tilde_setup=src/audio/shaper~.c
ORACLE_SHARED.pel_shp_flags := src/shared/buffer.c
pel_shp_flags-libpd pel_shp_flags-pdlang: golden/libpd-c/pel_shp_flags.out
	exact $@ $^
	trace $@ $^

EXT_PATH.pel_shp_lib_tf := descriptors
ORACLE_C.pel_shp_lib_tf := shaper_tilde_setup=src/audio/shaper~.c
ORACLE_SHARED.pel_shp_lib_tf := src/shared/buffer.c
EXT_LIB.pel_shp_lib_tf := 1
pel_shp_lib_tf-libpd pel_shp_lib_tf-pdlang: golden/libpd-c/pel_shp_lib_tf.out
	exact $@ $^
	trace $@ $^

EXT_PATH.pel_shp_list := descriptors
ORACLE_C.pel_shp_list := shaper_tilde_setup=src/audio/shaper~.c
ORACLE_SHARED.pel_shp_list := src/shared/buffer.c
pel_shp_list-libpd pel_shp_list-pdlang: golden/libpd-c/pel_shp_list.out
	exact $@ $^
	trace $@ $^

EXT_PATH.pel_shp_pre := descriptors
ORACLE_C.pel_shp_pre := shaper_tilde_setup=src/audio/shaper~.c
ORACLE_SHARED.pel_shp_pre := src/shared/buffer.c
pel_shp_pre-libpd pel_shp_pre-pdlang: golden/libpd-c/pel_shp_pre.out
	exact $@ $^
	trace $@ $^

EXT_PATH.pel_shp_refused_set := descriptors
pel_shp_refused_set-libpd pel_shp_refused_set-pdlang:
	refused $@ $^ 'a `set` message into `shaper~` names its table at run time'

EXT_PATH.pel_sl_chain := descriptors
ORACLE_C.pel_sl_chain := changed_setup=src/control/changed.c slice_setup=src/control/slice.c
pel_sl_chain-libpd pel_sl_chain-pdlang: golden/libpd-c/pel_sl_chain.out
	exact $@ $^
	trace $@ $^

EXT_PATH.pel_sl_mix := descriptors
ORACLE_C.pel_sl_mix := slice_setup=src/control/slice.c
EXT_LIB.pel_sl_mix := 1
pel_sl_mix-libpd pel_sl_mix-pdlang: golden/libpd-c/pel_sl_mix.out
	exact $@ $^
	trace $@ $^

EXT_PATH.pel_sl_names_neg := descriptors
ORACLE_C.pel_sl_names_neg := slice_setup=src/control/slice.c
pel_sl_names_neg-libpd pel_sl_names_neg-pdlang: golden/libpd-c/pel_sl_names_neg.out
	exact $@ $^
	trace $@ $^

EXT_PATH.pel_sl_names_zero := descriptors
ORACLE_C.pel_sl_names_zero := slice_setup=src/control/slice.c
pel_sl_names_zero-libpd pel_sl_names_zero-pdlang: golden/libpd-c/pel_sl_names_zero.out
	exact $@ $^
	trace $@ $^

EXT_PATH.pel_sl_neg := descriptors
ORACLE_C.pel_sl_neg := slice_setup=src/control/slice.c
pel_sl_neg-libpd pel_sl_neg-pdlang: golden/libpd-c/pel_sl_neg.out
	exact $@ $^
	trace $@ $^

EXT_PATH.pel_sl_one := descriptors
ORACLE_C.pel_sl_one := slice_setup=src/control/slice.c
pel_sl_one-libpd pel_sl_one-pdlang: golden/libpd-c/pel_sl_one.out
	exact $@ $^
	trace $@ $^

EXT_PATH.pel_sl_pos := descriptors
ORACLE_C.pel_sl_pos := slice_setup=src/control/slice.c
pel_sl_pos-libpd pel_sl_pos-pdlang: golden/libpd-c/pel_sl_pos.out
	exact $@ $^
	trace $@ $^

EXT_PATH.pel_sl_post := descriptors
ORACLE_C.pel_sl_post := slice_setup=src/control/slice.c
pel_sl_post-libpd pel_sl_post-pdlang: golden/libpd-c/pel_sl_post.out
	exact $@ $^
	trace $@ $^

EXT_PATH.pel_sl_refused_rin := descriptors
pel_sl_refused_rin-libpd pel_sl_refused_rin-pdlang:
	refused $@ $^ 'a list of two or more floats into a C external whose outlets send lists of a length set by a message into another of its inlets'

EXT_PATH.pel_sl_rin_float := descriptors
ORACLE_C.pel_sl_rin_float := slice_setup=src/control/slice.c
pel_sl_rin_float-libpd pel_sl_rin_float-pdlang: golden/libpd-c/pel_sl_rin_float.out
	exact $@ $^
	trace $@ $^

EXT_PATH.pel_sl_rin_sym := descriptors
ORACLE_C.pel_sl_rin_sym := slice_setup=src/control/slice.c
pel_sl_rin_sym-libpd pel_sl_rin_sym-pdlang: golden/libpd-c/pel_sl_rin_sym.out
	exact $@ $^
	trace $@ $^

EXT_PATH.pel_sl_run := descriptors
ORACLE_C.pel_sl_run := slice_setup=src/control/slice.c
pel_sl_run-libpd pel_sl_run-pdlang: golden/libpd-c/pel_sl_run.out
	exact $@ $^
	trace $@ $^

EXT_PATH.pel_sl_zero := descriptors
ORACLE_C.pel_sl_zero := slice_setup=src/control/slice.c
pel_sl_zero-libpd pel_sl_zero-pdlang: golden/libpd-c/pel_sl_zero.out
	exact $@ $^
	trace $@ $^

EXT_PATH.pel_so_sort := descriptors
ORACLE_C.pel_so_sort := sort_setup=src/control/sort.c
pel_so_sort-libpd pel_so_sort-pdlang: golden/libpd-c/pel_so_sort.out
	exact $@ $^
	trace $@ $^

EXT_PATH.pel_sy_abs := descriptors
ORACLE_C.pel_sy_abs := rescale_setup=src/control/rescale.c
pel_sy_abs-libpd pel_sy_abs-pdlang: golden/libpd-c/pel_sy_abs.out
	exact $@ $^
	trace $@ $^

EXT_PATH.pel_sy_lfnoise_seed := descriptors
ORACLE_C.pel_sy_lfnoise_seed := lfnoise_tilde_setup=src/audio/lfnoise~.c
ORACLE_SHARED.pel_sy_lfnoise_seed := src/shared/random.c src/shared/magic.c
pel_sy_lfnoise_seed-libpd pel_sy_lfnoise_seed-pdlang: golden/libpd-c/pel_sy_lfnoise_seed.out
	exact $@ $^
	trace $@ $^

EXT_PATH.pel_sy_randhist_u := descriptors
ORACLE_C.pel_sy_randhist_u := setup_rand0x2ehist=src/control/rand.hist.c
ORACLE_SHARED.pel_sy_randhist_u := src/shared/random.c
pel_sy_randhist_u-libpd pel_sy_randhist_u-pdlang: golden/libpd-c/pel_sy_randhist_u.out
	exact $@ $^
	trace $@ $^

EXT_PATH.pel_sy_rescale_exp := descriptors
ORACLE_C.pel_sy_rescale_exp := rescale_setup=src/control/rescale.c
pel_sy_rescale_exp-libpd pel_sy_rescale_exp-pdlang: golden/libpd-c/pel_sy_rescale_exp.out
	exact $@ $^
	trace $@ $^

EXT_PATH.pel_sy_rescale_log := descriptors
ORACLE_C.pel_sy_rescale_log := rescale_setup=src/control/rescale.c
pel_sy_rescale_log-libpd pel_sy_rescale_log-pdlang: golden/libpd-c/pel_sy_rescale_log.out
	exact $@ $^
	trace $@ $^

EXT_PATH.pel_sy_white_seed := descriptors
ORACLE_C.pel_sy_white_seed := white_tilde_setup=src/audio/white~.c
ORACLE_SHARED.pel_sy_white_seed := src/shared/random.c
pel_sy_white_seed-libpd pel_sy_white_seed-pdlang: golden/libpd-c/pel_sy_white_seed.out
	exact $@ $^
	trace $@ $^

EXT_PATH.pel_sz_ffdelay := descriptors
ORACLE_C.pel_sz_ffdelay := ffdelay_tilde_setup=src/audio/ffdelay~.c
ORACLE_SHARED.pel_sz_ffdelay := src/shared/buffer.c src/shared/magic.c
pel_sz_ffdelay-libpd pel_sz_ffdelay-pdlang: golden/libpd-c/pel_sz_ffdelay.out
	exact $@ $^
	trace $@ $^

EXT_PATH.pel_sz_mov_avg := descriptors
ORACLE_C.pel_sz_mov_avg := setup_mov0x2eavg_tilde=src/audio/mov.avg~.c
pel_sz_mov_avg-libpd pel_sz_mov_avg-pdlang: golden/libpd-c/pel_sz_mov_avg.out
	exact $@ $^
	trace $@ $^

EXT_PATH.pel_sz_mov_rms := descriptors
ORACLE_C.pel_sz_mov_rms := setup_mov0x2erms_tilde=src/audio/mov.rms~.c
pel_sz_mov_rms-libpd pel_sz_mov_rms-pdlang: golden/libpd-c/pel_sz_mov_rms.out
	exact $@ $^
	trace $@ $^

EXT_PATH.pel_sz_randhist_100 := descriptors
ORACLE_C.pel_sz_randhist_100 := setup_rand0x2ehist=src/control/rand.hist.c
ORACLE_SHARED.pel_sz_randhist_100 := src/shared/random.c
pel_sz_randhist_100-libpd pel_sz_randhist_100-pdlang: golden/libpd-c/pel_sz_randhist_100.out
	exact $@ $^
	trace $@ $^

EXT_PATH.pel_sz_randhist_1000 := descriptors
ORACLE_C.pel_sz_randhist_1000 := setup_rand0x2ehist=src/control/rand.hist.c
ORACLE_SHARED.pel_sz_randhist_1000 := src/shared/random.c
pel_sz_randhist_1000-libpd pel_sz_randhist_1000-pdlang: golden/libpd-c/pel_sz_randhist_1000.out
	exact $@ $^
	trace $@ $^

EXT_PATH.pel_sz_randhist_eq := descriptors
ORACLE_C.pel_sz_randhist_eq := setup_rand0x2ehist=src/control/rand.hist.c
ORACLE_SHARED.pel_sz_randhist_eq := src/shared/random.c
pel_sz_randhist_eq-libpd pel_sz_randhist_eq-pdlang: golden/libpd-c/pel_sz_randhist_eq.out
	exact $@ $^
	trace $@ $^

EXT_PATH.pel_sz_randhist_size := descriptors
ORACLE_C.pel_sz_randhist_size := setup_rand0x2ehist=src/control/rand.hist.c
ORACLE_SHARED.pel_sz_randhist_size := src/shared/random.c
pel_sz_randhist_size-libpd pel_sz_randhist_size-pdlang: golden/libpd-c/pel_sz_randhist_size.out
	exact $@ $^
	trace $@ $^

EXT_PATH.pel_sz_refused_randf_n := descriptors
pel_sz_refused_randf_n-libpd pel_sz_refused_randf_n-pdlang:
	refused $@ $^ 'has the flag `-n` at creation argument 2: with it the constructor of `rand.f` makes other lets, or its outlets send other messages'

EXT_PATH.pel_sz_refused_randi_n := descriptors
pel_sz_refused_randi_n-libpd pel_sz_refused_randi_n-pdlang:
	refused $@ $^ 'has the flag `-n` at creation argument 2: with it the constructor of `rand.i` makes other lets, or its outlets send other messages'

EXT_PATH.pel_t_d1 := descriptors
ORACLE_C.pel_t_d1 := setup_canvas0x2esetname=src/control/canvas.setname.c pel_prefix_setup=tests/suite/prefix.c
pel_t_d1-libpd pel_t_d1-pdlang: golden/libpd-c/pel_t_d1.out
	exact $@ $^
	trace $@ $^

EXT_PATH.pel_t_d2 := descriptors
ORACLE_C.pel_t_d2 := setup_canvas0x2esetname=src/control/canvas.setname.c
pel_t_d2-libpd pel_t_d2-pdlang: golden/libpd-c/pel_t_d2.out
	exact $@ $^
	trace $@ $^

EXT_PATH.pel_t_refused_clear := descriptors
pel_t_refused_clear-libpd pel_t_refused_clear-pdlang:
	refused $@ $^ '`clear` from `msg` ('

EXT_PATH.pel_t_refused_connect := descriptors
pel_t_refused_connect-libpd pel_t_refused_connect-pdlang:
	refused $@ $^ '`connect` sent to the canvas name `pelt-c` (an editing method'

EXT_PATH.pel_t_refused_nomethod := descriptors
pel_t_refused_nomethod-libpd pel_t_refused_nomethod-pdlang:
	refused $@ $^ 'Pd posts `canvas: no method for '\''vis_size'\''`'

EXT_PATH.pel_t_refused_obj := descriptors
pel_t_refused_obj-libpd pel_t_refused_obj-pdlang:
	refused $@ $^ '`obj` from `msg` ('

EXT_PATH.pel_t_refused_wired := descriptors
pel_t_refused_wired-libpd pel_t_refused_wired-pdlang:
	refused $@ $^ 'its `name`, `depth` and `mode` methods re-bind the canvas name while the patch runs'

EXT_PATH.pel_tb_abs := descriptors
ORACLE_C.pel_tb_abs := tabreader_tilde_setup=src/audio/tabreader~.c
ORACLE_SHARED.pel_tb_abs := src/shared/buffer.c
pel_tb_abs-libpd pel_tb_abs-pdlang: golden/libpd-c/pel_tb_abs.out
	exact $@ $^
	trace $@ $^

EXT_PATH.pel_tb_arr := descriptors
ORACLE_C.pel_tb_arr := tabreader_tilde_setup=src/audio/tabreader~.c
ORACLE_SHARED.pel_tb_arr := src/shared/buffer.c
pel_tb_arr-libpd pel_tb_arr-pdlang: golden/libpd-c/pel_tb_arr.out
	exact $@ $^
	trace $@ $^

EXT_PATH.pel_tb_ch := descriptors
ORACLE_C.pel_tb_ch := tabreader_tilde_setup=src/audio/tabreader~.c
ORACLE_SHARED.pel_tb_ch := src/shared/buffer.c
pel_tb_ch-libpd pel_tb_ch-pdlang: golden/libpd-c/pel_tb_ch.out
	exact $@ $^
	trace $@ $^

EXT_PATH.pel_tb_ctl := descriptors
ORACLE_C.pel_tb_ctl := tabreader_setup=src/control/tabreader.c
ORACLE_SHARED.pel_tb_ctl := src/shared/buffer.c
pel_tb_ctl-libpd pel_tb_ctl-pdlang: golden/libpd-c/pel_tb_ctl.out
	exact $@ $^
	trace $@ $^

EXT_PATH.pel_tb_lib_reader := descriptors
ORACLE_C.pel_tb_lib_reader := tabreader_tilde_setup=src/audio/tabreader~.c
ORACLE_SHARED.pel_tb_lib_reader := src/shared/buffer.c
EXT_LIB.pel_tb_lib_reader := 1
pel_tb_lib_reader-libpd pel_tb_lib_reader-pdlang: golden/libpd-c/pel_tb_lib_reader.out
	exact $@ $^
	trace $@ $^

EXT_PATH.pel_tb_ord_abs := descriptors
ORACLE_C.pel_tb_ord_abs := tabreader_tilde_setup=src/audio/tabreader~.c
ORACLE_SHARED.pel_tb_ord_abs := src/shared/buffer.c
pel_tb_ord_abs-libpd pel_tb_ord_abs-pdlang: golden/libpd-c/pel_tb_ord_abs.out
	exact $@ $^
	trace $@ $^

EXT_PATH.pel_tb_ord_cf2 := descriptors
ORACLE_C.pel_tb_ord_cf2 := setup_conv0x2efilt_tilde=src/audio/conv.filt~.c
ORACLE_SHARED.pel_tb_ord_cf2 := src/shared/buffer.c
pel_tb_ord_cf2-libpd pel_tb_ord_cf2-pdlang: golden/libpd-c/pel_tb_ord_cf2.out
	exact $@ $^
	trace $@ $^

EXT_PATH.pel_tb_ord_deep := descriptors
ORACLE_C.pel_tb_ord_deep := tabreader_tilde_setup=src/audio/tabreader~.c
ORACLE_SHARED.pel_tb_ord_deep := src/shared/buffer.c
pel_tb_ord_deep-libpd pel_tb_ord_deep-pdlang: golden/libpd-c/pel_tb_ord_deep.out
	exact $@ $^
	trace $@ $^

EXT_PATH.pel_tb_ord_empty := descriptors
ORACLE_C.pel_tb_ord_empty := tabreader_tilde_setup=src/audio/tabreader~.c
ORACLE_SHARED.pel_tb_ord_empty := src/shared/buffer.c
pel_tb_ord_empty-libpd pel_tb_ord_empty-pdlang: golden/libpd-c/pel_tb_ord_empty.out
	exact $@ $^
	trace $@ $^

EXT_PATH.pel_tb_ord_pre2 := descriptors
ORACLE_C.pel_tb_ord_pre2 := tabreader_tilde_setup=src/audio/tabreader~.c
ORACLE_SHARED.pel_tb_ord_pre2 := src/shared/buffer.c
pel_tb_ord_pre2-libpd pel_tb_ord_pre2-pdlang: golden/libpd-c/pel_tb_ord_pre2.out
	exact $@ $^
	trace $@ $^

EXT_PATH.pel_tb_ord_two := descriptors
ORACLE_C.pel_tb_ord_two := tabreader_tilde_setup=src/audio/tabreader~.c
ORACLE_SHARED.pel_tb_ord_two := src/shared/buffer.c
pel_tb_ord_two-libpd pel_tb_ord_two-pdlang: golden/libpd-c/pel_tb_ord_two.out
	exact $@ $^
	trace $@ $^

EXT_PATH.pel_tb_pre_ctl := descriptors
ORACLE_C.pel_tb_pre_ctl := tabreader_setup=src/control/tabreader.c
ORACLE_SHARED.pel_tb_pre_ctl := src/shared/buffer.c
pel_tb_pre_ctl-libpd pel_tb_pre_ctl-pdlang: golden/libpd-c/pel_tb_pre_ctl.out
	exact $@ $^
	trace $@ $^

EXT_PATH.pel_tb_pre_sig := descriptors
ORACLE_C.pel_tb_pre_sig := tabreader_tilde_setup=src/audio/tabreader~.c
ORACLE_SHARED.pel_tb_pre_sig := src/shared/buffer.c
pel_tb_pre_sig-libpd pel_tb_pre_sig-pdlang: golden/libpd-c/pel_tb_pre_sig.out
	exact $@ $^
	trace $@ $^

EXT_PATH.pel_tb_refused_channel := descriptors
pel_tb_refused_channel-libpd pel_tb_refused_channel-pdlang:
	refused $@ $^ 'a `channel` message into `tabreader` names its table at run time'

EXT_PATH.pel_tb_refused_noname := descriptors
pel_tb_refused_noname-libpd pel_tb_refused_noname-pdlang:
	refused $@ $^ 'which no table of the patch is'

EXT_PATH.pel_tb_refused_set := descriptors
pel_tb_refused_set-libpd pel_tb_refused_set-pdlang:
	refused $@ $^ 'a `set` message into `tabreader~` names its table at run time'

EXT_PATH.pel_tb_refused_written := descriptors
pel_tb_refused_written-libpd pel_tb_refused_written-pdlang:
	refused $@ $^ 'writes at run time: it writes the table'

EXT_PATH.pel_u_pluck_clear := descriptors
ORACLE_C.pel_u_pluck_clear := pluck_tilde_setup=src/audio/pluck~.c
ORACLE_SHARED.pel_u_pluck_clear := src/shared/random.c src/shared/magic.c
pel_u_pluck_clear-libpd pel_u_pluck_clear-pdlang: golden/libpd-c/pel_u_pluck_clear.out
	exact $@ $^
	trace $@ $^

EXT_PATH.pel_u_pluck_float := descriptors
ORACLE_C.pel_u_pluck_float := pluck_tilde_setup=src/audio/pluck~.c
ORACLE_SHARED.pel_u_pluck_float := src/shared/random.c src/shared/magic.c
pel_u_pluck_float-libpd pel_u_pluck_float-pdlang: golden/libpd-c/pel_u_pluck_float.out
	exact $@ $^
	trace $@ $^

EXT_PATH.pel_u_pluck_list := descriptors
ORACLE_C.pel_u_pluck_list := pluck_tilde_setup=src/audio/pluck~.c
ORACLE_SHARED.pel_u_pluck_list := src/shared/random.c src/shared/magic.c
pel_u_pluck_list-libpd pel_u_pluck_list-pdlang: golden/libpd-c/pel_u_pluck_list.out
	exact $@ $^
	trace $@ $^

EXT_PATH.pel_u_pluck_midi := descriptors
ORACLE_C.pel_u_pluck_midi := pluck_tilde_setup=src/audio/pluck~.c
ORACLE_SHARED.pel_u_pluck_midi := src/shared/random.c src/shared/magic.c
pel_u_pluck_midi-libpd pel_u_pluck_midi-pdlang: golden/libpd-c/pel_u_pluck_midi.out
	exact $@ $^
	trace $@ $^

EXT_PATH.pel_unm_any := descriptors
ORACLE_C.pel_unm_any := unmerge_setup=src/control/unmerge.c
pel_unm_any-libpd pel_unm_any-pdlang: golden/libpd-c/pel_unm_any.out
	exact $@ $^
	trace $@ $^

EXT_PATH.pel_unm_chain := descriptors
ORACLE_C.pel_unm_chain := unmerge_setup=src/control/unmerge.c changed_setup=src/control/changed.c
pel_unm_chain-libpd pel_unm_chain-pdlang: golden/libpd-c/pel_unm_chain.out
	exact $@ $^
	trace $@ $^

EXT_PATH.pel_unm_mix := descriptors
ORACLE_C.pel_unm_mix := unmerge_setup=src/control/unmerge.c
EXT_LIB.pel_unm_mix := 1
pel_unm_mix-libpd pel_unm_mix-pdlang: golden/libpd-c/pel_unm_mix.out
	exact $@ $^
	trace $@ $^

EXT_PATH.pel_unm_one := descriptors
ORACLE_C.pel_unm_one := unmerge_setup=src/control/unmerge.c
pel_unm_one-libpd pel_unm_one-pdlang: golden/libpd-c/pel_unm_one.out
	exact $@ $^
	trace $@ $^

EXT_PATH.pel_unm_run := descriptors
ORACLE_C.pel_unm_run := unmerge_setup=src/control/unmerge.c
pel_unm_run-libpd pel_unm_run-pdlang: golden/libpd-c/pel_unm_run.out
	exact $@ $^
	trace $@ $^

EXT_PATH.pel_unm_six := descriptors
ORACLE_C.pel_unm_six := unmerge_setup=src/control/unmerge.c
pel_unm_six-libpd pel_unm_six-pdlang: golden/libpd-c/pel_unm_six.out
	exact $@ $^
	trace $@ $^

EXT_PATH.pel_v_changed := descriptors
ORACLE_C.pel_v_changed := changed_setup=src/control/changed.c
pel_v_changed-libpd pel_v_changed-pdlang: golden/libpd-c/pel_v_changed.out
	exact $@ $^
	trace $@ $^

EXT_PATH.pel_v_chg_out1 := descriptors
ORACLE_C.pel_v_chg_out1 := changed_setup=src/control/changed.c
pel_v_chg_out1-libpd pel_v_chg_out1-pdlang: golden/libpd-c/pel_v_chg_out1.out
	exact $@ $^
	trace $@ $^

EXT_PATH.pel_v_op := descriptors
ORACLE_C.pel_v_op := op_setup=src/control/op.c
pel_v_op-libpd pel_v_op-pdlang: golden/libpd-c/pel_v_op.out
	exact $@ $^
	trace $@ $^

EXT_PATH.pel_v_op_nomethod := descriptors
ORACLE_C.pel_v_op_nomethod := op_setup=src/control/op.c
pel_v_op_nomethod-libpd pel_v_op_nomethod-pdlang: golden/libpd-c/pel_v_op_nomethod.out
	exact $@ $^
	trace $@ $^

EXT_PATH.pel_v_pack2 := descriptors
ORACLE_C.pel_v_pack2 := pack2_setup=src/control/pack2.c
pel_v_pack2-libpd pel_v_pack2-pdlang: golden/libpd-c/pel_v_pack2.out
	exact $@ $^
	trace $@ $^

EXT_PATH.pel_v_pack2_bang := descriptors
ORACLE_C.pel_v_pack2_bang := pack2_setup=src/control/pack2.c
pel_v_pack2_bang-libpd pel_v_pack2_bang-pdlang: golden/libpd-c/pel_v_pack2_bang.out
	exact $@ $^
	trace $@ $^

EXT_PATH.pel_v_refused_selector_main := descriptors
pel_v_refused_selector_main-libpd pel_v_refused_selector_main-pdlang:
	refused $@ $^ 'a message into a C external other than a bang, a float, a list of floats'

EXT_PATH.pel_v_selector := descriptors
ORACLE_C.pel_v_selector := selector_setup=src/control/selector.c
pel_v_selector-libpd pel_v_selector-pdlang: golden/libpd-c/pel_v_selector.out
	exact $@ $^
	trace $@ $^

EXT_PATH.pel_w2d_abs := descriptors
ORACLE_C.pel_w2d_abs := wt2d_tilde_setup=src/audio/wt2d~.c
ORACLE_SHARED.pel_w2d_abs := src/shared/buffer.c src/shared/magic.c
pel_w2d_abs-libpd pel_w2d_abs-pdlang: golden/libpd-c/pel_w2d_abs.out
	exact $@ $^
	trace $@ $^

EXT_PATH.pel_w2d_arr := descriptors
ORACLE_C.pel_w2d_arr := wt2d_tilde_setup=src/audio/wt2d~.c
ORACLE_SHARED.pel_w2d_arr := src/shared/buffer.c src/shared/magic.c
pel_w2d_arr-libpd pel_w2d_arr-pdlang: golden/libpd-c/pel_w2d_arr.out
	exact $@ $^
	trace $@ $^

EXT_PATH.pel_w2d_inlets := descriptors
ORACLE_C.pel_w2d_inlets := wt2d_tilde_setup=src/audio/wt2d~.c
ORACLE_SHARED.pel_w2d_inlets := src/shared/buffer.c src/shared/magic.c
pel_w2d_inlets-libpd pel_w2d_inlets-pdlang: golden/libpd-c/pel_w2d_inlets.out
	exact $@ $^
	trace $@ $^

EXT_PATH.pel_w2d_lib_xfade := descriptors
ORACLE_C.pel_w2d_lib_xfade := wt2d_tilde_setup=src/audio/wt2d~.c
ORACLE_SHARED.pel_w2d_lib_xfade := src/shared/buffer.c src/shared/magic.c
EXT_LIB.pel_w2d_lib_xfade := 1
pel_w2d_lib_xfade-libpd pel_w2d_lib_xfade-pdlang: golden/libpd-c/pel_w2d_lib_xfade.out
	exact $@ $^
	trace $@ $^

EXT_PATH.pel_w2d_lin := descriptors
ORACLE_C.pel_w2d_lin := wt2d_tilde_setup=src/audio/wt2d~.c
ORACLE_SHARED.pel_w2d_lin := src/shared/buffer.c src/shared/magic.c
pel_w2d_lin-libpd pel_w2d_lin-pdlang: golden/libpd-c/pel_w2d_lin.out
	exact $@ $^
	trace $@ $^

EXT_PATH.pel_w2d_n := descriptors
ORACLE_C.pel_w2d_n := wt2d_tilde_setup=src/audio/wt2d~.c
ORACLE_SHARED.pel_w2d_n := src/shared/buffer.c src/shared/magic.c
pel_w2d_n-libpd pel_w2d_n-pdlang: golden/libpd-c/pel_w2d_n.out
	exact $@ $^
	trace $@ $^

EXT_PATH.pel_w2d_phase := descriptors
ORACLE_C.pel_w2d_phase := wt2d_tilde_setup=src/audio/wt2d~.c
ORACLE_SHARED.pel_w2d_phase := src/shared/buffer.c src/shared/magic.c
pel_w2d_phase-libpd pel_w2d_phase-pdlang: golden/libpd-c/pel_w2d_phase.out
	exact $@ $^
	trace $@ $^

EXT_PATH.pel_w2d_refused_mc := descriptors
pel_w2d_refused_mc-libpd pel_w2d_refused_mc-pdlang:
	refused $@ $^ 'has the flag `-mc` with 2 floats after it at creation argument 1: Pd'\''s `dsp` makes the output of `wt2d~` multichannel'

EXT_PATH.pel_w2d_refused_n := descriptors
pel_w2d_refused_n-libpd pel_w2d_refused_n-pdlang:
	refused $@ $^ 'a `n` message into `wt2d~` calls a C function that reads two floats'

EXT_PATH.pel_w2d_refused_table := descriptors
pel_w2d_refused_table-libpd pel_w2d_refused_table-pdlang:
	refused $@ $^ 'a `table` message into `wt2d~` names its table at run time'

EXT_PATH.pel_w2d_set := descriptors
ORACLE_C.pel_w2d_set := wt2d_tilde_setup=src/audio/wt2d~.c
ORACLE_SHARED.pel_w2d_set := src/shared/buffer.c src/shared/magic.c
pel_w2d_set-libpd pel_w2d_set-pdlang: golden/libpd-c/pel_w2d_set.out
	exact $@ $^
	trace $@ $^

EXT_PATH.pel_w_bandpass_freq1 := descriptors
ORACLE_C.pel_w_bandpass_freq1 := bandpass_tilde_setup=src/audio/bandpass~.c
ORACLE_SHARED.pel_w_bandpass_freq1 := src/shared/magic.c
pel_w_bandpass_freq1-libpd pel_w_bandpass_freq1-pdlang: golden/libpd-c/pel_w_bandpass_freq1.out
	exact $@ $^
	trace $@ $^

EXT_PATH.pel_w_bandpass_refused_freq := descriptors
pel_w_bandpass_refused_freq-libpd pel_w_bandpass_refused_freq-pdlang:
	refused $@ $^ 'a `freq` message of 2 atoms into `bandpass~ 1000 1`: Pd'\''s `dsp` makes the output of `bandpass~` multichannel'

EXT_PATH.pel_w_ffdelay_refused_args := descriptors
pel_w_ffdelay_refused_args-libpd pel_w_ffdelay_refused_args-pdlang:
	refused $@ $^ '`ffdelay~ 10 20` has 2 float creation arguments: Pd'\''s `dsp` makes the output of `ffdelay~` multichannel'

EXT_PATH.pel_w_ffdelay_refused_rtime := descriptors
pel_w_ffdelay_refused_rtime-libpd pel_w_ffdelay_refused_rtime-pdlang:
	refused $@ $^ 'a `time` message of 2 atoms into `ffdelay~ 10`: Pd'\''s `dsp` makes the output of `ffdelay~` multichannel'

EXT_PATH.pel_w_ffdelay_refused_time := descriptors
pel_w_ffdelay_refused_time-libpd pel_w_ffdelay_refused_time-pdlang:
	refused $@ $^ 'a `time` message of 2 atoms into `ffdelay~ 10`: Pd'\''s `dsp` makes the output of `ffdelay~` multichannel'

EXT_PATH.pel_w_ffdelay_sig2 := descriptors
ORACLE_C.pel_w_ffdelay_sig2 := ffdelay_tilde_setup=src/audio/ffdelay~.c
ORACLE_SHARED.pel_w_ffdelay_sig2 := src/shared/buffer.c src/shared/magic.c
pel_w_ffdelay_sig2-libpd pel_w_ffdelay_sig2-pdlang: golden/libpd-c/pel_w_ffdelay_sig2.out
	exact $@ $^
	trace $@ $^

EXT_PATH.pel_w_formant_cf1 := descriptors
ORACLE_C.pel_w_formant_cf1 := formant_tilde_setup=src/audio/formant~.c
ORACLE_SHARED.pel_w_formant_cf1 := src/shared/buffer.c src/shared/magic.c
pel_w_formant_cf1-libpd pel_w_formant_cf1-pdlang: golden/libpd-c/pel_w_formant_cf1.out
	exact $@ $^
	trace $@ $^

EXT_PATH.pel_w_formant_refused_cf := descriptors
pel_w_formant_refused_cf-libpd pel_w_formant_refused_cf-pdlang:
	refused $@ $^ 'a `cf` message of 2 atoms into `formant~ 220`: Pd'\''s `dsp` makes the output of `formant~` multichannel'

EXT_PATH.pel_w_get_arg1 := descriptors
ORACLE_C.pel_w_get_arg1 := get_tilde_setup=src/audio/get~.c
pel_w_get_arg1-libpd pel_w_get_arg1-pdlang: golden/libpd-c/pel_w_get_arg1.out
	exact $@ $^
	trace $@ $^

EXT_PATH.pel_w_get_refused_args := descriptors
pel_w_get_refused_args-libpd pel_w_get_refused_args-pdlang:
	refused $@ $^ '`get~ 1 2` has 2 float creation arguments: Pd'\''s `dsp` makes the output of `get~` multichannel'

EXT_PATH.pel_w_paf_cf1 := descriptors
ORACLE_C.pel_w_paf_cf1 := paf_tilde_setup=src/audio/paf~.c
ORACLE_SHARED.pel_w_paf_cf1 := src/shared/buffer.c src/shared/magic.c
pel_w_paf_cf1-libpd pel_w_paf_cf1-pdlang: golden/libpd-c/pel_w_paf_cf1.out
	exact $@ $^
	trace $@ $^

EXT_PATH.pel_w_paf_refused_cf := descriptors
pel_w_paf_refused_cf-libpd pel_w_paf_refused_cf-pdlang:
	refused $@ $^ 'a `cf` message of 2 atoms into `paf~ 220`: Pd'\''s `dsp` makes the output of `paf~` multichannel'

EXT_PATH.pel_w_saw_list1 := descriptors
ORACLE_C.pel_w_saw_list1 := saw_tilde_setup=src/audio/saw~.c
ORACLE_SHARED.pel_w_saw_list1 := src/shared/magic.c
pel_w_saw_list1-libpd pel_w_saw_list1-pdlang: golden/libpd-c/pel_w_saw_list1.out
	exact $@ $^
	trace $@ $^

EXT_PATH.pel_w_saw_refused_list := descriptors
pel_w_saw_refused_list-libpd pel_w_saw_refused_list-pdlang:
	refused $@ $^ 'a `list` message of 2 atoms into `saw~`: Pd'\''s `dsp` makes the output of `saw~` multichannel'

EXT_PATH.pel_w_tempo_refused_tempo := descriptors
pel_w_tempo_refused_tempo-libpd pel_w_tempo_refused_tempo-pdlang:
	refused $@ $^ 'a `tempo` message of 2 atoms into `tempo~`: Pd'\''s `dsp` makes the output of `tempo~` multichannel'

EXT_PATH.pel_w_tempo_tempo1 := descriptors
ORACLE_C.pel_w_tempo_tempo1 := tempo_tilde_setup=src/audio/tempo~.c
ORACLE_SHARED.pel_w_tempo_tempo1 := src/shared/random.c src/shared/magic.c
pel_w_tempo_tempo1-libpd pel_w_tempo_tempo1-pdlang: golden/libpd-c/pel_w_tempo_tempo1.out
	exact $@ $^
	trace $@ $^

EXT_PATH.pel_wt_abs := descriptors
ORACLE_C.pel_wt_abs := wavetable_tilde_setup=src/audio/wavetable~.c
ORACLE_SHARED.pel_wt_abs := src/shared/buffer.c src/shared/magic.c
pel_wt_abs-libpd pel_wt_abs-pdlang: golden/libpd-c/pel_wt_abs.out
	exact $@ $^
	trace $@ $^

EXT_PATH.pel_wt_alias := descriptors
ORACLE_C.pel_wt_alias := wt_tilde_setup=src/aliases/wt~.c
ORACLE_SHARED.pel_wt_alias := src/shared/buffer.c src/shared/magic.c
pel_wt_alias-libpd pel_wt_alias-pdlang: golden/libpd-c/pel_wt_alias.out
	exact $@ $^
	trace $@ $^

EXT_PATH.pel_wt_arr := descriptors
ORACLE_C.pel_wt_arr := wavetable_tilde_setup=src/audio/wavetable~.c
ORACLE_SHARED.pel_wt_arr := src/shared/buffer.c src/shared/magic.c
pel_wt_arr-libpd pel_wt_arr-pdlang: golden/libpd-c/pel_wt_arr.out
	exact $@ $^
	trace $@ $^

EXT_PATH.pel_wt_inlets := descriptors
ORACLE_C.pel_wt_inlets := wavetable_tilde_setup=src/audio/wavetable~.c
ORACLE_SHARED.pel_wt_inlets := src/shared/buffer.c src/shared/magic.c
pel_wt_inlets-libpd pel_wt_inlets-pdlang: golden/libpd-c/pel_wt_inlets.out
	exact $@ $^
	trace $@ $^

EXT_PATH.pel_wt_phase := descriptors
ORACLE_C.pel_wt_phase := wavetable_tilde_setup=src/audio/wavetable~.c
ORACLE_SHARED.pel_wt_phase := src/shared/buffer.c src/shared/magic.c
pel_wt_phase-libpd pel_wt_phase-pdlang: golden/libpd-c/pel_wt_phase.out
	exact $@ $^
	trace $@ $^

EXT_PATH.pel_wt_refused_mc := descriptors
pel_wt_refused_mc-libpd pel_wt_refused_mc-pdlang:
	refused $@ $^ 'has the flag `-mc` with 2 floats after it at creation argument 1: Pd'\''s `dsp` makes the output of `wavetable~` multichannel'

EXT_PATH.pel_wt_refused_table := descriptors
pel_wt_refused_table-libpd pel_wt_refused_table-pdlang:
	refused $@ $^ 'a `table` message into `wavetable~` names its table at run time'

EXT_PATH.pel_wt_set := descriptors
ORACLE_C.pel_wt_set := wavetable_tilde_setup=src/audio/wavetable~.c
ORACLE_SHARED.pel_wt_set := src/shared/buffer.c src/shared/magic.c
pel_wt_set-libpd pel_wt_set-pdlang: golden/libpd-c/pel_wt_set.out
	exact $@ $^
	trace $@ $^

EXT_PATH.pel_wt_sig := descriptors
ORACLE_C.pel_wt_sig := wavetable_tilde_setup=src/audio/wavetable~.c
ORACLE_SHARED.pel_wt_sig := src/shared/buffer.c src/shared/magic.c
pel_wt_sig-libpd pel_wt_sig-pdlang: golden/libpd-c/pel_wt_sig.out
	exact $@ $^
	trace $@ $^

EXT_PATH.pel_x_group_n1 := descriptors
ORACLE_C.pel_x_group_n1 := group_tilde_setup=src/audio/group~.c
pel_x_group_n1-libpd pel_x_group_n1-pdlang: golden/libpd-c/pel_x_group_n1.out
	exact $@ $^
	trace $@ $^

EXT_PATH.pel_x_group_refused_n := descriptors
pel_x_group_refused_n-libpd pel_x_group_refused_n-pdlang:
	refused $@ $^ 'a `n` message of first atom 2 into `group~`: Pd'\''s `dsp` makes the output of `group~` multichannel after one whose first atom is above 1'

EXT_PATH.pel_x_mtx_outs1 := descriptors
ORACLE_C.pel_x_mtx_outs1 := setup_mtx0x2emc_tilde=src/audio/mtx.mc~.c
pel_x_mtx_outs1-libpd pel_x_mtx_outs1-pdlang: golden/libpd-c/pel_x_mtx_outs1.out
	exact $@ $^
	trace $@ $^

EXT_PATH.pel_x_mtx_refused_outs := descriptors
pel_x_mtx_refused_outs-libpd pel_x_mtx_refused_outs-pdlang:
	refused $@ $^ 'a `outs` message of first atom 2 into `mtx.mc~`: Pd'\''s `dsp` makes the output of `mtx.mc~` multichannel after one whose first atom is above 1'

EXT_PATH.pel_x_repeat_refused_arg := descriptors
pel_x_repeat_refused_arg-libpd pel_x_repeat_refused_arg-pdlang:
	refused $@ $^ '`repeat~ 4` has creation argument 0 of 4: Pd'\''s `dsp` makes the output of `repeat~` multichannel for a value above 1'

EXT_PATH.pel_x_repeat_refused_float := descriptors
pel_x_repeat_refused_float-libpd pel_x_repeat_refused_float-pdlang:
	refused $@ $^ 'the float method of a C external is not lowered yet'

EXT_PATH.pel_x_white_ch1 := descriptors
ORACLE_C.pel_x_white_ch1 := white_tilde_setup=src/audio/white~.c
ORACLE_SHARED.pel_x_white_ch1 := src/shared/random.c
pel_x_white_ch1-libpd pel_x_white_ch1-pdlang: golden/libpd-c/pel_x_white_ch1.out
	exact $@ $^
	trace $@ $^

EXT_PATH.pel_x_white_refused_ch := descriptors
pel_x_white_refused_ch-libpd pel_x_white_refused_ch-pdlang:
	refused $@ $^ 'a `ch` message of first atom 2 into `white~`: Pd'\''s `dsp` makes the output of `white~` multichannel after one whose first atom is above 1'

EXT_PATH.pel_x_white_refused_rtch := descriptors
pel_x_white_refused_rtch-libpd pel_x_white_refused_rtch-pdlang:
	refused $@ $^ 'a `ch` message whose first atom is a run-time value pdlang does not bound into `white~`'

EXT_PATH.pel_x_xselect_refused_n := descriptors
pel_x_xselect_refused_n-libpd pel_x_xselect_refused_n-pdlang:
	refused $@ $^ '`xselect.mc~ -n 2` has the flag `-n` with 2 after it at creation argument 0: it sets what a `n` message does, and Pd'\''s `dsp` makes the output of `xselect.mc~` multichannel after one whose first atom is above 1'

EXT_PATH.pel_xg_gate := descriptors
ORACLE_C.pel_xg_gate := xgate_tilde_setup=src/audio/xgate~.c
ORACLE_SHARED.pel_xg_gate := src/shared/buffer.c
pel_xg_gate-libpd pel_xg_gate-pdlang: golden/libpd-c/pel_xg_gate.out
	exact $@ $^
	trace $@ $^

EXT_PATH.pel_xm_args := descriptors
ORACLE_C.pel_xm_args := xmod_tilde_setup=src/audio/xmod~.c sine_tilde_setup=src/audio/sine~.c
ORACLE_SHARED.pel_xm_args := src/shared/buffer.c src/shared/magic.c
pel_xm_args-libpd pel_xm_args-pdlang: golden/libpd-c/pel_xm_args.out
	exact $@ $^
	trace $@ $^

EXT_PATH.pel_xm_fm := descriptors
ORACLE_C.pel_xm_fm := xmod_tilde_setup=src/audio/xmod~.c fm_tilde_setup=src/audio/fm~.c
ORACLE_SHARED.pel_xm_fm := src/shared/buffer.c
pel_xm_fm-libpd pel_xm_fm-pdlang: golden/libpd-c/pel_xm_fm.out
	exact $@ $^
	trace $@ $^

EXT_PATH.pel_xm_refused_alone := descriptors
pel_xm_refused_alone-libpd pel_xm_refused_alone-pdlang:
	refused $@ $^ '`xmod~` reads the table `init_sine_table` makes (its descriptor'\''s `needs` line), which its own code never makes, and no box of the patch is of one of the 27 classes that make it'

EXT_PATH.pel_xm_refused_pm := descriptors
pel_xm_refused_pm-libpd pel_xm_refused_pm-pdlang:
	refused $@ $^ 'has the symbol `-pm` at creation argument 0: its descriptor'\''s `inlet_scalars` entry of inlet 1 (`arg1`) reads a creation argument at or after it as a float, measured with float arguments only'

EXT_PATH.pel_xs_sel := descriptors
ORACLE_C.pel_xs_sel := xselect_tilde_setup=src/audio/xselect~.c
ORACLE_SHARED.pel_xs_sel := src/shared/buffer.c
pel_xs_sel-libpd pel_xs_sel-pdlang: golden/libpd-c/pel_xs_sel.out
	exact $@ $^
	trace $@ $^

EXT_PATH.pel_y_chance_refused_6 := descriptors
pel_y_chance_refused_6-libpd pel_y_chance_refused_6-pdlang:
	refused $@ $^ 'creation arguments (6) are not covered by the descriptor of `chance`'

EXT_PATH.pel_y_chance_t_refused_6 := descriptors
pel_y_chance_t_refused_6-libpd pel_y_chance_t_refused_6-pdlang:
	refused $@ $^ 'creation arguments (6) are not covered by the descriptor of `chance~`'

EXT_PATH.pel_y_limit_refused_2 := descriptors
pel_y_limit_refused_2-libpd pel_y_limit_refused_2-pdlang:
	refused $@ $^ 'creation arguments (2) give `limit 100 1` the lets'

EXT_PATH.pel_y_match_refused_6 := descriptors
pel_y_match_refused_6-libpd pel_y_match_refused_6-pdlang:
	refused $@ $^ 'creation arguments (6) are not covered by the descriptor of `match~`'

EXT_PATH.pel_y_mtx_refused_2 := descriptors
pel_y_mtx_refused_2-libpd pel_y_mtx_refused_2-pdlang:
	refused $@ $^ '`mtx~ 2` has creation argument 0 of 2: the constructor of `mtx~` makes other lets for it'

EXT_PATH.pel_y_pack2_refused_9 := descriptors
pel_y_pack2_refused_9-libpd pel_y_pack2_refused_9-pdlang:
	refused $@ $^ 'creation arguments (9) are not covered by the descriptor of `pack2`'

EXT_PATH.pel_y_routeall_refused_6 := descriptors
pel_y_routeall_refused_6-libpd pel_y_routeall_refused_6-pdlang:
	refused $@ $^ 'creation arguments (6) are not covered by the descriptor of `routeall`'

EXT_PATH.pel_y_spread_refused_2_3 := descriptors
pel_y_spread_refused_2_3-libpd pel_y_spread_refused_2_3-pdlang:
	refused $@ $^ '`spread~ 2 3` has creation argument 1 of 3: the constructor of `spread~` makes other lets for it'

EXT_PATH.pel_y_spread_refused_3_2 := descriptors
pel_y_spread_refused_3_2-libpd pel_y_spread_refused_3_2-pdlang:
	refused $@ $^ '`spread~ 3 2` has creation argument 0 of 3: the constructor of `spread~` makes other lets for it'

EXT_PATH.pel_yl_delace_3 := descriptors
ORACLE_C.pel_yl_delace_3 := delace_setup=src/control/delace.c
pel_yl_delace_3-libpd pel_yl_delace_3-pdlang: golden/libpd-c/pel_yl_delace_3.out
	exact $@ $^
	trace $@ $^

EXT_PATH.pel_yl_listspread_1 := descriptors
ORACLE_C.pel_yl_listspread_1 := listspread_setup=src/control/listspread.c
pel_yl_listspread_1-libpd pel_yl_listspread_1-pdlang: golden/libpd-c/pel_yl_listspread_1.out
	exact $@ $^
	trace $@ $^

EXT_PATH.pel_yl_listspread_4 := descriptors
ORACLE_C.pel_yl_listspread_4 := listspread_setup=src/control/listspread.c
pel_yl_listspread_4-libpd pel_yl_listspread_4-pdlang: golden/libpd-c/pel_yl_listspread_4.out
	exact $@ $^
	trace $@ $^

EXT_PATH.pel_yl_robin_3 := descriptors
ORACLE_C.pel_yl_robin_3 := robin_setup=src/control/robin.c
pel_yl_robin_3-libpd pel_yl_robin_3-pdlang: golden/libpd-c/pel_yl_robin_3.out
	exact $@ $^
	trace $@ $^

EXT_PATH.pel_yl_router_3 := descriptors
ORACLE_C.pel_yl_router_3 := router_setup=src/control/router.c
pel_yl_router_3-libpd pel_yl_router_3-pdlang: golden/libpd-c/pel_yl_router_3.out
	exact $@ $^
	trace $@ $^

EXT_PATH.pel_yl_router_5 := descriptors
ORACLE_C.pel_yl_router_5 := router_setup=src/control/router.c
pel_yl_router_5-libpd pel_yl_router_5-pdlang: golden/libpd-c/pel_yl_router_5.out
	exact $@ $^
	trace $@ $^

EXT_PATH.pel_yl_router_refused_9 := descriptors
pel_yl_router_refused_9-libpd pel_yl_router_refused_9-pdlang:
	refused $@ $^ '`router 9` has creation argument 0 of 9: the constructor of `router` makes other lets for it than its `inlets` / `outlets` lines (`in c c:float out c:list1 c:list1`), and its descriptor'\''s `letvalues` line (`arg0=<3`) lists only values below 3 there'

EXT_PATH.pel_yl_selector_3 := descriptors
ORACLE_C.pel_yl_selector_3 := selector_setup=src/control/selector.c
pel_yl_selector_3-libpd pel_yl_selector_3-pdlang: golden/libpd-c/pel_yl_selector_3.out
	exact $@ $^
	trace $@ $^

EXT_PATH.pel_yl_selector_6 := descriptors
ORACLE_C.pel_yl_selector_6 := selector_setup=src/control/selector.c
pel_yl_selector_6-libpd pel_yl_selector_6-pdlang: golden/libpd-c/pel_yl_selector_6.out
	exact $@ $^
	trace $@ $^

EXT_PATH.pel_yl_shift_2 := descriptors
ORACLE_C.pel_yl_shift_2 := shift_setup=src/control/shift.c
pel_yl_shift_2-libpd pel_yl_shift_2-pdlang: golden/libpd-c/pel_yl_shift_2.out
	exact $@ $^
	trace $@ $^

EXT_PATH.pel_yl_unmerge_3 := descriptors
ORACLE_C.pel_yl_unmerge_3 := unmerge_setup=src/control/unmerge.c
pel_yl_unmerge_3-libpd pel_yl_unmerge_3-pdlang: golden/libpd-c/pel_yl_unmerge_3.out
	exact $@ $^
	trace $@ $^

EXT_PATH.pel_ys_autofade2_2 := descriptors
ORACLE_C.pel_ys_autofade2_2 := autofade2_tilde_setup=src/audio/autofade2~.c
ORACLE_SHARED.pel_ys_autofade2_2 := src/shared/buffer.c
pel_ys_autofade2_2-libpd pel_ys_autofade2_2-pdlang: golden/libpd-c/pel_ys_autofade2_2.out
	exact $@ $^
	trace $@ $^

EXT_PATH.pel_ys_autofade_2 := descriptors
ORACLE_C.pel_ys_autofade_2 := autofade_tilde_setup=src/audio/autofade~.c
ORACLE_SHARED.pel_ys_autofade_2 := src/shared/buffer.c
pel_ys_autofade_2-libpd pel_ys_autofade_2-pdlang: golden/libpd-c/pel_ys_autofade_2.out
	exact $@ $^
	trace $@ $^

EXT_PATH.pel_ys_lib_select_3 := descriptors
ORACLE_C.pel_ys_lib_select_3 := select_tilde_setup=src/audio/select~.c
EXT_LIB.pel_ys_lib_select_3 := 1
pel_ys_lib_select_3-libpd pel_ys_lib_select_3-pdlang: golden/libpd-c/pel_ys_lib_select_3.out
	exact $@ $^
	trace $@ $^

EXT_PATH.pel_ys_pan_3 := descriptors
ORACLE_C.pel_ys_pan_3 := pan_tilde_setup=src/audio/pan~.c
ORACLE_SHARED.pel_ys_pan_3 := src/shared/buffer.c src/shared/magic.c
pel_ys_pan_3-libpd pel_ys_pan_3-pdlang: golden/libpd-c/pel_ys_pan_3.out
	exact $@ $^
	trace $@ $^

EXT_PATH.pel_ys_rotate_3 := descriptors
ORACLE_C.pel_ys_rotate_3 := rotate_tilde_setup=src/audio/rotate~.c
ORACLE_SHARED.pel_ys_rotate_3 := src/shared/buffer.c
pel_ys_rotate_3-libpd pel_ys_rotate_3-pdlang: golden/libpd-c/pel_ys_rotate_3.out
	exact $@ $^
	trace $@ $^

EXT_PATH.pel_ys_select_1 := descriptors
ORACLE_C.pel_ys_select_1 := select_tilde_setup=src/audio/select~.c
pel_ys_select_1-libpd pel_ys_select_1-pdlang: golden/libpd-c/pel_ys_select_1.out
	exact $@ $^
	trace $@ $^

EXT_PATH.pel_ys_select_3 := descriptors
ORACLE_C.pel_ys_select_3 := select_tilde_setup=src/audio/select~.c
pel_ys_select_3-libpd pel_ys_select_3-pdlang: golden/libpd-c/pel_ys_select_3.out
	exact $@ $^
	trace $@ $^

EXT_PATH.pel_ys_select_7 := descriptors
ORACLE_C.pel_ys_select_7 := select_tilde_setup=src/audio/select~.c
pel_ys_select_7-libpd pel_ys_select_7-pdlang: golden/libpd-c/pel_ys_select_7.out
	exact $@ $^
	trace $@ $^

EXT_PATH.pel_ys_select_refused_9 := descriptors
pel_ys_select_refused_9-libpd pel_ys_select_refused_9-pdlang:
	refused $@ $^ '`select~ 9 9` has creation argument 0 of 9: the constructor of `select~` makes other lets for it than its `inlets` / `outlets` lines (`in s s out s`), and its descriptor'\''s `letvalues` line (`arg0=2..<3`) lists only values from 2 to below 3 there'

EXT_PATH.pel_ys_unmergesig_3 := descriptors
ORACLE_C.pel_ys_unmergesig_3 := unmerge_tilde_setup=src/audio/unmerge~.c
pel_ys_unmergesig_3-libpd pel_ys_unmergesig_3-pdlang: golden/libpd-c/pel_ys_unmergesig_3.out
	exact $@ $^
	trace $@ $^

EXT_PATH.pel_ys_xfade_2 := descriptors
ORACLE_C.pel_ys_xfade_2 := xfade_tilde_setup=src/audio/xfade~.c
ORACLE_SHARED.pel_ys_xfade_2 := src/shared/buffer.c
pel_ys_xfade_2-libpd pel_ys_xfade_2-pdlang: golden/libpd-c/pel_ys_xfade_2.out
	exact $@ $^
	trace $@ $^

EXT_PATH.pel_ys_xfade_2p5 := descriptors
ORACLE_C.pel_ys_xfade_2p5 := xfade_tilde_setup=src/audio/xfade~.c
ORACLE_SHARED.pel_ys_xfade_2p5 := src/shared/buffer.c
pel_ys_xfade_2p5-libpd pel_ys_xfade_2p5-pdlang: golden/libpd-c/pel_ys_xfade_2p5.out
	exact $@ $^
	trace $@ $^

EXT_PATH.pel_ys_xgate2_3 := descriptors
ORACLE_C.pel_ys_xgate2_3 := xgate2_tilde_setup=src/audio/xgate2~.c
ORACLE_SHARED.pel_ys_xgate2_3 := src/shared/buffer.c
pel_ys_xgate2_3-libpd pel_ys_xgate2_3-pdlang: golden/libpd-c/pel_ys_xgate2_3.out
	exact $@ $^
	trace $@ $^

EXT_PATH.pel_ys_xgate_2 := descriptors
ORACLE_C.pel_ys_xgate_2 := xgate_tilde_setup=src/audio/xgate~.c
ORACLE_SHARED.pel_ys_xgate_2 := src/shared/buffer.c
pel_ys_xgate_2-libpd pel_ys_xgate_2-pdlang: golden/libpd-c/pel_ys_xgate_2.out
	exact $@ $^
	trace $@ $^

EXT_PATH.pel_ys_xselect2_3 := descriptors
ORACLE_C.pel_ys_xselect2_3 := xselect2_tilde_setup=src/audio/xselect2~.c
ORACLE_SHARED.pel_ys_xselect2_3 := src/shared/buffer.c
pel_ys_xselect2_3-libpd pel_ys_xselect2_3-pdlang: golden/libpd-c/pel_ys_xselect2_3.out
	exact $@ $^
	trace $@ $^

EXT_PATH.pel_ys_xselect_2 := descriptors
ORACLE_C.pel_ys_xselect_2 := xselect_tilde_setup=src/audio/xselect~.c
ORACLE_SHARED.pel_ys_xselect_2 := src/shared/buffer.c
pel_ys_xselect_2-libpd pel_ys_xselect_2-pdlang: golden/libpd-c/pel_ys_xselect_2.out
	exact $@ $^
	trace $@ $^

EXT_PATH.pel_z_rotate_m1 := descriptors
ORACLE_C.pel_z_rotate_m1 := rotate_tilde_setup=src/audio/rotate~.c
ORACLE_SHARED.pel_z_rotate_m1 := src/shared/buffer.c
pel_z_rotate_m1-libpd pel_z_rotate_m1-pdlang: golden/libpd-c/pel_z_rotate_m1.out
	exact $@ $^
	trace $@ $^

EXT_PATH.pel_z_xfade_0 := descriptors
ORACLE_C.pel_z_xfade_0 := xfade_tilde_setup=src/audio/xfade~.c
ORACLE_SHARED.pel_z_xfade_0 := src/shared/buffer.c
pel_z_xfade_0-libpd pel_z_xfade_0-pdlang: golden/libpd-c/pel_z_xfade_0.out
	exact $@ $^
	trace $@ $^

EXT_PATH.pel_z_xfade_1p5 := descriptors
ORACLE_C.pel_z_xfade_1p5 := xfade_tilde_setup=src/audio/xfade~.c
ORACLE_SHARED.pel_z_xfade_1p5 := src/shared/buffer.c
pel_z_xfade_1p5-libpd pel_z_xfade_1p5-pdlang: golden/libpd-c/pel_z_xfade_1p5.out
	exact $@ $^
	trace $@ $^
