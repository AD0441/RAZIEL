<!-- Generated from bundled Help/en.json; edit that source, then run script/export_help.py. -->
# RAZIEL Help

[Español](HELP.es.md) · [English](HELP.en.md)

## Getting started

- [Your first Morse / CW reception](#start)
- [Requirements, local help and experimental scope](#requirements)

<a id="start"></a>
### Your first Morse / CW reception

Decode a bundled sample and check the result without connecting a receiver.

**Starting point:** RAZIEL sidebar.

**You need**

- RAZIEL is open. The sample comes with the app.

**Steps**

1. Select **Morse / CW**. If reception is running, click **Stop**.
2. Under **CW engine**, select **Manual**. Enter 700 in **Audio (Hz)** and 20 in **Speed (WPM)**. Check all three values if you have used RAZIEL before.
3. Click **Example** and wait for the result.

The sample is processed as a file. This walkthrough requires no microphone permission, network access or playback.

In `CQ TEST 123`, CQ is a general call; TEST and 123 are synthetic test content. This is not a station or contact received over the air.

**Expected result:** The text area shows `CQ TEST 123`.

**Where it is saved:** Receiver pane. **Export…** saves the text to a location you choose.

**See also**

- [Listen to audio and decode it again](#audio)
- [Choose a decoding mode](#modes)
- [Save audio, settings and listening notes](#library)
- [Find the cause of a problem](#problems)
- [WPM and CW](#term-wpm)
- [Hz, kHz and MHz](#term-units)
- [RF, audio and IF](#term-rf)

<a id="requirements"></a>
### Requirements, local help and experimental scope

Check what your macOS version supports and which features require separate components.

**Starting point:** The macOS Help/Ayuda menu → **RAZIEL Help**, or a “?” button in the app.

**You need**

- RAZIEL for Apple Silicon (arm64), with macOS 14 or later for the app.

Help comes with RAZIEL. Search by task, term or symptom, and open related items from an article. Contextual help buttons open a section relevant to the current view.

You can use help, bundled samples and compatible recordings without internet access. Automatic/neural CWKit requires macOS 15 or later. Official DSD-neo requires macOS 26 or later and an initial download you request.

External SatDump and fldigi are configured separately. Local HGT works without internet access. GeoTIFF requires external GDAL. Remote queries, online basemaps, KiwiSDR and data updates need access to their respective services.

RAZIEL is experimental; find the installed version under **Settings** → **General and language** → **Installed**. Each task describes the covered formats and available verification. A successful sample or corpus establishes evidence for those files. Reception on your system depends on the signal and its input path.

**See also**

- [Your first Morse / CW reception](#start)
- [Set language, appearance, data and backups](#settings)
- [Process recordings with file engines](#files)
- [Decode digital voice with DSD-neo](#voice)
- [Find the cause of a problem](#problems)
- [Radio and RAZIEL glossary](#glossary)
- [Local files, retention and backups](#data)

## How to use RAZIEL

- [Listen to audio and decode it again](#audio)
- [Choose a decoding mode](#modes)
- [Receive from an SDR or audio device](#sdr-audio)
- [Connect local TCP PCM audio](#tcp)
- [Listen through KiwiSDR](#kiwi)
- [Process recordings with file engines](#files)
- [Receive SSTV, fax, APT and Hellschreiber](#images)
- [Decode digital voice with DSD-neo](#voice)
- [Save audio, settings and listening notes](#library)
- [Look up a station and log a reception](#stations)
- [Plan an HF reception or link](#hf)
- [Calculate terrain paths and VHF/UHF coverage](#terrain)
- [Look up bands, repeaters, licenses and APRS](#consultations)
- [Find radio passes in the next hour](#satellites)
- [Read the map and listening history](#map)
- [Check and send tuning through Rigctl](#rigctl)
- [Compare signals in the workshop](#workshop)
- [Process LRPT with SatDump offline](#satdump)
- [Import and export external events](#events)
- [Set language, appearance, data and backups](#settings)
- [Import and export a SigMF I/Q recording](#sigmf)

<a id="audio"></a>
### Listen to audio and decode it again

Select the mode, check the input and adjust the channel and audio tones.

**Starting point:** Select a decoder in the sidebar.

**You need**

- A demodulated audio file or an audio source configured for that mode.

**Steps**

1. In your SDR, set the RF frequency, demodulation and filter width shown in the profile. If you already have recorded audio, click **Open audio** and choose its file.
2. For a live signal, choose **Input source**, review the device or connection, and click **Listen**. Look for activity in the meter and spectrum, then click **Stop** when finished.
3. With a file open, choose **Audio channel** and adjust **Audio (Hz)** when shown. If the signal is only on one stereo channel, choose that channel. When available, click **Decode again** to apply changes to the same file.
4. Export from the result pane. Use **Export…** for text, **Save JSON…** in modes that provide it, and **Save PNG…** for images. Some decoders name their JSON button after the format.

The receiver spectrum uses audio Hz. For example, a CW peak at 700 Hz is the tone after demodulation. Enter the signal’s RF frequency in your SDR.

**Expected result:** The receiver shows the active source and a result when it acquires a compatible signal. Export buttons become available when there are results to save.

**Where it is saved:** Save dialogs let you choose the folder. Saving into the library is a separate step.

**See also**

- [Receive from an SDR or audio device](#sdr-audio)
- [Connect local TCP PCM audio](#tcp)
- [Listen through KiwiSDR](#kiwi)
- [Process recordings with file engines](#files)
- [Save audio, settings and listening notes](#library)
- [There is no input, level or sample count](#no-input)
- [There is a level or spectrum but no decoded data](#no-data)
- [RF, audio and IF](#term-rf)

<a id="modes"></a>
### Choose a decoding mode

Identify the protocol and the type of input the decoder expects.

**Starting point:** Sidebar under the decoder families.

**You need**

- The likely protocol and the type of signal from your SDR, recording or test source.

**Steps**

1. Select a mode and read its input profile. Configure the SDR manually if needed. To try the workflow with a bundled sample, click **Example** when available.
2. Choose the variant before processing. Review encoding and polarity for RTTY, bandwidth and tones for Olivia, audio center for PSK31, or the protocol rate when the pane asks for it.
3. Compare results with what you expect from the signal. If you see tones or sync without valid text, review the channel, bandwidth, inversion or capture window before switching protocols.

Manual CW uses a tone and WPM. CWKit’s automatic and neural engines estimate both and require macOS 15 or later. The neural engine can take several seconds. Check callsigns from difficult signals.

RTTY supports 5-bit ITA2 and 7- or 8-bit ASCII without parity. PSK31 receives BPSK31 with ASCII Varicode. Olivia 8/500 has a verified synthetic sample. Other variants have more limited evidence.

FT8 and FT4 use USB audio and 15 s and 7.5 s slots, respectively. Files use a first-slot offset, and live decoding depends on a synchronized Mac clock.

The receiver’s Packet/APRS mode is AFSK 1200. POCSAG supports 512, 1200 and 2400 bit/s and shows capcode, function and text with BCH. FLEX supports 1600, 3200 and 6400 bit/s in the formats described in its pane. ReFLEX is outside this scope.

MF/HF and VHF DSC recover symbols with integrity checks and partial interpretation. SITOR-A passively observes blocks and ARQ responses. NAVTEX uses SITOR-B with FEC. DGPS interprets RTCM 2 with chained parity and shows ECEF position when the message includes it.

DTMF, CTCSS, five-tone selective calling, ALE 2G and MT63 have their own profiles. FSK analysis explores tones and transitions. LORAN-C and Globe Wireless are listed as modes pending a working workflow.

**Expected result:** The output type matches the selected mode, such as text, frames, image or voice.

**See also**

- [Your first Morse / CW reception](#start)
- [Listen to audio and decode it again](#audio)
- [Receive SSTV, fax, APT and Hellschreiber](#images)
- [Decode digital voice with DSD-neo](#voice)
- [Process recordings with file engines](#files)
- [FT8 or FT4 shows no messages](#ft8-problem)
- [Baud, bit/s and shift](#term-baud)
- [CRC and FCS](#term-integrity)

<a id="sdr-audio"></a>
### Receive from an SDR or audio device

Demodulate in your SDR and route that audio to RAZIEL through a USB device or virtual audio cable.

**Starting point:** An audio decoder pane.

**You need**

- An SDR with its own software and drivers, and an audio device visible to macOS. VB-Cable is an external audio routing option.

**Steps**

1. In SDR++, use its audio output, choose VB-Cable if installed, and start with 48 kHz. Set the frequency, demodulation and RF filter there using the mode profile.
2. In RAZIEL, set **Input source** to **Audio device**. Choose the device under **Audio input**, or click **Refresh** if you just connected it. Check **Audio channel**.
3. Click **Listen**. If macOS asks for microphone permission for your selected input, allow it if you want to use it. Check the actual sample rate, level and sample count, then click **Stop** when finished.

The **Connection assistant…** helps check the route. RAZIEL receives audio from macOS. Configure the SDR and its hardware drivers in the SDR application.

**Expected result:** The app shows the device, its channels and input activity.

**See also**

- [Connect local TCP PCM audio](#tcp)
- [Listen through KiwiSDR](#kiwi)
- [There is no input, level or sample count](#no-input)
- [There is a level or spectrum but no decoded data](#no-data)
- [Audio channel and RF channel](#term-channel)
- [dBFS](#term-dbfs)

<a id="tcp"></a>
### Connect local TCP PCM audio

Configure both ends to use the same explicit audio format.

**Starting point:** Audio receiver, under **Input source**.

**You need**

- A local producer of headerless PCM. SDR++Brown can use its Network Sink module.

**Steps**

1. In SDR++Brown, switch the Network output to TCP and start its server on port 7355. Set 48,000 samples/s, one channel and signed 16-bit little-endian PCM.
2. In RAZIEL, select **Local TCP audio**. Use `127.0.0.1` or `::1` and declare the same port, rate, channels and format. Use little-endian Float32 only if your producer supplies it.
3. Click **Listen**. Check that byte and PCM frame counts increase and that the signal appears. If the stream stops, check the server and start again manually.

The transport accepts interleaved channels and a declared rate of 4,000 to 384,000 samples/s per channel. Complete WAV, UDP, I/Q and `rtl_tcp` streams use different contracts.

**Expected result:** PCM frames and activity appear for the chosen channel. The dropped count refers to the local buffer.

**See also**

- [Listen to audio and decode it again](#audio)
- [Receive from an SDR or audio device](#sdr-audio)
- [There is a level or spectrum but no decoded data](#no-data)
- [Audio clips, samples drop or the waterfall is slow](#clipping)
- [PCM and byte order](#term-pcm)
- [I/Q and complex signal](#term-iq)

<a id="kiwi"></a>
### Listen through KiwiSDR

Use demodulated audio from a KiwiSDR antenna over the internet.

**Starting point:** Audio receiver, under **Input source**.

**You need**

- An accessible KiwiSDR, its URL and a frequency in kHz. Use HTTPS/WSS for a remote password.

**Steps**

1. Select **Remote KiwiSDR** and enter the URL, frequency, demodulation and filter limits that preserve the protocol tones.
2. Click **Listen** and review the connection, audio rate and source. An HTTP URL uses unencrypted WebSocket for audio from a public receiver without a password. HTTPS uses secure WebSocket.
3. Click **Stop** when finished. If you log the reception, record the remote antenna as its source.

The signal describes what the remote antenna received. Its filters, bandwidth and availability can limit the mode. The transport was checked with a local test server. A remote connection and RF reception require independent verification.

**Expected result:** The app identifies internet listening and shows input activity if the server supplies compatible PCM.

**See also**

- [Listen to audio and decode it again](#audio)
- [Save audio, settings and listening notes](#library)
- [Read the map and listening history](#map)
- [Offline or missing a component](#offline)
- [RF, audio and IF](#term-rf)

<a id="files"></a>
### Process recordings with file engines

Choose the engine, recording type and matching input parameters.

**Starting point:** **Engines and recordings** in the sidebar.

**You need**

- An engine available for Apple Silicon and a compatible file. The input contract appears when you select the engine.

**Steps**

1. Select **Engine**. If it is missing, check **Source and installation** or use **Choose executable…** to point to a compatible executable you already have.
2. For I/Q engines, use **Open I/Q or SigMF…** and review **I/Q format**, **I/Q sample rate (S/s)** and **RF center (Hz)**. For VDL2, HFDL and ADS-B also review **RF channel (Hz)**. For audio engines, use **Open WAV…** and select **WAV channel**.
3. Apply inversion if the contract calls for it. Click **Start job**. Check the status and **Engine log**. Open **Show products** when available.

AIS and rtl_433 sensors use I/Q. VDL2, HFDL and ADS-B also require I/Q. An AM audio WAV or NFM voice WAV does not meet those contracts. Only messages containing valid positions add map points.

RS41, M10, M20 and DFM radiosondes expect discriminator WAV. Check channel and inversion. RS41 has positive results with external recordings. Positive-vector verification is still pending for M10, M20 and DFM.

Packet 300 and 9600 save AX.25 frames from WAV. Packet 9600 requires the discriminator response in its profile. FreeDV 1600, 700C, 700D and 700E produce a voice WAV from a file, with evidence from synthetic loopback. Job output is saved without automatic playback.

For HF DRM, Dream expects real IF centered at 12 kHz in a 48 kHz WAV. Use **Invertir espectro IF** if the orientation calls for it. Classic AAC was decoded in an independent recording. xHE-AAC and DRM+ are outside this scope.

The fldigi connection on this screen requires fldigi to be running with its own audio and local XML-RPC configured. It reads RX text for THOR, MFSK or DominoEX. Actual reception through the integration is still unverified.

**Expected result:** The job records its settings and output. When it obtains valid results, it shows events, products or voice WAV depending on the engine.

**Where it is saved:** Job folder, accessible through **Show products**. **Show map** opens the reception map.

**See also**

- [Listen to audio and decode it again](#audio)
- [There is a level or spectrum but no decoded data](#no-data)
- [Import and export external events](#events)
- [Process LRPT with SatDump offline](#satdump)
- [Offline or missing a component](#offline)
- [I/Q and complex signal](#term-iq)
- [DRM](#term-drm)

<a id="images"></a>
### Receive SSTV, fax, APT and Hellschreiber

Choose the appropriate format or synchronization and save the result as a PNG.

**Starting point:** Select **SSTV**, **Weather fax**, **Satellite / APT** or **Hellschreiber** in the sidebar.

**You need**

- A demodulated audio recording that preserves the protocol bandwidth and tones.

**Steps**

1. In SSTV, start with **Auto VIS** if the capture includes a clean header. Under **SSTV format** you can choose a known format and open **Full catalog…** to see the 41 formats, including classic, MP/MR/ML and Narrow MP-N/MC-N families.
2. If the header is missing, select the known format and review **Automatic sync and clock**, **Start** and **ppm** as appropriate. For a Robot 36C source with unusual VIS parity, try the specific compatibility option.
3. For radiofax, enter the broadcast’s **IOC** and **LPM** and adjust the start manually if needed. For APT, use FM audio from the file with the 2,400 Hz subcarrier. In Hell, select the variant and read the visual raster.
4. Process with **Example** or **Open audio**. Adjust if needed, use **Decode again** with the file open, and save with **Save PNG…**.

Automatic SSTV detection relies on a usable header or sync. Manual selection reduces ambiguity, but a partial file may still lack enough information.

The APT workflow is for samples and historical NOAA files. The example does not represent an active service. Hellschreiber draws characters as pixels, without OCR.

**Expected result:** The pane shows image lines or a readable raster. A wrong start alone can shift an otherwise valid image.

**Where it is saved:** Choose a destination in the PNG save dialog.

**See also**

- [Listen to audio and decode it again](#audio)
- [SSTV has no VIS detection or the image slants](#sstv-problem)
- [Process LRPT with SatDump offline](#satdump)
- [VIS](#term-vis)
- [IOC and LPM](#term-ioc)
- [ppm and image clock](#term-ppm)

<a id="voice"></a>
### Decode digital voice with DSD-neo

Install the engine when supported and feed it the right discriminator audio.

**Starting point:** **Digital voice / DSD** in the sidebar.

**You need**

- Apple Silicon with macOS 26 or later for the official DSD-neo engine, internet access to download it, and flat NFM discriminator audio for DMR.

**Steps**

1. Click **Download official DSD-neo arm64 (9 MB)** and confirm that the view reports a successful installation. Select **Protocol** and the slot to monitor, or both.
2. Set SDR++/Brown manually using **Tuning guide**. For DMR supply flat NFM audio with de-emphasis, squelch, high-pass, noise reduction and voice filters disabled. Choose the channel carrying the discriminator.
3. Click **Open audio…** or **Listen**. Review sync, slots and activity. If you want to hear the output, enable it explicitly with the available controls.
4. If voice WAV was created, click **Save voice WAV…** and choose a destination. Use **Export log…** to preserve the activity log when available.

**M17 data example…** asks you to confirm a switch to M17 and opens a synthetic 48 kHz packet. Switch back to the protocol you need afterward. The example checks the M17 data path.

The engine listens to the chosen channel. This integration does not follow trunking, manage keys or decrypt encrypted voice. A decoded voice WAV and an I/Q file are not discriminator audio.

**Expected result:** Sync or call data can appear without intelligible speech. The engine receives 48 kHz mono PCM and the output WAV can contain silence.

**See also**

- [Listen to audio and decode it again](#audio)
- [Connect local TCP PCM audio](#tcp)
- [DMR has no data, engine or voice](#dmr-problem)
- [Requirements, local help and experimental scope](#requirements)
- [FM discriminator](#term-discriminator)
- [DMR, CC, TS and TG](#term-dmr)

<a id="library"></a>
### Save audio, settings and listening notes

Save a copy of the CW sample with its settings, or log a listening observation without audio.

**Starting point:** Finish **Example** in **Morse / CW** or open **Reception library**.

**You need**

- An audio file up to 1 GB to save a recording, or your observation details to make a listening note.

**Steps**

1. After decoding the sample, click **Save reception**. The library opens. Enter a name if you like, then click **Save current file** under **Save audio and configuration**.
2. To add your own file, prepare the mode and settings and use **Import audio…**. Enter the RF frequency and select **I know the capture date** only if you know those details.
3. Select the saved entry and click **Open and decode again**. Check the mode and, for the CW sample, look for `CQ TEST 123`.
4. To log a listening observation instead, use **Log a reception without audio…**. Record observation time, outcome, source, antenna and TX site when known. Click **Save listening log**.

Live inputs are not recorded automatically. To retain their audio, save a file first with your recording tool, then import it.

**Move to trash** retains the audio and settings. In the internal trash, select the item and use **Restore reception** or **Restore listening log**, depending on its type.

**Expected result:** A saved recording reappears with its mode and settings. A note without a file appears as a listening observation. A recording with unknown capture time retains only its import date.

**Where it is saved:** Local library folder. In **Settings**, **Show folder** opens its location.

**See also**

- [Your first Morse / CW reception](#start)
- [I saved a reception and the library is still empty](#empty-library)
- [Set language, appearance, data and backups](#settings)
- [Read the map and listening history](#map)
- [Import and export external events](#events)
- [Import and export a SigMF I/Q recording](#sigmf)

<a id="stations"></a>
### Look up a station and log a reception

Use EiBi schedules and HFCC data to plan a reception and record what you observed.

**Starting point:** **Radio guide** in the sidebar.

**You need**

- A valid copy of the guide. To plan a path, save your receive location.

**Steps**

1. Click **Refresh** when you need recent data. Search for a station or frequency in kHz, set the band, and use **Scheduled now** to filter by schedule if you wish.
2. Select a row. Review the UTC slot, likely site and data source. Use **Copy kHz** or **Copy MHz** to match the destination field.
3. Click **Plan listening** to open the HF planner. If you observed the signal, use **Log reception in library…** and complete the time, source, antenna and outcome.

EiBi provides schedules. HFCC can supply mode, declared power and bearing through a schedule/frequency match. The match may be ambiguous. A scheduled broadcast and a notification refer to the published schedule.

**Expected result:** The station card retains the schedule and source. The observation is saved to the library when you confirm the form.

**See also**

- [Plan an HF reception or link](#hf)
- [The guide does not transfer the TX site to the planner](#guide-problem)
- [Save audio, settings and listening notes](#library)
- [Read the map and listening history](#map)
- [Set language, appearance, data and backups](#settings)
- [UTC and local time](#term-utc)

<a id="hf"></a>
### Plan an HF reception or link

Set the path, UTC time and technical assumptions before interpreting the model.

**Starting point:** **Conditions and propagation** under **HF planner**, or **Plan listening** from the guide.

**You need**

- A known station or frequency is enough for a listening card. Unknown details can be left blank.
- To calculate with P.533 you need coordinates for both endpoints, a frequency between 1.6 and 30 MHz, and technical assumptions, including TX power.

**Steps**

1. Under **Usage**, choose **Broadcast listening · RX** to use the remote transmitter as TX and your location as RX. For **Station-to-station link · TX/RX**, complete both endpoints and their parameters.
2. For listening, choose the **TX site** if candidates appear, then press **Use site**. If you cannot locate it, keep the observation without inventing a site. The HFCC declared power is an assumption you can explicitly apply.
3. Set **UTC date and time** and review power in W, bandwidth in Hz, required SNR, gain in dBi, receive noise and R12 for that month. For listening, enable **Estimate reception with ITU-R P.533 · requires technical assumptions** when you have those inputs.
4. Click **Estimate P.533 reception** or **Calculate A → B and B → A** for the chosen workflow. Read the units, path direction and assumptions with the results.

P.533 models ionospheric paths, and P.372 supplies noise statistics. BCR expresses modeled attainment of the SNR threshold within the stated bandwidth. Interference, local obstructions, antennas and real equipment can change the outcome.

NOAA, HamQSL, ionosonde data and reports from people have different sources, dates and areas of coverage. Read the displayed dates before interpreting them.

**Expected result:** The estimate presents the RX path or both directions, with model results when enough data are available. You can log a listening observation from the planner independently of the technical estimate.

**See also**

- [Look up a station and log a reception](#stations)
- [The guide does not transfer the TX site to the planner](#guide-problem)
- [Calculate terrain paths and VHF/UHF coverage](#terrain)
- [P.533, P.372 and BCR](#term-p533)
- [R12](#term-r12)
- [MUF, LUF and foF2](#term-muf)
- [Kp, SFI and F10.7](#term-kp)
- [D-RAP](#term-drap)

<a id="terrain"></a>
### Calculate terrain paths and VHF/UHF coverage

Model a path between two points or calculate an elevation-based cell grid.

**Starting point:** **Conditions and propagation**, under **VHF/UHF · point-to-point link with terrain**.

**You need**

- Origin and destination, frequency, antenna heights AGL and valid DEM data for the area. The grid needs the coverage parameters and threshold shown in the pane.

**Steps**

1. Under **Origin · TX transmitter** and **Destination · RX receiver**, enter **Latitude · °**, **Longitude · °** and **Antenna height · m AGL**. Alternatively, choose **Origin · TX** or **Destination · RX** under **When clicking the map, change** and click the map. Then enter antenna height AGL; this is not terrain elevation.
2. Check **Frequency · MHz**, **TX power · W**, **TX gain · dBi**, **RX gain · dBi**, **RX threshold · dBm**, ITM climate and polarization. **Analysis radius · km** limits the area being calculated.
3. For local calculation, use **Use local HGT DEM…** and choose a folder of SRTM HGT tiles. For GeoTIFF, confirm elevations are meters AMSL and use **Import GeoTIFF…** with GDAL available.
4. Click **Calculate terrain and link** to view the profile and losses. Use **Calculate terrain grid** to estimate cells from the configured threshold.

Apple Maps provides geographic context. Elevation comes from the selected DEM. The smooth-Earth horizon is a geometric reference. Mountains and gaps are interpreted using the profile and ITM grid.

One- or three-arcsecond HGT is read locally. GeoTIFF requires external `gdalwarp` and `gdal_translate`. Import requires confirming the vertical datum and does not transform it. Actual GDAL conversion remains unverified in the documented release.

**Expected result:** You see an AMSL-plus-AGL profile, losses, estimated received power and margin. The grid marks cells with missing terrain as unknown.

**See also**

- [Coverage looks circular or cells lack terrain](#terrain-problem)
- [Look up bands, repeaters, licenses and APRS](#consultations)
- [Plan an HF reception or link](#hf)
- [AGL, AMSL and antenna height](#term-agl)
- [DEM and HGT tiles](#term-dem)
- [ITM or Longley–Rice](#term-itm)

<a id="consultations"></a>
### Look up bands, repeaters, licenses and APRS

Identify what each source publishes and use it to prepare a reception.

**Starting point:** **Radio queries** in the sidebar.

**You need**

- Internet access to refresh sources. APRS-IS also requires your callsign and a saved location to limit the query.

**Steps**

1. Under **Search by frequency**, enter MHz. Review the published Chilean allocations and decoder profile. Click **Prepare reception** to carry the suggested settings into the receiver.
2. Look up repeaters by callsign, region or municipality, or look for a callsign in the license list. When a repeater has coordinates, **Use as ITM destination** prepares a profile from your location. Enter manual coordinates only if you know them.
3. For APRS, review the callsign and radius. Click **Connect for reception only** to start the query and **Stop** when finished. The query shares the callsign and an approximate location to apply the filter.

The band table covers allocations published by the source being queried. An absent frequency may still be in use. A license or repeater listing does not confirm current activity.

APRS-IS collects packets that arrived through gateways. The ITM profile is an estimate and APRS-IS positions are internet data. Log a local reception in the library when you have your own observation.

**Expected result:** You see published allocation or directory details and, when compatible packets arrive, internet APRS positions with their source.

**See also**

- [Find radio passes in the next hour](#satellites)
- [Check and send tuning through Rigctl](#rigctl)
- [Calculate terrain paths and VHF/UHF coverage](#terrain)
- [Read the map and listening history](#map)
- [APRS and APRS-IS](#term-aprs)
- [TX and RX](#term-rx)

<a id="satellites"></a>
### Find radio passes in the next hour

Refresh data, set the observer and review the pass downlink and Doppler.

**Starting point:** **Radio queries** → **Query** → **Satellites**. First save your location in **Conditions and propagation**.

**You need**

- An observer location and valid orbital elements. Internet access to refresh orbits, frequencies and reports.

**Steps**

1. Click **Refresh data**. Review the orbital epoch and the fetch dates and sources for frequencies and orbits. A previous valid copy may remain available if a source fails.
2. Adjust the elevation and downlink filters if needed. Click **Find passes in the next hour**, or use **Selected satellite passes · 48 h** for a selected satellite.
3. Click **View pass and downlink** to see the path and details. Select **Transmitter / beacon** when a numeric published frequency is available. Review AOS, maximum elevation, LOS and Doppler before adjusting your SDR.

The score out of 100 combines elevation (up to 50), useful minutes (up to 30) and orbital recency (up to 20). It is a ranking aid. Reception depends on the transmitter, receiver, antenna and obstacles. The score is not a probability percentage or a guarantee of reception.

SGP4/SDP4 uses an ideal horizon to calculate RF pass geometry. Optical visibility requires illumination and darkness, outside this calculation. The map track shows the point on Earth under the satellite. Status reports are user submissions.

**Expected result:** The app shows radio passes for the selected observer and filters, or a status explaining the lack of results.

**See also**

- [The refresh fails or satellite passes look stale](#satellite-problem)
- [SGP4 and SDP4](#term-sgp4)
- [TLE, GP and orbital epoch](#term-tle)
- [Doppler](#term-doppler)
- [AOS, LOS and line of sight](#term-los)
- [Process LRPT with SatDump offline](#satdump)

<a id="map"></a>
### Read the map and listening history

Filter by time, antenna and source, and check the evidence behind each point or path.

**Starting point:** **Reception map** in the sidebar.

**You need**

- Logged observations, events with positions or a layer with data available.

**Steps**

1. Choose **Map layer**. For listening observations, filter by date, **Local time**, **Origin**, **Antenna**, band, mode or evidence. Enable **Only entries awaiting location** to review incomplete records.
2. Select the observation or position. Check TX, RX, source, observation and import time if available. Use **Edit / complete position** only when you can provide coordinates with a known source.
3. Open **History by hour and bearing** to review your filtered observations. For imported events, keep producer, capture and import times distinct.

A listening line connects the documented transmitter and recorded receiver. If you used KiwiSDR or another remote antenna, the RX point describes that receiver. File events and APRS-IS retain their respective sources.

**Expected result:** The map and history reflect the filters. A record without coordinates can remain in the list even when it has no path to draw.

**See also**

- [Save audio, settings and listening notes](#library)
- [Import and export external events](#events)
- [Look up bands, repeaters, licenses and APRS](#consultations)
- [Calculate terrain paths and VHF/UHF coverage](#terrain)
- [Bearing and azimuth](#term-bearing)
- [UTC and local time](#term-utc)

<a id="rigctl"></a>
### Check and send tuning through Rigctl

Read the VFO state before applying a local tuning proposal.

**Starting point:** **Optional tuning · Rigctl** in the sidebar or **Prepare optional tuning in SDR++…** where offered.

**You need**

- A Rigctl server on the same Mac, the correct port and the VFO you want to adjust selected in the SDR.

**Steps**

1. Start the SDR server and enable **Enable this local connection** in RAZIEL. Check the port and click **Check connection** to read without tuning.
2. Review the proposal under **Dial frequency · MHz**, **Mode** and **RF bandwidth · Hz**. Apply any dial offset your mode requires manually.
3. Click **Send frequency, mode and bandwidth**. Compare the subsequent readback with the requested values. If they differ, check that tuning is enabled on the server and that it targets the correct VFO.

Each action opens a connection to `127.0.0.1` and closes it afterward. It runs on request, without PTT, recording, scanning or Doppler tracking.

**Expected result:** The last readback confirms the applied frequency, mode and bandwidth, or the app reports a mismatch.

**See also**

- [Look up bands, repeaters, licenses and APRS](#consultations)
- [Listen to audio and decode it again](#audio)
- [RF, audio and IF](#term-rf)
- [Hz, kHz and MHz](#term-units)

<a id="workshop"></a>
### Compare signals in the workshop

Compare a known reference with a recording and check its settings in a decoder.

**Starting point:** **Signal workshop** in the sidebar.

**You need**

- A bundled sample or your own reference, and an audio file to compare.

**Steps**

1. Choose a signal card and review **Sample and settings**. Use the bundled reference or select **Own reference…** if you already have one.
2. Click **Choose my audio…**, select each file’s channel, then click **Compare**. Compare tones, audio bandwidth and timing in the spectrum or waterfall.
3. If the profile is appropriate, use **Try settings with my recording** and verify the actual decoder result. Start playback only with the corresponding audio button.

Synthetic samples represent a laboratory case. Two similar spectra can come from different protocols. Attribution requires sync, interpretable output and the appropriate integrity check.

**Expected result:** The workshop shows the file comparison and identifies the reference and channels you used.

**See also**

- [Your first Morse / CW reception](#start)
- [Listen to audio and decode it again](#audio)
- [Audio clips, samples drop or the waterfall is slow](#clipping)
- [FFT and spectrum](#term-fft)
- [Waterfall](#term-waterfall)
- [CRC and FCS](#term-integrity)

<a id="satdump"></a>
### Process LRPT with SatDump offline

Process a local I/Q recording and inspect the products created by SatDump.

**Starting point:** **LRPT · SatDump offline** in the sidebar.

**You need**

- A compatible external SatDump.app and an I/Q file with known format, rate and RF center.
- The actual UTC capture date and time: this job cannot start with an unknown capture time.

**Steps**

1. Click **Choose SatDump.app…** and point to the installed application. Click **Choose I/Q…** to select the capture.
2. Check **Signal**, **I/Q format**, **Rate** and the frequency in MHz. Enable **I know the capture date** and enter **Capture · UTC**. You cannot start this job with an unknown capture time.
3. Click **Process I/Q offline**. When it finishes, use **View products in Finder** and check that the files correspond to the capture and processing run.

LRPT uses I/Q and runs external SatDump on the file. APT uses demodulated audio and has a separate workflow. The offline job does not start RF reception.

**Expected result:** A compatible, sufficient input generates SatDump products. An empty record or zero products does not establish a reception.

**Where it is saved:** Job folder opened by **View products in Finder**.

**See also**

- [Process recordings with file engines](#files)
- [Receive SSTV, fax, APT and Hellschreiber](#images)
- [Find radio passes in the next hour](#satellites)
- [Offline or missing a component](#offline)
- [I/Q and complex signal](#term-iq)
- [SigMF](#term-sigmf)

<a id="events"></a>
### Import and export external events

Share a JSON events document with source, time and integrity status that can be checked in the view.

**Starting point:** **External events** in the sidebar.

**You need**

- UTF-8 JSON with `schemaVersion: 1` and an `events` array, at most 5,000 events and 10,000,000 bytes per document.

**Steps**

1. Include a unique `id`, `source`, `sourceKind`, `protocolName`, `entityID`, `receivedAt`, `message` and `integrity`. For a test file, use `sourceKind: imported` and describe its origin explicitly.
2. Use ISO 8601 UTC dates, such as `2026-12-19T12:00:00Z`. Add `observedAt` only when the original capture time is known, and provide both valid coordinates or neither.
3. Click **Import events…**. Review an event in the table and, if it has a position, on the map. To save the current filtered subset, click **Export visible entries…**.

The integrity text describes what the producer checked. Import validates the document and treats messages as text. It does not recheck the protocol CRC or execute content.

**Expected result:** A valid batch appears as imported, with its declared source and separate import time. An invalid record rejects the entire batch.

**See also**

- [Read the map and listening history](#map)
- [Process recordings with file engines](#files)
- [JSON and CSV](#term-json)
- [UTC and local time](#term-utc)
- [CRC and FCS](#term-integrity)

<a id="settings"></a>
### Set language, appearance, data and backups

Configure RAZIEL and its help, manage data and keep a copy of your library.

**Starting point:** RAZIEL **Settings**.

**Steps**

1. Under **General and language**, set **Language** to Español or English. Help and app text update without restarting. The macOS Ayuda/Help menu and some system dialogs can still follow the macOS language.
2. Under **Audio**, choose source, device, channel, profiles and alerts. Under **Appearance and performance**, set the theme, text size, one of the four accent palettes and waterfall colors. **Lower power profile** limits the display to 5 FPS and reduces history, with independent audio processing.
3. Under **Library**, use **Show folder** to view the path or **Change library folder…** to prepare a move. Use **Create ZIP backup…** and choose an accessible location.
4. Under **Data and alerts**, choose manual or automatic updates for guides, satellites and conditions. For favorite-station alerts, enable them and grant macOS notification permission when prompted. App updates are under **General and language**.
5. Under **Connections and diagnostics**, review TCP/Rigctl profiles and the engine inventory. **Export local diagnostic…** saves version, engines and counters. Applying a profile prepares settings, and connecting requires a separate action.

The four accent palettes are **Graphite**, **Petroleum**, **Forest** and **Amber**. Local diagnostics exclude audio, received messages, callsigns, locations and personal file paths.

To recover a ZIP, extract it to a local folder and keep the files and indexes together. Use the preserved copy to recover data manually. Downloaded engines are managed separately. Ko-fi support is optional.

**Expected result:** Settings appear in the relevant panes. The ZIP is saved where selected and the diagnostic is generated only on request.

**See also**

- [Requirements, local help and experimental scope](#requirements)
- [Help appears in another language or shows an unexpected label](#help-language)
- [Save audio, settings and listening notes](#library)
- [Offline or missing a component](#offline)
- [Audio clips, samples drop or the waterfall is slow](#clipping)
- [Check and send tuning through Rigctl](#rigctl)

<a id="sigmf"></a>
### Import and export a SigMF I/Q recording

Keep complex samples together with the metadata needed to interpret them.

**Starting point:** **Reception library** → **I/Q · SigMF**.

**You need**

- A compatible `.sigmf-meta` and `.sigmf-data` pair, kept together with correct format and sample-rate metadata.

**Steps**

1. Click **Import SigMF…** and select the `.sigmf-meta` descriptor. Review the rate, format, frequency and date shown in the imported entry.
2. Select the recording and use **Export SigMF pair…** to save a file pair to your chosen folder. Keep both files together.
3. For a compatible LRPT capture, click **Prepare LRPT in SatDump**. Check all parameters and the capture time in SatDump offline before starting the job.

A checksum can detect file differences; it does not establish a station’s identity or confirm that metadata is correct. Complex I/Q is different from speaker audio.

**Expected result:** The library shows the I/Q recording and its metadata. Preparing LRPT fills in fields; it does not start decoding or radio reception.

**Where it is saved:** The SigMF subfolder of the library root. Exports go to the folder you choose.

**See also**

- [Save audio, settings and listening notes](#library)
- [Input and output formats](#data-formats)
- [SigMF](#term-sigmf)
- [I/Q and complex signal](#term-iq)
- [Process LRPT with SatDump offline](#satdump)

## Glossary

- [Radio and RAZIEL glossary](#glossary)
- [RF, audio and IF](#term-rf)
- [I/Q and complex signal](#term-iq)
- [AM](#term-am)
- [NFM and WFM](#term-nfm)
- [USB and LSB](#term-ssb)
- [Hz, kHz and MHz](#term-units)
- [S/s and kS/s](#term-samplerate)
- [PCM and byte order](#term-pcm)
- [Audio channel and RF channel](#term-channel)
- [FM discriminator](#term-discriminator)
- [De-emphasis](#term-deemphasis)
- [Squelch](#term-squelch)
- [dBFS](#term-dbfs)
- [dBm](#term-dbm)
- [dB, dBi and SNR](#term-db)
- [FFT and spectrum](#term-fft)
- [Waterfall](#term-waterfall)
- [Baud, bit/s and shift](#term-baud)
- [WPM and CW](#term-wpm)
- [ppm and image clock](#term-ppm)
- [VIS](#term-vis)
- [IOC and LPM](#term-ioc)
- [AGL, AMSL and antenna height](#term-agl)
- [DEM and HGT tiles](#term-dem)
- [ITM or Longley–Rice](#term-itm)
- [P.533, P.372 and BCR](#term-p533)
- [R12](#term-r12)
- [MUF, LUF and foF2](#term-muf)
- [Kp, SFI and F10.7](#term-kp)
- [D-RAP](#term-drap)
- [UTC and local time](#term-utc)
- [TX and RX](#term-rx)
- [Bearing and azimuth](#term-bearing)
- [Maidenhead grid square](#term-maidenhead)
- [SGP4 and SDP4](#term-sgp4)
- [TLE, GP and orbital epoch](#term-tle)
- [Doppler](#term-doppler)
- [AOS, LOS and line of sight](#term-los)
- [CPR](#term-cpr)
- [CRC and FCS](#term-integrity)
- [BCH, ECC and FEC](#term-bch)
- [LDPC](#term-ldpc)
- [ARQ and 4-of-7 code](#term-arq)
- [Capcode](#term-capcode)
- [DMR, CC, TS and TG](#term-dmr)
- [SigMF](#term-sigmf)
- [SHA-256 and SHA-512](#term-sha)
- [JSON and CSV](#term-json)
- [PNG](#term-png)
- [APRS and APRS-IS](#term-aprs)
- [ADS-B](#term-adsb)
- [AIS](#term-ais)
- [ACARS](#term-acars)
- [DRM](#term-drm)
- [FreeDV and Codec2](#term-freedv)

<a id="glossary"></a>
### Radio and RAZIEL glossary

Search for terms, open related entries and compare their units with the pane you are using.

Start with the terms you need. In the receiver, check whether a number refers to RF, audio or a complex sample. In planning, check units, date, source and what the estimate represents.

**See also**

- [RF, audio and IF](#term-rf)
- [I/Q and complex signal](#term-iq)
- [AM](#term-am)
- [NFM and WFM](#term-nfm)
- [USB and LSB](#term-ssb)
- [Hz, kHz and MHz](#term-units)
- [S/s and kS/s](#term-samplerate)
- [PCM and byte order](#term-pcm)
- [Audio channel and RF channel](#term-channel)
- [FM discriminator](#term-discriminator)
- [De-emphasis](#term-deemphasis)
- [Squelch](#term-squelch)
- [dBFS](#term-dbfs)
- [dBm](#term-dbm)
- [dB, dBi and SNR](#term-db)
- [FFT and spectrum](#term-fft)
- [Waterfall](#term-waterfall)
- [Baud, bit/s and shift](#term-baud)
- [WPM and CW](#term-wpm)
- [ppm and image clock](#term-ppm)
- [VIS](#term-vis)
- [IOC and LPM](#term-ioc)
- [AGL, AMSL and antenna height](#term-agl)
- [DEM and HGT tiles](#term-dem)
- [ITM or Longley–Rice](#term-itm)
- [P.533, P.372 and BCR](#term-p533)
- [R12](#term-r12)
- [MUF, LUF and foF2](#term-muf)
- [Kp, SFI and F10.7](#term-kp)
- [D-RAP](#term-drap)
- [UTC and local time](#term-utc)
- [TX and RX](#term-rx)
- [Bearing and azimuth](#term-bearing)
- [Maidenhead grid square](#term-maidenhead)
- [SGP4 and SDP4](#term-sgp4)
- [TLE, GP and orbital epoch](#term-tle)
- [Doppler](#term-doppler)
- [AOS, LOS and line of sight](#term-los)
- [CPR](#term-cpr)
- [CRC and FCS](#term-integrity)
- [BCH, ECC and FEC](#term-bch)
- [LDPC](#term-ldpc)
- [ARQ and 4-of-7 code](#term-arq)
- [Capcode](#term-capcode)
- [DMR, CC, TS and TG](#term-dmr)
- [SigMF](#term-sigmf)
- [SHA-256 and SHA-512](#term-sha)
- [JSON and CSV](#term-json)
- [PNG](#term-png)
- [APRS and APRS-IS](#term-aprs)
- [ADS-B](#term-adsb)
- [AIS](#term-ais)
- [ACARS](#term-acars)
- [DRM](#term-drm)
- [FreeDV and Codec2](#term-freedv)

<a id="term-rf"></a>
### RF, audio and IF

RF is the radio frequency picked up at the antenna, audio is the demodulated tones, and IF is an intermediate frequency. In RAZIEL, you might tune 7.040 MHz in the SDR and see a 700 Hz audio tone. Dream expects real IF, an intermediate signal still carrying its modulation.

**See also**

- [Listen to audio and decode it again](#audio)
- [Process recordings with file engines](#files)
- [I/Q and complex signal](#term-iq)

<a id="term-iq"></a>
### I/Q and complex signal

I is in-phase and Q is quadrature. Each pair is a complex sample containing amplitude and phase, useful for demodulation and distinguishing either side of the RF center. File engines and SatDump ask for format, center and rate. Two ordinary audio channels do not become I/Q merely by being stereo.

**See also**

- [Process recordings with file engines](#files)
- [Process LRPT with SatDump offline](#satdump)
- [RF, audio and IF](#term-rf)

<a id="term-am"></a>
### AM

Amplitude modulation carries a signal in amplitude variations. In the ACARS profile, AM is the SDR mode that supplies the decoder with tones. Filter width is expressed in Hz and must preserve the full signal.

**See also**

- [Listen to audio and decode it again](#audio)
- [ACARS](#term-acars)

<a id="term-nfm"></a>
### NFM and WFM

FM carries information in frequency variations. NFM is narrowband FM and WFM is wideband FM. They are different SDR modes and bandwidths. DMR needs flat NFM discriminator audio. A WFM broadcast output with voice filters serves another purpose.

**See also**

- [Decode digital voice with DSD-neo](#voice)
- [FM discriminator](#term-discriminator)

<a id="term-ssb"></a>
### USB and LSB

USB and LSB mean upper and lower sideband. HF profiles tell you which to select. A signal whose audio falls 1,500 Hz above the dial in USB may fall outside the filter if you switch to LSB. USB here names the RF mode.

**See also**

- [Listen to audio and decode it again](#audio)
- [Plan an HF reception or link](#hf)
- [RF, audio and IF](#term-rf)

<a id="term-units"></a>
### Hz, kHz and MHz

One Hz is one cycle per second. 1 kHz is 1,000 Hz and 1 MHz is 1,000 kHz. The guide uses kHz while Rigctl asks for MHz. For example, 9,655 kHz is 9.655 MHz or 9655000 Hz. Check the field’s unit.

**See also**

- [Listen to audio and decode it again](#audio)
- [Look up a station and log a reception](#stations)
- [Check and send tuning through Rigctl](#rigctl)

<a id="term-samplerate"></a>
### S/s and kS/s

Rate is samples per second. 48 kS/s is 48,000 audio samples per second per channel, or 48,000 I/Q pairs per second for complex data. The rate appears in audio, file engines and SatDump. RF bandwidth in Hz and sample rate measure different things.

**See also**

- [Connect local TCP PCM audio](#tcp)
- [Process recordings with file engines](#files)
- [I/Q and complex signal](#term-iq)

<a id="term-pcm"></a>
### PCM and byte order

PCM or pulse-code modulation represents samples as numerical values. In TCP, s16le is signed 16-bit integers with the least significant byte first. Float32le uses 32-bit floats in that byte order. A raw stream carries no header with sample rate or channel count.

**See also**

- [Connect local TCP PCM audio](#tcp)
- [S/s and kS/s](#term-samplerate)
- [Audio channel and RF channel](#term-channel)

<a id="term-channel"></a>
### Audio channel and RF channel

An audio channel is a track such as left or right. Mixing averages tracks. If the tone is on the left only, choosing that track retains its samples. In file engines, an RF channel is the signal frequency within a capture, in Hz.

**See also**

- [Listen to audio and decode it again](#audio)
- [Process recordings with file engines](#files)
- [RF, audio and IF](#term-rf)

<a id="term-discriminator"></a>
### FM discriminator

This demodulator output follows instantaneous frequency deviation. DMR, POCSAG and radiosonde profiles call for FM discriminator audio, often flat and free of voice processing. It can travel in WAV or TCP PCM if those characteristics are preserved.

**See also**

- [Decode digital voice with DSD-neo](#voice)
- [Process recordings with file engines](#files)
- [NFM and WFM](#term-nfm)

<a id="term-deemphasis"></a>
### De-emphasis

This filter attenuates higher frequencies to compensate for pre-emphasis in some FM transmissions. It appears in discriminator profiles. Disable it for DMR when flat audio is required because it changes the tones or transitions the engine analyzes.

**See also**

- [Decode digital voice with DSD-neo](#voice)
- [FM discriminator](#term-discriminator)

<a id="term-squelch"></a>
### Squelch

Squelch closes the receiver audio below a threshold or when the signal is not accepted. It can cut the beginning of a short burst. In discriminator data workflows, disable it when the profile calls for continuous input.

**See also**

- [Decode digital voice with DSD-neo](#voice)
- [There is a level or spectrum but no decoded data](#no-data)

<a id="term-dbfs"></a>
### dBFS

Decibels relative to digital full scale. In the audio meter and spectrum, 0 dBFS is the scale ceiling and −20 dBFS is a lower level. Repeated peaks at the ceiling can indicate clipping. A dBFS reading does not give calibrated RF power.

**See also**

- [Audio clips, samples drop or the waterfall is slow](#clipping)
- [dB, dBi and SNR](#term-db)
- [dBm](#term-dbm)

<a id="term-dbm"></a>
### dBm

Power relative to 1 mW. 0 dBm is 1 mW and −30 dBm is 1 µW. In HF or terrain it can be estimated power at the receiver input. Check the source before treating it as a measurement.

**See also**

- [Plan an HF reception or link](#hf)
- [Calculate terrain paths and VHF/UHF coverage](#terrain)
- [dBFS](#term-dbfs)

<a id="term-db"></a>
### dB, dBi and SNR

dB expresses a logarithmic ratio. +10 dB is ten times the power. dBi is antenna gain relative to isotropic. SNR is signal-to-noise ratio, usually in dB and tied to the bandwidth considered. In the planner, +10 dB SNR means signal power is ten times noise power.

**See also**

- [Plan an HF reception or link](#hf)
- [Calculate terrain paths and VHF/UHF coverage](#terrain)
- [dBm](#term-dbm)

<a id="term-fft"></a>
### FFT and spectrum

FFT is the fast Fourier transform. It places a block of samples into frequency bins to draw a spectrum. A peak at 700 Hz in the receiver shows energy at that audio tone. Resolution depends on window size and sample rate.

**See also**

- [Listen to audio and decode it again](#audio)
- [Compare signals in the workshop](#workshop)
- [Waterfall](#term-waterfall)

<a id="term-waterfall"></a>
### Waterfall

A waterfall is a spectrum history. One axis shows frequency, the other time, and color represents level. A persistent streak shows repeated energy at the same frequency. FPS controls drawing, while DSP processes audio at its own rate.

**See also**

- [Compare signals in the workshop](#workshop)
- [Audio clips, samples drop or the waterfall is slow](#clipping)
- [FFT and spectrum](#term-fft)

<a id="term-baud"></a>
### Baud, bit/s and shift

Baud means symbols/s and bit/s means bits per second. They can match for binary signaling. FSK shift is the separation between tones in Hz, such as 170 Hz in RTTY or NAVTEX. Adjusting center frequency does not change that separation.

**See also**

- [Choose a decoding mode](#modes)
- [Listen to audio and decode it again](#audio)
- [Hz, kHz and MHz](#term-units)

<a id="term-wpm"></a>
### WPM and CW

WPM is words per minute, a standardized Morse speed. CW means continuous wave, keyed to make dots and dashes. The receiver sample uses 20 WPM and a 700 Hz audio tone.

**See also**

- [Your first Morse / CW reception](#start)
- [Choose a decoding mode](#modes)

<a id="term-ppm"></a>
### ppm and image clock

Parts per million express a relative error. A 100 ppm correction corresponds to a 0.01% change. In image decoding it can compensate for drift that slants the lines. Verify sign and magnitude by decoding the same recording again.

**See also**

- [Receive SSTV, fax, APT and Hellschreiber](#images)
- [SSTV has no VIS detection or the image slants](#sstv-problem)

<a id="term-vis"></a>
### VIS

Vertical Interval Signaling identifies an SSTV format in header tones. **Auto VIS** uses classic, extended or Narrow codes it recognizes. A file beginning after the header may require manual format selection.

**See also**

- [Receive SSTV, fax, APT and Hellschreiber](#images)
- [SSTV has no VIS detection or the image slants](#sstv-problem)

<a id="term-ioc"></a>
### IOC and LPM

IOC is the index of cooperation, a radiofax geometry convention. LPM means lines per minute and sets scan speed. An IOC 576 broadcast at 120 LPM sends two lines per second. In manual radiofax you set both.

**See also**

- [Receive SSTV, fax, APT and Hellschreiber](#images)
- [ppm and image clock](#term-ppm)

<a id="term-agl"></a>
### AGL, AMSL and antenna height

AGL means above ground level. AMSL means above mean sea level. In terrain modeling, ground at 900 m AMSL and an antenna 10 m AGL put the antenna center at 910 m AMSL.

**See also**

- [Calculate terrain paths and VHF/UHF coverage](#terrain)
- [DEM and HGT tiles](#term-dem)
- [ITM or Longley–Rice](#term-itm)

<a id="term-dem"></a>
### DEM and HGT tiles

A DEM is a digital elevation model, a grid of heights. HGT is the SRTM tile format RAZIEL reads. Its spacing can be one or three arcseconds. A cell with no elevation stays unknown, even on the map.

**See also**

- [Calculate terrain paths and VHF/UHF coverage](#terrain)
- [Coverage looks circular or cells lack terrain](#terrain-problem)
- [AGL, AMSL and antenna height](#term-agl)

<a id="term-itm"></a>
### ITM or Longley–Rice

The Irregular Terrain Model estimates propagation loss in dB using terrain and other parameters. RAZIEL applies it to paths and grid cells. A ridge can increase loss even when both endpoints are inside the smooth-Earth horizon.

**See also**

- [Calculate terrain paths and VHF/UHF coverage](#terrain)
- [DEM and HGT tiles](#term-dem)
- [dB, dBi and SNR](#term-db)

<a id="term-p533"></a>
### P.533, P.372 and BCR

ITU-R P.533 models HF ionospheric links, and P.372 characterizes radio noise. The planner shows BCR (basic circuit reliability) as modeled percentage attainment of the SNR threshold. A 75% value depends on the assumptions and does not measure actual receiver readings.

**See also**

- [Plan an HF reception or link](#hf)
- [dB, dBi and SNR](#term-db)
- [R12](#term-r12)

<a id="term-r12"></a>
### R12

R12 is the 12-month smoothed sunspot number used by P.533 for the selected UTC month. It is unitless. R12 of zero can be a valid value. An ITU monthly value may be forecast, and a manually entered value is an assumption.

**See also**

- [Plan an HF reception or link](#hf)
- [Kp, SFI and F10.7](#term-kp)

<a id="term-muf"></a>
### MUF, LUF and foF2

MUF is the maximum usable frequency for a path, and LUF is its lowest usable frequency given noise and signal conditions. foF2 is the critical frequency of the F2 layer at vertical incidence, measured by an ionosonde. They are usually given in MHz. A 6 MHz foF2 does not determine the MUF of a particular oblique path.

**See also**

- [Plan an HF reception or link](#hf)
- [P.533, P.372 and BCR](#term-p533)

<a id="term-kp"></a>
### Kp, SFI and F10.7

Kp is a unitless planetary geomagnetic activity index from 0 to 9. SFI is the solar flux index, commonly F10.7 at a wavelength of 10.7 cm, in solar flux units (sfu). They appear in propagation conditions. High Kp can accompany disturbances, with impact varying by path and time.

**See also**

- [Plan an HF reception or link](#hf)
- [R12](#term-r12)
- [D-RAP](#term-drap)

<a id="term-drap"></a>
### D-RAP

D-Region Absorption Prediction is NOAA’s D-region absorption model. The propagation view shows the cell and its time. Absorption is measured in dB. A vertical absorption reference of 1 dB is not a range estimate for a particular path.

**See also**

- [Plan an HF reception or link](#hf)
- [Kp, SFI and F10.7](#term-kp)

<a id="term-utc"></a>
### UTC and local time

UTC is Coordinated Universal Time. In a file, the trailing Z in `2026-12-19T12:00:00Z` means UTC. Guides and FT8/FT4 use a UTC reference, while the map can filter by local time. Observation and download times are kept separately.

**See also**

- [Look up a station and log a reception](#stations)
- [FT8 or FT4 shows no messages](#ft8-problem)
- [Import and export external events](#events)

<a id="term-rx"></a>
### TX and RX

TX means transmitter or transmission. RX means receiver or reception. In HF listening, the broadcaster is TX and the antenna you hear through is RX, even when accessed over the internet. In a two-way link, TX and RX switch for the reverse path calculation.

**See also**

- [Plan an HF reception or link](#hf)
- [Save audio, settings and listening notes](#library)
- [Listen through KiwiSDR](#kiwi)

<a id="term-bearing"></a>
### Bearing and azimuth

Bearing or azimuth is the horizontal angle from north, in degrees and usually clockwise. 90° is east. Read TX → RX from the transmitter, and satellite azimuth from the observer.

**See also**

- [Read the map and listening history](#map)
- [Plan an HF reception or link](#hf)
- [Find radio passes in the next hour](#satellites)

<a id="term-maidenhead"></a>
### Maidenhead grid square

This is an alphanumeric locator used in amateur radio. Four characters, such as `FF46`, identify a 2° longitude by 1° latitude rectangle, not a point. It appears in activity queries such as PSK Reporter. Its width in km varies with latitude.

**See also**

- [Plan an HF reception or link](#hf)
- [Look up bands, repeaters, licenses and APRS](#consultations)

<a id="term-sgp4"></a>
### SGP4 and SDP4

These orbital propagation models predict position and velocity from general elements. RAZIEL uses the solution to calculate passes, elevation and Doppler relative to the observer. An old orbital epoch and local obstructions limit practical use.

**See also**

- [Find radio passes in the next hour](#satellites)
- [TLE, GP and orbital epoch](#term-tle)
- [Doppler](#term-doppler)

<a id="term-tle"></a>
### TLE, GP and orbital epoch

TLE (two-line element set) is the traditional two-line orbital element format. GP means General Perturbations data, also available in structured formats. The UTC epoch is the orbit’s reference time. A recent download can contain an older epoch.

**See also**

- [Find radio passes in the next hour](#satellites)
- [The refresh fails or satellite passes look stale](#satellite-problem)
- [SGP4 and SDP4](#term-sgp4)

<a id="term-doppler"></a>
### Doppler

This is the apparent frequency change caused by relative motion, measured in Hz or kHz. A downlink is generally received higher as the satellite approaches and lower as it recedes. The view computes the offset for the chosen frequency. A transponder range may use its center as the reference.

**See also**

- [Find radio passes in the next hour](#satellites)
- [AOS, LOS and line of sight](#term-los)
- [Hz, kHz and MHz](#term-units)

<a id="term-los"></a>
### AOS, LOS and line of sight

For satellites, AOS means acquisition of signal and LOS means loss of signal based on model horizon crossings. In terrain, LOS can also mean line of sight. An AOS of 12:00 does not account for buildings, mountains or transmitter activity.

**See also**

- [Find radio passes in the next hour](#satellites)
- [Calculate terrain paths and VHF/UHF coverage](#terrain)
- [SGP4 and SDP4](#term-sgp4)

<a id="term-cpr"></a>
### CPR

Compact Position Reporting is a compact ADS-B position encoding. It uses even and odd frames to resolve global position, or a suitable reference to resolve local position depending on the decoder. An aircraft identifier alone does not supply latitude and longitude.

**See also**

- [Process recordings with file engines](#files)
- [Import and export external events](#events)
- [ADS-B](#term-adsb)

<a id="term-integrity"></a>
### CRC and FCS

CRC means cyclic redundancy check. FCS (frame check sequence) is an integrity field at the end of a frame, such as AX.25, and can contain a CRC. A frame with a valid FCS passed that check. The result does not authenticate its sender.

**See also**

- [Choose a decoding mode](#modes)
- [Import and export external events](#events)
- [BCH, ECC and FEC](#term-bch)

<a id="term-bch"></a>
### BCH, ECC and FEC

BCH is the Bose–Chaudhuri–Hocquenghem family used, for example, in POCSAG. ECC means error-correcting code and in the DSC pane can also refer to the message’s error check character. FEC, forward error correction, adds redundancy so data can be recovered without a retransmission. Correction is limited by the code and receiver.

**See also**

- [Choose a decoding mode](#modes)
- [CRC and FCS](#term-integrity)
- [ARQ and 4-of-7 code](#term-arq)

<a id="term-ldpc"></a>
### LDPC

LDPC is a low-density parity-check code. FT8 and FT4 use it alongside CRC to recover and validate blocks. A message appears when the engine acquires a compatible slot and satisfies its checks.

**See also**

- [Choose a decoding mode](#modes)
- [FT8 or FT4 shows no messages](#ft8-problem)
- [CRC and FCS](#term-integrity)

<a id="term-arq"></a>
### ARQ and 4-of-7 code

ARQ (automatic repeat request) is a way to request retransmission. SITOR-A is observed in RX without replying. CCIR 476’s 4-of-7 code requires four ones in each seven-bit symbol. Passing that symbol check is not a CRC for the whole message.

**See also**

- [Choose a decoding mode](#modes)
- [BCH, ECC and FEC](#term-bch)
- [CRC and FCS](#term-integrity)

<a id="term-capcode"></a>
### Capcode

This is a pager destination address, visible in POCSAG or FLEX. A capcode may come with a number, text or an empty alert. For example, the same number may appear in successive alerts to the same logical destination.

**See also**

- [Choose a decoding mode](#modes)
- [BCH, ECC and FEC](#term-bch)

<a id="term-dmr"></a>
### DMR, CC, TS and TG

DMR means Digital Mobile Radio. CC is color code, the channel access identifier. TS is time slot, one of two slots. TG is talkgroup, the logical conversation group. For example, CC 1, TS 2 and TG 91 describe a call or frame. Those values do not guarantee decoded speech.

**See also**

- [Decode digital voice with DSD-neo](#voice)
- [DMR has no data, engine or voice](#dmr-problem)
- [FM discriminator](#term-discriminator)

<a id="term-sigmf"></a>
### SigMF

Signal Metadata Format accompanies an I/Q recording with metadata for format, rate, center and capture time if known. Keep matching `.sigmf-data` and `.sigmf-meta` files together. Check that the metadata describe the selected capture.

**See also**

- [Process recordings with file engines](#files)
- [Process LRPT with SatDump offline](#satdump)
- [I/Q and complex signal](#term-iq)

<a id="term-sha"></a>
### SHA-256 and SHA-512

These functions calculate 256- or 512-bit digests to identify file contents. In hexadecimal they take 64 or 128 characters respectively. Official DSD-neo uses a SHA-256 download check. A digest alone does not establish file provenance.

**See also**

- [Decode digital voice with DSD-neo](#voice)
- [Set language, appearance, data and backups](#settings)

<a id="term-json"></a>
### JSON and CSV

JSON represents structured data for things like events and engine logs. CSV represents delimited rows and is used, for example, to import tables into the guide. The event importer requires JSON with `schemaVersion: 1`. Changing a filename extension does not convert the data.

**See also**

- [Import and export external events](#events)
- [Look up a station and log a reception](#stations)

<a id="term-png"></a>
### PNG

Portable Network Graphics is a lossless image format. RAZIEL uses it to save SSTV, fax, APT or Hell pixels. For example, you can later inspect a Hell raster as an image. To decode again, keep the original audio as well.

**See also**

- [Receive SSTV, fax, APT and Hellschreiber](#images)
- [Save audio, settings and listening notes](#library)

<a id="term-aprs"></a>
### APRS and APRS-IS

Automatic Packet Reporting System carries positions, messages or other radio packet data. APRS-IS aggregates packets on the internet. On the map, provenance distinguishes a frame you decoded from data delivered over the internet. A position alone does not establish local coverage.

**See also**

- [Look up bands, repeaters, licenses and APRS](#consultations)
- [Read the map and listening history](#map)
- [Choose a decoding mode](#modes)

<a id="term-adsb"></a>
### ADS-B

Automatic Dependent Surveillance–Broadcast can carry aircraft identity and position. The file engine accepts I/Q according to its profile. A CPR position represents a message from the capture, with that capture’s time and source.

**See also**

- [Process recordings with file engines](#files)
- [CPR](#term-cpr)
- [Import and export external events](#events)

<a id="term-ais"></a>
### AIS

Automatic Identification System is a maritime system broadcasting identity and other navigation data, sometimes including coordinates. RAZIEL processes AIS with AIS-catcher from I/Q. An MMSI identity without coordinates does not plot a position.

**See also**

- [Process recordings with file engines](#files)
- [Read the map and listening history](#map)
- [I/Q and complex signal](#term-iq)

<a id="term-acars"></a>
### ACARS

Aircraft Communications Addressing and Reporting System exchanges aircraft messages. The RAZIEL receiver uses VHF AM audio and can show flight, registration and label. Some ADS-C applications supply position. An ACARS frame does not necessarily contain coordinates.

**See also**

- [Choose a decoding mode](#modes)
- [Read the map and listening history](#map)
- [AM](#term-am)

<a id="term-drm"></a>
### DRM

Digital Radio Mondiale is digital broadcasting. Dream in RAZIEL handles HF DRM from real IF at 12 kHz in a 48 kHz WAV. Service information and voice are separate results. Classic AAC support does not imply xHE-AAC or DRM+ compatibility.

**See also**

- [Process recordings with file engines](#files)
- [RF, audio and IF](#term-rf)

<a id="term-freedv"></a>
### FreeDV and Codec2

FreeDV is a family of amateur digital voice modes. Included classic modes use Codec2 and generate 8 kHz voice WAV when audio is recovered. The selector offers 1600, 700C, 700D and 700E. RADE and 2020 have different requirements and are outside this workflow.

**See also**

- [Process recordings with file engines](#files)
- [Decode digital voice with DSD-neo](#voice)

## Troubleshooting

- [Find the cause of a problem](#problems)
- [There is no input, level or sample count](#no-input)
- [There is a level or spectrum but no decoded data](#no-data)
- [Audio clips, samples drop or the waterfall is slow](#clipping)
- [I saved a reception and the library is still empty](#empty-library)
- [SSTV has no VIS detection or the image slants](#sstv-problem)
- [FT8 or FT4 shows no messages](#ft8-problem)
- [DMR has no data, engine or voice](#dmr-problem)
- [The guide does not transfer the TX site to the planner](#guide-problem)
- [Coverage looks circular or cells lack terrain](#terrain-problem)
- [The refresh fails or satellite passes look stale](#satellite-problem)
- [Offline or missing a component](#offline)
- [Help appears in another language or shows an unexpected label](#help-language)

<a id="problems"></a>
### Find the cause of a problem

Start with the source and the mode’s input contract. Then open the article for your symptom.

**Starting point:** **RAZIEL Help** menu item or the help button in the affected pane.

**Steps**

1. If the problem involves reception, stop the session before changing the source. Decode the CW sample to check the basic file path.
2. Compare what fails with what works. Note the version, source, format, channel, rate, mode and engine status. Save a diagnostic from **Connections and diagnostics** if needed.
3. Change one setting at a time and check the level, acquisition state and expected output. For external queries, note the provider, data date and local cache status.

**Expected result:** You can identify whether the issue is in input, interpretation, saving, calculation or external data, and repeat a specific check.

**See also**

- [There is no input, level or sample count](#no-input)
- [There is a level or spectrum but no decoded data](#no-data)
- [Audio clips, samples drop or the waterfall is slow](#clipping)
- [I saved a reception and the library is still empty](#empty-library)
- [SSTV has no VIS detection or the image slants](#sstv-problem)
- [FT8 or FT4 shows no messages](#ft8-problem)
- [DMR has no data, engine or voice](#dmr-problem)
- [The guide does not transfer the TX site to the planner](#guide-problem)
- [Coverage looks circular or cells lack terrain](#terrain-problem)
- [The refresh fails or satellite passes look stale](#satellite-problem)
- [Offline or missing a component](#offline)
- [Help appears in another language or shows an unexpected label](#help-language)

<a id="no-input"></a>
### There is no input, level or sample count

Check source, device, permission and channel in that order.

**Starting point:** Receiver for the affected mode.

**Steps**

1. Click **Stop** if active. Review **Input source** and the device or server; use **Refresh** if you recently connected or installed a device.
2. For a microphone or macOS audio input, check microphone permission in Privacy & Security. If you use VB-Cable, make sure the SDR sends output to the matching virtual input.
3. Review **Audio channel**. Try the channel carrying the signal. Start **Listen** and check the rate, level and sample count. For TCP or KiwiSDR, check the connection and confirm the producer is supplying PCM.

**Expected result:** The level and count change with the signal. If the sample file works but live input stays at zero, focus on the live path.

**See also**

- [Listen to audio and decode it again](#audio)
- [Receive from an SDR or audio device](#sdr-audio)
- [Connect local TCP PCM audio](#tcp)
- [Listen through KiwiSDR](#kiwi)
- [There is a level or spectrum but no decoded data](#no-data)

<a id="no-data"></a>
### There is a level or spectrum but no decoded data

Identify whether the input is audio, discriminator, real IF or I/Q, and check what the mode needs.

**Starting point:** Receiver or **Engines and recordings**.

**Steps**

1. Compare the mode’s contract with your recording. Do not use regular audio WAV as I/Q. For DMR or radiosondes, check for discriminator audio. For HF DRM, check for real IF.
2. Review SDR mode, bandwidth and channel. For tone-based modes, center the signal using **Audio (Hz)** and check variant and inversion. For I/Q, confirm rate, format, center and RF channel if requested.
3. Try a known sample in the same mode or a capture with known provenance. Look for sync and at least one result you can verify.

**Expected result:** A compatible signal yields text, a frame, an image or voice, depending on the mode. A nonzero level only confirms that samples are arriving.

**See also**

- [Listen to audio and decode it again](#audio)
- [Process recordings with file engines](#files)
- [Decode digital voice with DSD-neo](#voice)
- [I/Q and complex signal](#term-iq)
- [FM discriminator](#term-discriminator)
- [FT8 or FT4 shows no messages](#ft8-problem)

<a id="clipping"></a>
### Audio clips, samples drop or the waterfall is slow

Distinguish audio clipping, buffer drops and drawing speed.

**Starting point:** Receiver input meters and **Appearance and performance** under **Settings**.

**Steps**

1. If peaks approach 0 dBFS and clipping increases, reduce level or gain at the source. Repeat with the same signal.
2. If sample drops increase, reduce simultaneous workload and capture again. Check the audio counter independently of screen activity.
3. If only the waterfall is slow, check **Maximum rate** and **Lower power profile**. The 5 FPS setting can appear slower while audio continues uninterrupted.

**Expected result:** Clipping or drop counters stop increasing for a comparable signal. Drawing speed changes with the display setting while audio sample rate stays the same.

**See also**

- [Listen to audio and decode it again](#audio)
- [Set language, appearance, data and backups](#settings)
- [dBFS](#term-dbfs)
- [Waterfall](#term-waterfall)

<a id="empty-library"></a>
### I saved a reception and the library is still empty

Complete the second save step and check filters and trash.

**Starting point:** **Reception library**.

**Steps**

1. If you only clicked **Save reception**, also click **Save current file** in the library. For live reception, first save a file with your recorder or create a note with **Log a reception without audio…**.
2. Clear the search or type filters. Check the internal trash and restore the entry if it was there. Refresh the view.
3. If the folder changed, use **Show folder** in **Settings** and check the active location. Before importing again, check file access and the 1 GB limit.

**Expected result:** The recording or observation appears in the active library with the expected source.

**See also**

- [Your first Morse / CW reception](#start)
- [Save audio, settings and listening notes](#library)
- [Set language, appearance, data and backups](#settings)

<a id="sstv-problem"></a>
### SSTV has no VIS detection or the image slants

Check the header, format, start time and clock drift.

**Starting point:** **SSTV** with the recording open.

**Steps**

1. If detection is missing, check that the capture includes the start and the filter passes the header. Try **Auto VIS** with a known sample. If your file starts late, choose the known format in **SSTV format**.
2. For Robot 36C with suspected nonstandard header parity, enable **Robot 36C: allow nonstandard VIS parity** to try the file.
3. If the image slants, review automatic sync and clock correction. Try **Start** and **ppm** in manual settings as appropriate, then click **Decode again**.

**Expected result:** Lines align, or you can document that a partial file lacks enough start or sync information.

**See also**

- [Receive SSTV, fax, APT and Hellschreiber](#images)
- [Audio clips, samples drop or the waterfall is slow](#clipping)
- [VIS](#term-vis)
- [ppm and image clock](#term-ppm)

<a id="ft8-problem"></a>
### FT8 or FT4 shows no messages

Check that the mode, USB signal and first-slot alignment match.

**Starting point:** **FT8** or **FT4** in the receiver.

**Steps**

1. Confirm you selected FT8 or FT4 to match the signal and that USB audio preserves the required bandwidth.
2. For live reception, synchronize the Mac clock and allow several full 15 s slots for FT8 or 7.5 s slots for FT4.
3. For a file, check **First WAV window start (s)** relative to the start of the recording. Try **Example** to reset the offset to zero and check a known capture.

**Expected result:** Validated messages appear after a slot with a compatible signal, or the sample isolates the issue to your own file or input.

**See also**

- [Choose a decoding mode](#modes)
- [There is a level or spectrum but no decoded data](#no-data)
- [UTC and local time](#term-utc)
- [LDPC](#term-ldpc)

<a id="dmr-problem"></a>
### DMR has no data, engine or voice

Check the engine first, then the NFM input, then the protocol and slots.

**Starting point:** **Digital voice / DSD**.

**Steps**

1. Confirm macOS 26 or later and that the view shows an installed engine. If it is missing, start its download in the same view and check the status.
2. Select DMR and the discriminator channel. Check for flat NFM without de-emphasis or squelch. Reprocess the recording and look for activity, sync, CC and slots.
3. If data appear but there is no voice, check the slot and call type. Try a known DMR file with clear speech. The synthetic M17 example tests data packets and requires switching back to DMR afterward.

**Expected result:** The engine interprets valid frames, or its status identifies the missing stage. A session with call data can produce a silent WAV.

**See also**

- [Decode digital voice with DSD-neo](#voice)
- [There is a level or spectrum but no decoded data](#no-data)
- [Requirements, local help and experimental scope](#requirements)
- [DMR, CC, TS and TG](#term-dmr)
- [FM discriminator](#term-discriminator)

<a id="guide-problem"></a>
### The guide does not transfer the TX site to the planner

Resolve the published site before calculating and preserve unknown fields as unknown.

**Starting point:** **Radio guide** and **HF planner**.

**Steps**

1. Review the row, UTC time, frequency and source. Click **Plan listening** on that card.
2. Under **TX site**, select the appropriate candidate if several appear. If the site remains unresolved, find documented coordinates or log the observation without completing TX.
3. For a P.533 estimate, check power and R12 as well. Use published values only as assumptions and confirm which site, schedule and month they describe.

**Expected result:** The planner shows an explicit site for the path, or preserves the observation without inventing a location.

**See also**

- [Look up a station and log a reception](#stations)
- [Plan an HF reception or link](#hf)
- [Save audio, settings and listening notes](#library)
- [R12](#term-r12)

<a id="terrain-problem"></a>
### Coverage looks circular or cells lack terrain

Check whether you are viewing the reference horizon or a grid with valid DEM cells.

**Starting point:** **Conditions and propagation**, VHF/UHF pane.

**Steps**

1. Make sure you ran **Calculate terrain grid**. If you see a horizon circle, interpret it as smooth-Earth geometry.
2. Check the DEM source and HGT tile coverage for the whole area. For the online DEM, check that it loads; for local use, try the correct folder. Keep cells without elevation marked as unknown.
3. Check AGL heights and threshold. Calculate a link crossing a visible ridge to compare the profile with the grid.

**Expected result:** The grid and profile show terrain effects where data exist and gaps where they are missing.

**See also**

- [Calculate terrain paths and VHF/UHF coverage](#terrain)
- [Offline or missing a component](#offline)
- [DEM and HGT tiles](#term-dem)
- [ITM or Longley–Rice](#term-itm)
- [AGL, AMSL and antenna height](#term-agl)

<a id="satellite-problem"></a>
### The refresh fails or satellite passes look stale

Distinguish fetch date, orbital epoch, frequencies and status report.

**Starting point:** Satellites under **Radio queries**.

**Steps**

1. Click **Refresh data**. Check which data group failed and whether a copy is available. An orbit older than seven days should be updated before relying on pass times.
2. Check the saved location and search again. Lower minimum elevation or extend to 48 h to check whether a filter is hiding a pass.
3. If there is an orbit but no downlink frequency, keep the geometric prediction and review the catalog before estimating Doppler for that transmitter.

**Expected result:** You can identify a valid orbit and current location, or the specific data still needed for a useful calculation.

**See also**

- [Find radio passes in the next hour](#satellites)
- [Offline or missing a component](#offline)
- [TLE, GP and orbital epoch](#term-tle)
- [SGP4 and SDP4](#term-sgp4)

<a id="offline"></a>
### Offline or missing a component

Identify what depends on remote data or an external engine, then check the available local output.

**Starting point:** The pane showing the missing component or refresh error.

**Steps**

1. For guides, satellites and conditions, check the source, data date and cache status. Keep local work available and refresh again when you can connect.
2. For file engines, check **Engine** and its executable, macOS version and format. For SatDump or fldigi, confirm the installation and needed component there. For local terrain, check the HGT folder.
3. Try the CW sample to check that the basic local workflow is available. When connectivity or the correct component returns, retry just the affected action.

**Expected result:** Help and available local workflows work, and you can identify the service, executable or data blocking the affected task.

**See also**

- [Requirements, local help and experimental scope](#requirements)
- [Process recordings with file engines](#files)
- [Set language, appearance, data and backups](#settings)
- [Process LRPT with SatDump offline](#satdump)
- [Calculate terrain paths and VHF/UHF coverage](#terrain)

<a id="help-language"></a>
### Help appears in another language or shows an unexpected label

Check the app language and distinguish app text from macOS menus.

**Starting point:** **Settings** → **General and language**.

**Steps**

1. Select Español or English under **Language**. Return to help from the ? button or **RAZIEL Help** menu item.
2. Search for the first CW reception and check its title and steps. Some protocol names, received messages and device names retain their original form.

**Expected result:** Help text follows the selected language without restarting RAZIEL. The system menu heading can remain in the macOS language.

**See also**

- [Set language, appearance, data and backups](#settings)
- [Requirements, local help and experimental scope](#requirements)
- [Your first Morse / CW reception](#start)
- [Radio and RAZIEL glossary](#glossary)

## Data and requirements

- [Local files, retention and backups](#data)
- [Input and output formats](#data-formats)
- [Permissions, internet and provenance](#data-privacy)

<a id="data"></a>
### Local files, retention and backups

Find where recordings, jobs and preferences are stored and how to keep a verifiable local backup.

The default root is `~/Library/Application Support/RadioWorkbench`. It retains the historical RadioWorkbench name for compatibility. The library uses `Recepciones` (audio and observations, with `library.json`) and `SigMF` (I/Q recordings, with `index.json`). In **Settings** → **Library**, use **Show folder** to find the active root, which can differ if you changed it.

Input profiles are stored in `~/Library/Application Support/RadioWorkbench/InputProfiles.json`. App preferences use the `cl.sebastian.RadioWorkbench` domain. File-engine and LRPT job results have their own folders under `RadioWorkbench/DecoderJobs` and `RadioWorkbench/SatDumpJobs`; open them through **Show products** or **View products in Finder**.

The library keeps a copy of each imported audio file up to 1 GiB (1,073,741,824 bytes), with its mode and settings. It records import time and original capture time separately when the latter is known. The internal trash supports restoring entries and retains their files. It does not automatically delete recordings.

The external events list retains the latest 5,000 events in memory and the table shows up to 200 rows from the current filter. A file engine displays the latest 500 events from its job. These display limits are separate from the library copy or any exports you keep.

In **Settings** → **Library**, click **Create ZIP backup…** and choose a location separate from the active library. The ZIP includes both libraries, their indexes, `preferences.json` and `InputProfiles.json` if present. Jobs, caches and engines are outside the backup.

To recover, extract the ZIP into a separate local folder and check that `Recepciones` and `SigMF` still contain their indexes and files. Keep the ZIP and the previous library while verifying the extracted copy. Recovery is manual. **Change library folder…** is a verified move of the active library to an empty destination; it does not restore a ZIP.

**See also**

- [Save audio, settings and listening notes](#library)
- [Set language, appearance, data and backups](#settings)
- [Import and export external events](#events)
- [Input and output formats](#data-formats)
- [Permissions, internet and provenance](#data-privacy)

<a id="data-formats"></a>
### Input and output formats

Check what each workflow accepts and which metadata you need to keep.

**Open audio** uses the macOS AVFoundation reader. Start with a PCM WAV containing demodulated audio. Other containers depend on whether AVFoundation can open the codec and whether the file meets the mode’s input contract. Check the sample rate and channel. Empty files, nonexistent channels and nonfinite samples are invalid inputs.

In **Engines and recordings**, read the contract for each engine. WAV workflows may require FM discriminator, sideband audio or real IF. Local TCP requires declared signed 16-bit little-endian PCM or little-endian Float32, interleaved channels and sample rate, without a WAV header.

Raw interleaved I/Q formats include `cf32` (32-bit float), `cs16` (signed 16-bit integer), `cs8` (signed 8-bit integer) and `cu8` (unsigned 8-bit integer), with two components per complex sample. Check engine restrictions: for example, rtl_433 cannot use `cs8` in this workflow, AIS needs at least 96 kS/s with a 162 MHz center, and ADS-B needs at least 2.4 MS/s. Each engine profile gives its rate and tuning requirements.

For SigMF, keep `file.sigmf-meta` and `file.sigmf-data` together. Direct conversion formats for file engines are `cf32_le`, `ci16_le`, `ci8` and `cu8`, with the channel count and metadata the tool supports. Review frequency, rate, format and capture date reported in the descriptor. LRPT requires a known capture time.

For offline terrain, use HGT tiles such as `S34W071.hgt`, named for their southwest corner. The grid has 1201 × 1201 or 3601 × 3601 big-endian Int16 values, in meters AMSL. The GeoTIFF importer uses the first band and requires `gdalwarp` and `gdal_translate`; confirm meters AMSL in the source vertical datum. The model adds antenna height in meters AGL to terrain elevation.

External events use RadioWorkbench Events v1 UTF-8 JSON (`schemaVersion: 1`, with limits of 10,000,000 bytes and 5,000 events). See the import article for fields and dates. Outputs can include UTF-8 text, JSON, PNG or voice WAV, depending on the pane. Guide CSV and event JSON have distinct schemas.

**See also**

- [Listen to audio and decode it again](#audio)
- [Process recordings with file engines](#files)
- [Import and export external events](#events)
- [Process LRPT with SatDump offline](#satdump)
- [Calculate terrain paths and VHF/UHF coverage](#terrain)
- [Local files, retention and backups](#data)
- [PCM and byte order](#term-pcm)
- [SigMF](#term-sigmf)

<a id="data-privacy"></a>
### Permissions, internet and provenance

Identify when access is requested, what works offline and what each source represents.

The app requests microphone permission when you click **Listen** with a macOS audio input. This may include USB devices or a virtual cable. You can review RAZIEL’s permission in macOS Privacy & Security. Samples and local files use a separate processing path.

RAZIEL’s TCP PCM audio and Rigctl are limited to loopback connections. Optional KiwiSDR or APRS-IS connections open when you request them. If macOS presents a local network permission for your SDR or receiver on the LAN, grant it only if you want to use that setup. Favorite-station notifications require enabling alerts and granting macOS notification permission.

Offline workflows include help, bundled samples, files with their engines already installed and local HGT terrain. Basemaps and online queries may be unavailable. If a cached provider copy is retained, review the date of the data, the fetch date and any error shown before interpreting it.

EiBi/HFCC schedules are published programming data. KiwiSDR listens from another antenna, and APRS-IS aggregates internet packets. A recording or imported event retains its source. Distinguish reception as reported by the source, observation time and local import time.

**Export local diagnostic…** generates the file only when requested. It includes version, language, mode, input type, engines and counters; it excludes audio, received text, callsigns, coordinates and personal paths. A library ZIP can contain your audio, positions, profiles and notes.

**See also**

- [Requirements, local help and experimental scope](#requirements)
- [Set language, appearance, data and backups](#settings)
- [Save audio, settings and listening notes](#library)
- [Import and export external events](#events)
- [Offline or missing a component](#offline)
- [Local files, retention and backups](#data)
- [Listen through KiwiSDR](#kiwi)
- [Look up bands, repeaters, licenses and APRS](#consultations)
