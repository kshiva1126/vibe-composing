// Velvet Postcard — original 1960s orchestral jazz / lounge piece
(
var clock, aChords, bChords, chorusChords, bridgeChords, finalChords;
var chords, roots, levels;

s = Server.default;
s.options.memSize = 65536;

s.waitForBoot {
    SynthDef(\loungePiano, { |out=0, freq=440, amp=0.045, gate=1, pan=0|
        var env = Env.adsr(0.008, 0.45, 0.42, 0.7).kr(gate: gate, doneAction: Done.freeSelf);
        var hammer = BPF.ar(WhiteNoise.ar, freq * 3, 0.22) * Env.perc(0.001, 0.025).kr;
        var tone = SinOsc.ar(freq * [1, 1.002], 0, 0.66) + (SinOsc.ar(freq * 2.01, 0, 0.14));
        var sound = LPF.ar(tone + hammer, 3600) * env * amp;
        Out.ar(out, Balance2.ar(sound[0], sound[1], pan));
    }).add;

    SynthDef(\silkStrings, { |out=0, freq=440, amp=0.026, gate=1, pan=0|
        var env = Env.adsr(0.55, 0.8, 0.75, 2.4).kr(gate: gate, doneAction: Done.freeSelf);
        var drift = LFNoise2.kr(0.14).range(0.996, 1.004);
        var sound = Mix(VarSaw.ar(freq * drift * [0.5, 1, 1.004], 0, 0.58)) * 0.16;
        sound = LPF.ar(sound, 1750) * env * amp;
        sound = FreeVerb2.ar(sound, DelayC.ar(sound, 0.08, 0.032), 0.36, 0.82, 0.48);
        Out.ar(out, Balance2.ar(sound[0], sound[1], pan));
    }).add;

    SynthDef(\uprightBass, { |out=0, freq=80, amp=0.085|
        var env = Env.perc(0.005, 0.72, curve: -5).kr(doneAction: Done.freeSelf);
        var pluck = Pluck.ar(PinkNoise.ar(0.12), 1, 1 / freq, 1 / freq, 1.5, 0.28);
        var body = SinOsc.ar(freq, 0, 0.48);
        Out.ar(out, LPF.ar((pluck + body) * env * amp, 720) ! 2);
    }).add;

    SynthDef(\velvetFlute, { |out=0, freq=440, amp=0.032, gate=1, pan=0|
        var env = Env.adsr(0.08, 0.2, 0.64, 0.55).kr(gate: gate, doneAction: Done.freeSelf);
        var breath = BPF.ar(PinkNoise.ar, freq * 1.8, 0.32) * 0.08;
        var vibrato = SinOsc.kr(5, 0, 0.008, 1);
        var sound = SinOsc.ar(freq * vibrato, 0, 0.72) + breath;
        Out.ar(out, Pan2.ar(sound * env * amp, pan));
    }).add;

    SynthDef(\softKick, { |out=0, amp=0.09|
        var env = Env.perc(0.002, 0.3, curve: -6).kr(doneAction: Done.freeSelf);
        Out.ar(out, SinOsc.ar(Env([72, 43], [0.06], -6).kr, 0, env * amp) ! 2);
    }).add;

    SynthDef(\brushSweep, { |out=0, amp=0.045, pan=0|
        var env = Env.perc(0.012, 0.24, curve: -3).kr(doneAction: Done.freeSelf);
        var sound = BPF.ar(PinkNoise.ar, 2200, 0.9) + (SinOsc.ar(170) * 0.08);
        Out.ar(out, Pan2.ar(sound * env * amp, pan));
    }).add;

    SynthDef(\jazzRide, { |out=0, amp=0.012, pan=0|
        var env = Env.perc(0.002, 0.22, curve: -5).kr(doneAction: Done.freeSelf);
        var metal = Mix(SinOsc.ar([4800, 6150, 7300], 0, [0.5, 0.3, 0.2]));
        Out.ar(out, Pan2.ar(HPF.ar(metal, 3600) * env * amp, pan));
    }).add;

    SynthDef(\vintageGlue, { |in=0, out=0|
        var signal = In.ar(in, 2);
        signal = Compander.ar(signal, signal, 0.2, 1, 0.68, 0.008, 0.14);
        signal = (LPF.ar(HPF.ar(signal, 32), 9200) * 2.2).tanh;
        ReplaceOut.ar(out, Limiter.ar(signal, 0.9, 0.02));
    }).add;

    s.sync;
    clock = TempoClock(109 / 60).permanent_(true);

    aChords = [
        [60, 64, 67, 71, 74], [57, 60, 64, 67], [62, 65, 69, 72], [55, 59, 62, 65],
        [60, 64, 67, 69], [56, 60, 63, 67], [57, 61, 64, 67], [55, 59, 62, 65]
    ];
    bChords = [
        [53, 57, 60, 64], [58, 62, 65, 69], [55, 59, 62, 67], [60, 64, 67, 71],
        [57, 60, 64, 67], [62, 66, 69, 72], [59, 62, 65, 69], [55, 59, 62, 65]
    ];
    chorusChords = [
        [60, 64, 67, 71, 74], [64, 67, 71, 74], [57, 60, 64, 69], [62, 65, 69, 72],
        [53, 57, 60, 64], [58, 62, 65, 69], [55, 59, 62, 67], [60, 64, 67, 71],
        [60, 64, 67, 69], [56, 60, 63, 67], [57, 61, 64, 67], [62, 65, 69, 72],
        [53, 57, 60, 64], [55, 59, 62, 65], [60, 64, 67, 71], [55, 59, 62, 65]
    ];
    bridgeChords = [
        [57, 60, 64, 67], [58, 62, 65, 69], [59, 62, 66, 69], [60, 64, 67, 71],
        [61, 65, 68, 72], [62, 65, 69, 72], [55, 59, 62, 67], [55, 59, 62, 65]
    ];
    finalChords = [
        [60, 64, 67, 71, 74], [57, 60, 64, 69], [53, 57, 60, 64], [55, 59, 62, 67],
        [60, 64, 67, 69], [56, 60, 63, 67], [55, 59, 62, 65], [60, 64, 67, 71, 74]
    ];

    chords = aChords ++ bChords ++ chorusChords ++ bridgeChords ++ finalChords;
    roots = chords.collect({ |chord| chord[0] - 24 });
    levels = Array.fill(8, 0.72) ++ Array.fill(8, 0.86) ++ Array.fill(16, 1.04)
        ++ Array.fill(8, 0.68) ++ Array.fill(8, 1.1);

    Synth.tail(s, \vintageGlue);

    Pbind(
        \instrument, \loungePiano,
        \midinote, Pseq(chords, inf),
        \dur, 4,
        \legato, 0.72,
        \amp, Pseq(levels, inf) * 0.04,
        \pan, Pwhite(-0.1, 0.1, inf)
    ).play(clock, quant: 4);

    Pbind(
        \instrument, \silkStrings,
        \midinote, Pseq(chords.collect({ |chord| chord + 12 }), inf),
        \dur, 8,
        \legato, 0.96,
        \amp, Pseq(levels.clump(2).collect({ |pair| pair.mean }), inf) * 0.017,
        \pan, Pwhite(-0.2, 0.2, inf)
    ).play(clock, quant: 4);

    Pbind(
        \instrument, \uprightBass,
        \midinote, Pdup(4, Pseq(roots, inf)) + Pseq([0, 7, 12, 9], inf),
        \dur, 1,
        \amp, Pdup(4, Pseq(levels, inf)) * 0.068
    ).play(clock, quant: 4);

    Pbind(
        \instrument, \velvetFlute,
        \midinote, Pseq([72, 76, 74, 71, 69, 67, Rest(1), 69, 72, 74, 77, 76, 74, 71, 69, Rest(1)], inf),
        \dur, Pseq([1, 0.5, 0.5, 1, 1, 0.5, 0.5, 3], inf),
        \legato, 0.74,
        \amp, Pstep(Pseq([0.017, 0.024, 0.033, 0.014, 0.036], inf), Pseq([32, 32, 64, 32, 32], inf)),
        \pan, Pwhite(-0.24, 0.24, inf)
    ).play(clock, quant: 4);

    Pbind(
        \instrument, \softKick,
        \dur, 1,
        \type, Pseq([\note, \rest, \note, \rest], inf),
        \amp, Pstep(Pseq([0.05, 0.065, 0.078, 0.045, 0.082], inf), Pseq([32, 32, 64, 32, 32], inf))
    ).play(clock, quant: 4);

    Pbind(
        \instrument, \brushSweep,
        \dur, 1,
        \type, Pseq([\rest, \note, \rest, \note], inf),
        \amp, Pstep(Pseq([0.03, 0.039, 0.049, 0.026, 0.052], inf), Pseq([32, 32, 64, 32, 32], inf)),
        \pan, Pwhite(-0.07, 0.07, inf),
        \timingOffset, Pwhite(-0.018, 0.018, inf)
    ).play(clock, quant: 4);

    Pbind(
        \instrument, \jazzRide,
        \dur, Pseq([2/3, 1/3], inf),
        \amp, Pstep(Pseq([0.006, 0.009, 0.012, 0.005, 0.013], inf), Pseq([32, 32, 64, 32, 32], inf)),
        \pan, Pwhite(0.12, 0.38, inf)
    ).play(clock, quant: 4);

    "Velvet Postcard: original orchestral jazz lounge, 48 bars at 109 BPM.".postln;
};
)
