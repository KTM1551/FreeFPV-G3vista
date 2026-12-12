#define main replay_main
#include "../../lab/native/vista_iq_replay.c"
#undef main
int main(int argc,char **argv) {
    int n, grants=0;
    if (argc!=3) return 2;
    cpx *x=load_iq(argv[1],0,&n,30720);
    initialize();remove_dc(x,n);
    cpx ph=1, step=unit(-2*pi*(601.-8e6/15000.)/N);
    for (int i=0;i<n;++i) {x[i]*=ph;ph*=step;}
    int t=atoi(argv[2]);int rt=refine_start(x,t,n-30720);
    for(int j=0;j<2;++j){int a=j?rt:t;double w=0;carrier(x+a,&w);fprintf(stderr,"t=%d CFO=%g\n",a,w*N/2/pi);decode_upper_slot(x+a,a,&grants,1,0);}
    fprintf(stderr,"manual grants %d\n",grants);free(x);
}
