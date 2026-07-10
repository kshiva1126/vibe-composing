// Unstable Polaroid — Blackadder-heavy unstable lo-fi
// Blackadder formula: root, #4, b7, 9 (0, 6, 10, 14 semitones)
(
var clock;
var chords;
var roots;
var sectionLevels;

s = Server.default;
s.options.memSize = 65536;

s.waitForBoot {
    SynthDef(\warpedRhodes, { |out=0, freq=440, amp=0.055, gate=1, pan=0|
        var env = Env.adsr(0.035, 0.42, 0.58, 1.7).kr(gate: gate, doneAction: Done.freeSelf);
        var drift = LFNoise2.kr(0.19).range(0.994, 1.006);
        var tine = SinOsc.ar(freq * drift * [1, 1.002], 0, 0.72);
        var body = VarSaw.ar(freq * 0.5 * drift, 0, 0.38, 0.24);
        var sound = LPF.ar(tine + body, 2100) * env * amp;
        sound = FreeVerb2.ar(sound[0], DelayC.ar(sound[1], 0.08, 0.031), 0.38, 0.83, 0.48);
        Out.ar(out, Balance2.ar(sound[0], sound[1], pan));
    }).add;

    SynthDef(\blurBass, { |out=0, freq=80, amp=0.09, gate=1|
        var env = Env.adsr(0.025, 0.2, 0.62, 0.45).kr(gate: gate, doneAction: Done.freeSelf);
        var sound = SinOsc.ar(freq * [1, 1.003]).sum * 0.55;
        sound = sound + (LFTri.ar(freq * 0.5, 0, 0.18));
        Out.ar(out, LPF.ar(sound, 330) * env * amp ! 2);
    }).add;

    SynthDef(\paperKick, { |out=0, amp=0.13|
        var env = Env.perc(0.002, 0.38, curve: -7).kr(doneAction: Done.freeSelf);
        var pitch = Env([82, 43], [0.065], -6).kr;
        Out.ar(out, (SinOsc.ar(pitch) * env * amp) ! 2);
    }).add;

    SynthDef(\brushSnare, { |out=0, amp=0.065, pan=0|
        var env = Env.perc(0.008, 0.26, curve: -4).kr(doneAction: Done.freeSelf);
        var brush = BPF.ar(PinkNoise.ar, 1750, 0.9);
        var body = SinOsc.ar(164, 0, 0.13);
        Out.ar(out, Pan2.ar((brush + body) * env * amp, pan));
    }).add;

    SynthDef(\dustHat, { |out=0, amp=0.015, pan=0|
        var env = Env.perc(0.002, 0.065, curve: -7).kr(doneAction: Done.freeSelf);
        Out.ar(out, Pan2.ar(HPF.ar(PinkNoise.ar, 6100) * env * amp, pan));
    }).add;

    SynthDef(\lostMelody, { |out=0, freq=440, amp=0.032, gate=1, pan=0|
        var env = Env.adsr(0.09, 0.3, 0.5, 1.2).kr(gate: gate, doneAction: Done.freeSelf);
        var bend = LFNoise2.kr(0.35).range(0.992, 1.008);
        var sound = SinOsc.ar(freq * bend, 0, 0.65) + (LFTri.ar(freq * 0.5, 0, 0.16));
        sound = LPF.ar(sound, 1700) * env * amp;
        sound = sound + (CombC.ar(sound, 0.7, 0.441, 2.8) * 0.24);
        Out.ar(out, Pan2.ar(sound, pan));
    }).add;

    SynthDef(\tapeAir, { |out=0, amp=0.004|
        var air = HPF.ar(LPF.ar(PinkNoise.ar, 7200), 2600);
        var flutter = LFNoise2.kr(0.12).range(0.55, 1);
        Out.ar(out, (air * flutter * amp) ! 2);
    }).add;

    SynthDef(\lofiGlue, { |in=0, out=0|
        var signal = In.ar(in, 2);
        signal = LPF.ar(signal, 11200);
        signal = Compander.ar(signal, signal, 0.22, 1, 0.58, 0.01, 0.16);
        signal = (signal * 1.7).tanh;
        ReplaceOut.ar(out, Limiter.ar(signal, 0.88, 0.02));
    }).add;

    s.sync;
    clock = TempoClock(68 / 60).permanent_(true);

    // 32 bars: A melody (8) -> B melody (8) -> chorus (16).
    // At 68 BPM this loops every 112.9 seconds.
    chords = [
        // A melody: sparse, unresolved
        [50, 56, 60, 64], // D Blackadder: D G# C E
        [49, 53, 56, 60], // Dbmaj7
        [53, 59, 63, 67], // F Blackadder: F B Eb G
        [52, 55, 59, 62], // Em7
        [46, 52, 56, 60], // Bb Blackadder: Bb E Ab C
        [45, 48, 52, 55], // Am7
        [52, 58, 62, 66], // E Blackadder: E A# D F#
        [51, 55, 58, 62], // Ebmaj7

        // B melody: chromatic lift and growing tension
        [43, 46, 50, 53], // Gm7
        [45, 51, 55, 59], // A Blackadder
        [46, 50, 53, 57], // Bbmaj7
        [47, 53, 57, 61], // B Blackadder
        [48, 51, 55, 58], // Cm7
        [49, 55, 59, 63], // Db Blackadder
        [50, 56, 60, 64], // D Blackadder
        [45, 49, 55, 57], // A7

        // Chorus: wider motion, but Blackadder keeps destabilizing each answer
        [50, 53, 57, 64], // Dm(add9)
        [46, 52, 56, 60], // Bb Blackadder
        [53, 57, 60, 64], // Fmaj7
        [48, 54, 58, 62], // C Blackadder
        [50, 53, 57, 60], // Dm7
        [55, 61, 65, 69], // G Blackadder
        [53, 57, 60, 64], // Fmaj7
        [52, 58, 62, 66], // E Blackadder
        [50, 56, 60, 64], // D Blackadder
        [49, 53, 56, 60], // Dbmaj7
        [46, 52, 56, 60], // Bb Blackadder
        [45, 48, 52, 55], // Am7
        [43, 49, 53, 57], // G Blackadder
        [45, 51, 55, 59], // A Blackadder
        [50, 53, 57, 64], // Dm(add9), brief release
        [45, 49, 55, 57]  // A7, returns to D Blackadder
    ];
    roots = [
        38, 37, 41, 40, 34, 33, 40, 39,
        31, 33, 34, 35, 36, 37, 38, 33,
        38, 34, 41, 36, 38, 43, 41, 40,
        38, 37, 34, 33, 31, 33, 38, 33
    ];
    sectionLevels = [
        0.74, 0.7, 0.77, 0.72, 0.78, 0.73, 0.81, 0.76,
        0.82, 0.84, 0.86, 0.88, 0.9, 0.92, 0.96, 0.98,
        1.08, 1.02, 1.1, 1.04, 1.12, 1.06, 1.11, 1.05,
        1.14, 1.08, 1.13, 1.07, 1.15, 1.1, 1.16, 1.04
    ];

    Synth(\tapeAir);
    Synth.tail(s, \lofiGlue);

    Pbind(
        \instrument, \warpedRhodes,
        \midinote, Pseq(chords, inf),
        \dur, 4,
        \legato, 0.91,
        \amp, Pseq(sectionLevels, inf) * Pwhite(0.048, 0.054, inf),
        \pan, Pwhite(-0.14, 0.14, inf),
        \timingOffset, Pwhite(-0.025, 0.025, inf)
    ).play(clock, quant: 4);

    Pbind(
        \instrument, \blurBass,
        \midinote, Pseq(roots, inf),
        \dur, 4,
        \legato, 0.68,
        \amp, Pseq(sectionLevels, inf) * Pwhite(0.068, 0.078, inf)
    ).play(clock, quant: 4);

    Pbind(
        \instrument, \paperKick,
        \dur, 0.5,
        \type, Pseq([\note, \rest, \rest, \rest, \note, \rest, Pwrand([\rest, \note], [0.62, 0.38]), \rest], inf),
        \amp, Pstep(Pseq([0.085, 0.108, 0.132], inf), Pseq([32, 32, 64], inf)) * Pwhite(0.92, 1.08, inf),
        \timingOffset, Pwhite(-0.022, 0.022, inf)
    ).play(clock, quant: 4);

    Pbind(
        \instrument, \brushSnare,
        \dur, 0.5,
        \type, Pseq([\rest, \rest, \note, \rest, \rest, \rest, \note, Pwrand([\rest, \note], [0.8, 0.2])], inf),
        \amp, Pstep(Pseq([0.041, 0.054, 0.066], inf), Pseq([32, 32, 64], inf)) * Pwhite(0.9, 1.1, inf),
        \pan, Pwhite(-0.09, 0.09, inf),
        \timingOffset, Pwhite(-0.035, 0.035, inf)
    ).play(clock, quant: 4);

    Pbind(
        \instrument, \dustHat,
        \dur, 0.5,
        \type, Pwrand([\note, \rest], [0.72, 0.28], inf),
        \amp, Pstep(Pseq([0.007, 0.011, 0.015], inf), Pseq([32, 32, 64], inf)) * Pwhite(0.75, 1.15, inf),
        \pan, Pwhite(-0.4, 0.4, inf),
        \timingOffset, Pwhite(-0.04, 0.04, inf)
    ).play(clock, quant: 4);

    Pbind(
        \instrument, \lostMelody,
        \midinote, Pseq([
            64, 68, 70, Rest(1), 63, 67, 71, 69,
            Rest(1), 60, 64, 66, 65, Rest(1), 62, 68,
            67, 63, Rest(1), 61, 66, 64, 58, Rest(1)
        ], inf),
        \dur, Pseq([1, 0.5, 1.5, 1, 0.5, 0.5, 1, 2], inf),
        \legato, Pwhite(0.5, 0.92, inf),
        \amp, Pstep(Pseq([0.017, 0.025, 0.034], inf), Pseq([32, 32, 64], inf)) * Pwhite(0.85, 1.1, inf),
        \pan, Pwhite(-0.27, 0.27, inf)
    ).play(clock, quant: 4);

    "Unstable Polaroid: A (8 bars) -> B (8 bars) -> chorus (16 bars), 112.9-second loop.".postln;
};
)
