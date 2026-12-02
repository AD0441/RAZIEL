#!/usr/bin/env python3
"""Synthetic, file-only AIS/ADS-B/weather vectors. No radio, audio playback or network.
AIS field/HDLC layout, ADS-B paired CPR frames from xng tests, WH2 from rtl_433 fineoffset.c.
Generated files belong in a temporary test directory, never in a published capture library.
"""
import argparse, math, pathlib, struct
p=argparse.ArgumentParser();p.add_argument('output');args=p.parse_args()
root=pathlib.Path(args.output);root.mkdir(parents=True,exist_ok=True)

def ais():
    payload='000001'+'00'+format(123456789,'030b')+'0000'+format(128,'08b')+format(0,'010b')+'0'+format(int(-70.66*600000)&((1<<28)-1),'028b')+format(int(-33.45*600000)&((1<<27)-1),'027b')+format(3600,'012b')+format(511,'09b')+format(60,'06b')+'00'+'000'+'0'+19*'0'
    data=bytes(int(payload[i:i+8],2) for i in range(0,168,8));crc=0xffff
    for b in data:
        for j in range(8):
            bit=(crc^(b>>j))&1;crc>>=1
            if bit:crc^=0x8408
    frame=data+struct.pack('<H',crc^0xffff);stuff=[];ones=0
    for b in frame:
        for j in range(8):
            bit=(b>>j)&1;stuff.append(bit);ones=ones+1 if bit else 0
            if ones==5:stuff.append(0);ones=0
    flag=[0,1,1,1,1,1,1,0];packet=[0,1]*24+flag+stuff+flag
    pcm=bytearray();phase=0.;level=1
    for _ in range(12):
        for bit in packet:
            if bit==0:level=-level
            for _ in range(30):
                phase+=2*math.pi*(-25000+2400*level)/288000
                pcm+=struct.pack('<ff',.7*math.cos(phase),.7*math.sin(phase))
        pcm+=bytes(28800*8)
    (root/'ais_288000_synthetic.cf32').write_bytes(pcm)

def adsb():
    # ICAO 40621D, paired airborne positions; lab envelope, not an RF recording.
    frames=['8D40621D58C382D690C8AC2863A7','8D40621D58C386435CC412692AD6']
    sr=2400000;data=bytearray()
    for repeat in range(30):
        frame=bytes.fromhex(frames[repeat%2]);bits=[(b>>j)&1 for b in frame for j in range(7,-1,-1)]
        for n in range(2400):
            us=n*1e6/sr;pulse=False
            if us<8:pulse=any(a<=us<a+.5 for a in [0,1,3.5,4.5])
            elif us<120:
                bit=int(us-8);fraction=us-8-bit;pulse=(fraction<.5) if bits[bit] else (fraction>=.5)
            level=.85 if pulse else .002
            data+=struct.pack('<ff',level,0)
        data+=bytes(24000*8)
    (root/'adsb_2400000_synthetic.cf32').write_bytes(data)

def weather():
    # WH2 id 42, +21.5 C, 61 %RH, CRC-8 polynomial 0x31.
    b=bytes([0x42,0xa0,215,61]);crc=0
    for v in b:
        crc^=v
        for _ in range(8):crc=((crc<<1)^0x31)&255 if crc&128 else (crc<<1)&255
    packet=bytes([255])+b+bytes([crc]);data=bytearray();sr=250000
    for _ in range(4):
        for v in packet:
            for j in range(7,-1,-1):
                bit=(v>>j)&1
                # rtl_433 PWM: short pulse is one, long pulse is zero.
                high=500 if bit else 1500
                data+=struct.pack('<ff',.8,0)*round(sr*high/1e6)
                data+=struct.pack('<ff',.002,0)*round(sr*1000/1e6)
        data+=struct.pack('<ff',.002,0)*10000
    (root/'weather_250000_synthetic.cf32').write_bytes(data)
ais();adsb();weather()
print(root)
