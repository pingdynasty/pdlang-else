// Porres 2017

#ifndef PL_REAL
#define PL_REAL float /* this class in single precision */
#endif
#include <m_pd.h>
#include <math.h>

#define PI 3.14159265358979323846f

typedef struct _resonator{
    t_object    x_obj;
    int         x_n;
    int         x_nchans;
    int         x_ch2;
    int         x_ch3;
    t_inlet    *x_inlet_excitation;
    t_inlet    *x_inlet_t60;
    t_outlet   *x_out;
    t_float     x_nyq;
    t_float     x_freq;
    int         x_mode; // 0: bp / 1: lop / 2: hip
    PL_REAL     *x_xnm1;
    PL_REAL     *x_xnm2;
    PL_REAL     *x_ynm1;
    PL_REAL     *x_ynm2;
    PL_REAL      x_f;
    PL_REAL      x_reson;
    PL_REAL      x_a0;
    PL_REAL      x_a1;
    PL_REAL      x_a2;
    PL_REAL      x_b1;
    PL_REAL      x_b2;
}t_resonator;

static t_class *resonator_class;

static void update_coeffs(t_resonator *x, PL_REAL f, PL_REAL reson){
    x->x_f = f;
    x->x_reson = reson;
    PL_REAL omega = f * PI/x->x_nyq;
    PL_REAL q = f * (PI * reson/1000) / logf(1000);
    PL_REAL alphaQ, b0, cos_w;
    if(q < 0.000001f) // force bypass
        x->x_a0 = 1, x->x_a2 = x->x_b1 = x->x_b2 = 0;
    else{
        switch(x->x_mode){
            case 0: // bandpass
                alphaQ = sinf(omega) / (2*q);
                b0 = alphaQ + 1;
                x->x_a0 = alphaQ*q / b0;
                x->x_a1 = 0;
                x->x_a2 = -x->x_a0;
                x->x_b1 = 2*cosf(omega) / b0;
                x->x_b2 = (alphaQ - 1) / b0;
                break;
            case 1: // lowpass
                alphaQ = sinf(omega) / (2*q);
                cos_w = cosf(omega);
                b0 = alphaQ + 1;
                x->x_a1 = (1 - cos_w) / b0;
                x->x_a0 = x->x_a1 * 0.5f;
                x->x_a2 = x->x_a0;
                x->x_b1 = 2*cos_w / b0;
                x->x_b2 = (alphaQ - 1) / b0;
                break;
            case 2: // highpass
                alphaQ = sinf(omega) / (2*q);
                cos_w = cosf(omega);
                b0 = alphaQ + 1;
                x->x_a1 = -(1 + cos_w) / b0;
                x->x_a0 = x->x_a1 * -0.5f;
                x->x_a2 = x->x_a0;
                x->x_b1 = 2*cos_w / b0;
                x->x_b2 = (alphaQ - 1) / b0;
                break;
            default:
                break;
        }
    }
}

static t_int *resonator_perform(t_int *w){
    t_resonator *x = (t_resonator *)(w[1]);
    t_float *in1 = (t_float *)(w[2]);
    t_float *in2 = (t_float *)(w[3]);
    t_float *in3 = (t_float *)(w[4]);
    t_float *out = (t_float *)(w[5]);
    PL_REAL *xnm1 = x->x_xnm1;
    PL_REAL *xnm2 = x->x_xnm2;
    PL_REAL *ynm1 = x->x_ynm1;
    PL_REAL *ynm2 = x->x_ynm2;
    t_float nyq = x->x_nyq;
    int n = x->x_n, ch2 = x->x_ch2, ch3 = x->x_ch3;
    for(int j = 0; j < x->x_nchans; j++){
        for(int i = 0; i < n; i++){
            PL_REAL f = in1[j*n + i];
            PL_REAL xn = ch2 == 1 ? (PL_REAL)in2[i] : (PL_REAL)in2[j*n + i];
            PL_REAL reson = ch3 == 1 ? (PL_REAL)in3[i] : (PL_REAL)in3[j*n + i];
            PL_REAL yn;
            if(f < 0.000001f)
                f = 0.000001f;
            if(f > nyq - 0.000001f)
                f = nyq - 0.000001f;
            if(f != x->x_f || reson != x->x_reson)
                update_coeffs(x, (PL_REAL)f, (PL_REAL)reson);
            yn = x->x_a0 * xn + x->x_a1 * xnm1[j] + x->x_a2 * xnm2[j] + x->x_b1 * ynm1[j] + x->x_b2 * ynm2[j];
            out[j*n + i] = yn;
            xnm2[j] = xnm1[j];
            xnm1[j] = xn;
            ynm2[j] = ynm1[j];
            ynm1[j] = yn;
        }
    }
    x->x_xnm1 = xnm1;
    x->x_xnm2 = xnm2;
    x->x_ynm1 = ynm1;
    x->x_ynm2 = ynm2;
    return(w+6);
}

