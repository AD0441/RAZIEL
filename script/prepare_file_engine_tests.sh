#!/usr/bin/env bash
set -euo pipefail
ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
BUILD="${1:?test build directory required}"
TOOLS="$BUILD/file-engines/bin"
bash "$ROOT/script/build_file_engines.sh" "$BUILD/file-engines" "$TOOLS"
bash "$ROOT/script/build_radiosondes.sh" "$TOOLS"
bash "$ROOT/script/build_drm.sh" "$BUILD/file-engines/drm" "$TOOLS/dream-raziel"
python3 "$ROOT/script/generate_decoder_fixtures.py" "$BUILD/decoder-fixtures"
printf '%s\n' 'N0CALL>APRS:!3327.00S/07039.00W>RAZIEL synthetic laboratory test' > "$BUILD/decoder-fixtures/packet.txt"
for baud in 300 9600; do
 "$BUILD/file-engines/direwolf/src/gen_packets" -B "$baud" -o "$BUILD/decoder-fixtures/packet${baud}.wav" "$BUILD/decoder-fixtures/packet.txt" > "$BUILD/decoder-fixtures/packet${baud}.log" 2>&1
done
"$(command -v cmake)" --build "$BUILD/file-engines/codec2" --target freedv_tx -j 4
python3 - "$BUILD/decoder-fixtures" <<'PY'
import pathlib,sys,struct,math
p=pathlib.Path(sys.argv[1]);p.joinpath('voice-synthetic.s16').write_bytes(b''.join(struct.pack('<h',int(10000*math.sin(2*math.pi*300*i/8000)*(0.5+0.5*math.sin(2*math.pi*3*i/8000)))) for i in range(8000*8)))
PY
for mode in 1600 700C 700D 700E; do
 "$BUILD/file-engines/codec2/src/freedv_tx" "$mode" "$BUILD/decoder-fixtures/voice-synthetic.s16" "$BUILD/decoder-fixtures/freedv-${mode}.s16"
done
python3 - "$BUILD/decoder-fixtures" <<'PY'
import pathlib,sys,wave
p=pathlib.Path(sys.argv[1])
with wave.open(str(p/'drm-silence.wav'),'wb') as w:
 w.setnchannels(1);w.setsampwidth(2);w.setframerate(48000);w.writeframes(bytes(48000*2+246))
for name in ['1600','700C','700D','700E']:
 with wave.open(str(p/f'freedv-{name}.wav'),'wb') as w:
  w.setnchannels(1);w.setsampwidth(2);w.setframerate(8000);w.writeframes(p.joinpath(f'freedv-{name}.s16').read_bytes())
PY
