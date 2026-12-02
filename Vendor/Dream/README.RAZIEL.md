Source: https://github.com/Drm-tools/dream
Upstream revision: 7b38ce59637a588960f7f379ca36f1851f68ce6e
RAZIEL changes: receive-only single-pass PCM helper; no wall-clock pacing; correct partial EOF, PCM classification, invalid packet-file rejection, close WAV at EOF; initialize AAC success result and size decoded buffers. No audio hardware backend. Classic AAC/SBR via FAAD2 DRM; no xHE-AAC.