static void resonator_dsp(t_resonator *x, t_signal **sp){
    t_float nyq = sp[0]->s_sr / 2;
    x->x_n = sp[0]->s_n;
    int chs = sp[0]->s_nchans;
    int ch2 = sp[1]->s_nchans, ch3 = sp[2]->s_nchans;
    if(x->x_nchans != chs){
        x->x_xnm1 = (PL_REAL *)resizebytes(x->x_xnm1,
            x->x_nchans * sizeof(PL_REAL), chs * sizeof(PL_REAL));
        x->x_xnm2 = (PL_REAL *)resizebytes(x->x_xnm2,
            x->x_nchans * sizeof(PL_REAL), chs * sizeof(PL_REAL));
        x->x_ynm1 = (PL_REAL *)resizebytes(x->x_ynm1,
            x->x_nchans * sizeof(PL_REAL), chs * sizeof(PL_REAL));
        x->x_ynm2 = (PL_REAL *)resizebytes(x->x_ynm2,
            x->x_nchans * sizeof(PL_REAL), chs * sizeof(PL_REAL));
        for(int i = 0; i < chs; i++)
            x->x_xnm1[i] = x->x_xnm2[i] = x->x_ynm1[i] = x->x_ynm2[i] = 0.0f;
        x->x_nchans = chs;
    }
    if(nyq != x->x_nyq){
        x->x_nyq = nyq;
        update_coeffs(x, x->x_f, x->x_reson);
    }
    signal_setmultiout(&sp[3], chs);
    if((ch2 > 1 && ch2 != x->x_nchans) || (ch3 > 1 && ch3 != x->x_nchans)){
        dsp_add_zero(sp[3]->s_vec, chs*x->x_n);
        pd_error(x, "[resonator~]: channel sizes mismatch");
        return;
    }
    dsp_add(resonator_perform, 5, x, sp[0]->s_vec,sp[1]->s_vec, sp[2]->s_vec,
            sp[3]->s_vec);
}

static void resonator_bp(t_resonator *x){
    x->x_mode = 0;
    update_coeffs(x, x->x_f, x->x_reson);
}

static void resonator_lop(t_resonator *x){
    x->x_mode = 1;
    update_coeffs(x, x->x_f, x->x_reson);
}

static void resonator_hip(t_resonator *x){
    x->x_mode = 2;
    update_coeffs(x, x->x_f, x->x_reson);
}

static void resonator_clear(t_resonator *x){
    for(int i = 0; i < x->x_nchans; i++)
        x->x_xnm1[i] = x->x_xnm2[i] = x->x_ynm1[i] = x->x_ynm2[i] = 0.f;
}

static void *resonator_new(t_symbol *s, int ac, t_atom *av){
    (void)s;
    t_resonator *x = (t_resonator *)pd_new(resonator_class);
    x->x_freq = 0.000001f;
    float reson = 0;
    int argnum = 0;
    int mode = 0;
    x->x_xnm1 = (PL_REAL *)getbytes(sizeof(*x->x_xnm1));
    x->x_xnm2 = (PL_REAL *)getbytes(sizeof(*x->x_xnm2));
    x->x_ynm1 = (PL_REAL *)getbytes(sizeof(*x->x_ynm1));
    x->x_ynm2 = (PL_REAL *)getbytes(sizeof(*x->x_ynm2));
    x->x_xnm1[0] = x->x_xnm2[0] = x->x_ynm1[0] = x->x_ynm2[0] = 0.0f;
    while(ac > 0){
        if(av->a_type == A_FLOAT){ //if current argument is a float
            t_float aval = atom_getfloat(av);
            switch(argnum){
                case 0:
                    x->x_freq = aval;
                    break;
                case 1:
                    reson = aval;
                    break;
                default:
                    break;
            };
            argnum++;
            ac--, av++;
        }
        else if(av->a_type == A_SYMBOL && !argnum){
            if(atom_getsymbol(av) == gensym("-lop")){
                mode = 1;
                ac--, av++;
            }
            else if(atom_getsymbol(av) == gensym("-hip")){
                mode = 2;
                ac--, av++;
            }
            else
                goto errstate;
        }
        else
            goto errstate;
    };
    x->x_mode = mode;
    x->x_nyq = sys_getsr()/2;
    update_coeffs(x, (PL_REAL)x->x_freq, (PL_REAL)reson);
    x->x_inlet_excitation = inlet_new((t_object *)x, (t_pd *)x, &s_signal, &s_signal);
    x->x_inlet_t60 = inlet_new((t_object *)x, (t_pd *)x, &s_signal, &s_signal);
    pd_float((t_pd *)x->x_inlet_t60, reson);
    x->x_out = outlet_new((t_object *)x, &s_signal);
    return(x);
errstate:
    pd_error(x, "[resonator~]: improper args");
    return(NULL);
}

void resonator_tilde_setup(void){
    resonator_class = class_new(gensym("resonator~"), (t_newmethod)resonator_new, 0,
        sizeof(t_resonator), CLASS_MULTICHANNEL, A_GIMME, 0);
    class_addmethod(resonator_class, (t_method)resonator_dsp, gensym("dsp"), A_CANT, 0);
    CLASS_MAINSIGNALIN(resonator_class, t_resonator, x_freq);
    class_addmethod(resonator_class, (t_method)resonator_clear, gensym("clear"), 0);
    class_addmethod(resonator_class, (t_method)resonator_bp, gensym("bp"), 0);
    class_addmethod(resonator_class, (t_method)resonator_lop, gensym("lop"), 0);
    class_addmethod(resonator_class, (t_method)resonator_hip, gensym("hip"), 0);
}
