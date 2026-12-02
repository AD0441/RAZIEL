// RAZIEL receive adapter, GPL-3.0-or-later. Float32 LE mono 8000 Hz -> JSONL.
#include "oliviamodem.h"
#include <algorithm>
#include <cmath>
#include <cstdio>
#include <cstdlib>
#include <cstring>
#include <exception>
#include <string>
static double number(const char *s) { char *e; double v=strtod(s,&e); if(e==s || *e || !std::isfinite(v)) throw std::runtime_error("Invalid number"); return v; }
static size_t processed=0;
static void emit(uint8_t ch) {
    if(ch != 9 && ch != 10 && ch != 13 && ch < 32) return;
    std::printf("{\"text\":\"\\u%04x\",\"decoder\":\"Olivia\",\"offsetSeconds\":%.3f}\n",ch,processed/8000.0); std::fflush(stdout);
}
int main(int argc,char **argv) { try {
    OliviaConfig cfg; cfg.squelch=6.0; std::string fixture;
    for(int i=1;i<argc;++i) {
        if(i+1>=argc) return 2;
        std::string k=argv[i]; const char *v=argv[++i];
        if(k=="--tones") cfg.tones=number(v);
        else if(k=="--bandwidth") cfg.bandwidthHz=number(v);
        else if(k=="--center-hz") cfg.carrierHz=number(v);
        else if(k=="--fixture") fixture=v;
        else return 2;
    }
    if((cfg.tones!=4 && cfg.tones!=8 && cfg.tones!=16 && cfg.tones!=32 && cfg.tones!=64) ||
       (cfg.bandwidthHz!=125 && cfg.bandwidthHz!=250 && cfg.bandwidthHz!=500 && cfg.bandwidthHz!=1000 && cfg.bandwidthHz!=2000) ||
       cfg.carrierHz-cfg.bandwidthHz/2.0<100 || cfg.carrierHz+cfg.bandwidthHz/2.0>3800 || fixture.size()>4096) return 2;
    OliviaLib modem(cfg);
    if(!fixture.empty()) {
        auto audio=modem.modulate(fixture,cfg.carrierHz); audio.resize(audio.size()+8000*8,0);
        for(double v:audio){float f=v; if(fwrite(&f,sizeof(f),1,stdout)!=1) return 3;}
        return 0;
    }
    float input[256]; double block[256]; size_t n;
    size_t silent=0; bool idle=true;
    const size_t tail=size_t(8000*modem.blockPeriod()*cfg.syncIntegLen);
    while((n=fread(input,sizeof(float),256,stdin))>0) {
        for(size_t i=0;i<n;++i) block[i]=std::isfinite(input[i])?std::clamp(double(input[i]),-1.0,1.0):0;
        processed+=n;
        bool nonzero=false; for(size_t i=0;i<n;++i) if(std::abs(block[i])>1e-8) nonzero=true;
        if(nonzero) { if(idle) modem.reset(); idle=false; silent=0; } else silent+=n;
        if(!idle && silent<=tail) modem.feedAudio(block,int(n),emit);
        else if(!idle) { modem.reset(); idle=true; }

    }
    if(ferror(stdin)) return 3;
    return 0;
} catch(const std::exception &e){std::fprintf(stderr,"Olivia: %s\n",e.what());return 1;} }
