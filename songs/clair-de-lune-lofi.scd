// Clair de Lune — lo-fi / ambient interpretation
// Based on Claude Debussy's public-domain composition; this is a new arrangement.
(
var clock, chords, roots, levels;

s = Server.default;
s.options.memSize = 65536;

s.waitForBoot {
    SynthDef(\moonRhodes, { |out=0, freq=440, amp=0.045, gate=1, pan=0|
        var env = Env.adsr(0.05, 0.5, 0.58, 2.1).kr(gate: gate, doneAction: Done.freeSelf);
        var drift = LFNoise2.kr(0.16).range(0.995, 1.005);
        var sound = SinOsc.ar(freq * drift * [1, 1.002], 0, 0.68);
        sound = sound + (VarSaw.ar(freq * 0.5, 0, 0.4) * 0.2);
        sound = LPF.ar(sound, 1900) * env * amp;
        sound = FreeVerb2.ar(sound[0], DelayC.ar(sound[1], 0.1, 0.037), 0.5, 0.91, 0.48);
        Out.ar(out, Balance2.ar(sound[0], sound[1], pan));
    }).add;

    SynthDef(\moonPad, { |out=0, freq=220, amp=0.022, gate=1, pan=0|
        var env = Env.adsr(0.8, 1.2, 0.72, 3.5).kr(gate: gate, doneAction: Done.freeSelf);
        var sway = SinOsc.kr(0.08, Rand(0, 2pi), 0.004, 1);
        var sound = Mix(VarSaw.ar(freq * sway * [0.5, 1, 1.005], 0, 0.55)) * 0.17;
        sound = LPF.ar(sound, 1250) * env * amp;
        sound = FreeVerb2.ar(sound, DelayC.ar(sound, 0.2, 0.089), 0.72, 0.96, 0.52);
        Out.ar(out, Balance2.ar(sound[0], sound[1], pan));
    }).add;

    SynthDef(\silverTheme, { |out=0, freq=440, amp=0.032, gate=1, pan=0|
        var env = Env.adsr(0.12, 0.32, 0.52, 1.6).kr(gate: gate, doneAction: Done.freeSelf);
        var vibrato = SinOsc.kr(4.2, 0, 0.006, 1);
        var sound = SinOsc.ar(freq * vibrato, 0, 0.72) + (SinOsc.ar(freq * 2.01, 0, 0.12));
        sound = sound * env * amp;
        sound = sound + (CombC.ar(sound, 0.8, 0.545, 3.2) * 0.2);
        Out.ar(out, Pan2.ar(sound, pan));
    }).add;

    SynthDef(\moonBass, { |out=0, freq=70, amp=0.07, gate=1|
        var env = Env.adsr(0.04, 0.25, 0.55, 0.65).kr(gate: gate, doneAction: Done.freeSelf);
        var sound = SinOsc.ar(freq, 0, 0.78) + (LFTri.ar(freq * 0.5) * 0.16);
        Out.ar(out, LPF.ar(sound, 280) * env * amp ! 2);
    }).add;

    SynthDef(\rainKick, { |out=0, amp=0.1|
        var env = Env.perc(0.002, 0.42, curve: -7).kr(doneAction: Done.freeSelf);
        var pitch = Env([76, 40], [0.075], -6).kr;
        Out.ar(out, SinOsc.ar(pitch, 0, env * amp) ! 2);
    }).add;

    SynthDef(\rainSnare, { |out=0, amp=0.045, pan=0|
        var env = Env.perc(0.01, 0.3, curve: -4).kr(doneAction: Done.freeSelf);
        var sound = BPF.ar(PinkNoise.ar, 1500, 0.85) + (SinOsc.ar(155) * 0.1);
        Out.ar(out, Pan2.ar(sound * env * amp, pan));
    }).add;

    SynthDef(\rainHat, { |out=0, amp=0.009, pan=0|
        var env = Env.perc(0.003, 0.07, curve: -6).kr(doneAction: Done.freeSelf);
        Out.ar(out, Pan2.ar(HPF.ar(PinkNoise.ar, 5800) * env * amp, pan));
    }).add;

    SynthDef(\nightAir, { |out=0, amp=0.0035|
        var air = BPF.ar(PinkNoise.ar, LFNoise2.kr(0.1).range(1800, 4200), 0.55);
        Out.ar(out, (air * LFNoise2.kr(0.14).range(0.3, 1) * amp) ! 2);
    }).add;

    SynthDef(\moonGlue, { |in=0, out=0|
        var signal = In.ar(in, 2);
        signal = Compander.ar(signal, signal, 0.2, 1, 0.65, 0.012, 0.18);
        signal = (LPF.ar(signal, 9800) * 1.9).tanh;
        ReplaceOut.ar(out, Limiter.ar(signal, 0.88, 0.02));
    }).add;

    s.sync;
    clock = TempoClock(66 / 60).permanent_(true);

    // 32 bars: quiet statement (8), development (8), luminous refrain (16).
    chords = [
        [49, 53, 56, 60, 63], [48, 53, 56, 60], [46, 49, 53, 56], [41, 44, 48, 53],
        [42, 46, 49, 53, 56], [41, 49, 53, 56], [39, 42, 46, 49], [44, 49, 51, 56],
        [46, 49, 53, 58], [45, 49, 52, 56], [42, 46, 49, 53], [44, 48, 51, 56],
        [49, 53, 56, 60], [46, 51, 53, 58], [42, 46, 49, 56], [44, 48, 51, 55],
        [49, 53, 56, 60, 63], [48, 53, 56, 60], [46, 49, 53, 58], [41, 44, 48, 53],
        [42, 46, 49, 53, 56], [46, 49, 53, 58], [44, 49, 51, 56], [49, 53, 56, 60],
        [53, 56, 60, 65], [51, 55, 58, 63], [49, 53, 56, 61], [46, 49, 53, 58],
        [42, 46, 49, 56], [44, 48, 51, 56], [49, 53, 56, 60, 63], [49, 56, 60, 63]
    ];
    roots = chords.collect({ |chord| chord[0] - 24 });
    levels = Array.fill(8, 0.68) ++ Array.fill(8, 0.84) ++ Array.fill(16, 1.0);

    Synth(\nightAir);
    Synth.tail(s, \moonGlue);

    Pbind(
        \instrument, \moonRhodes,
        \midinote, Pseq(chords, inf),
        \dur, 4,
        \legato, 0.94,
        \amp, Pseq(levels, inf) * 0.044,
        \pan, Pwhite(-0.12, 0.12, inf),
        \timingOffset, Pwhite(-0.03, 0.03, inf)
    ).play(clock, quant: 4);

    Pbind(
        \instrument, \moonPad,
        \midinote, Pseq(chords.collect({ |chord| chord + 12 }), inf),
        \dur, 8,
        \legato, 0.98,
        \amp, Pseq(levels.clump(2).collect({ |pair| pair.mean }), inf) * 0.017,
        \pan, Pwhite(-0.22, 0.22, inf)
    ).play(clock, quant: 4);

    Pbind(
        \instrument, \moonBass,
        \midinote, Pseq(roots, inf),
        \dur, 4,
        \legato, 0.7,
        \amp, Pseq(levels, inf) * 0.062
    ).play(clock, quant: 4);

    // A simplified statement of the recognizable contour, reharmonized and rhythmically loosened.
    Pbind(
        \instrument, \silverTheme,
        \midinote, Pseq([
            65, 68, 65, 63, 65, 63, 61, Rest(1),
            63, 61, 60, 61, 63, 65, 68, Rest(1),
            70, 68, 65, 63, 61, 65, 68, 73,
            72, 68, 65, 63, 61, Rest(1), 60, 61
        ], inf),
        \dur, Pseq([1.5, 0.5, 1, 1, 0.5, 0.5, 2, 1], inf),
        \legato, Pwhite(0.68, 0.96, inf),
        \amp, Pstep(Pseq([0.018, 0.026, 0.035], inf), Pseq([32, 32, 64], inf)),
        \pan, Pwhite(-0.2, 0.2, inf)
    ).play(clock, quant: 4);

    Pbind(
        \instrument, \rainKick,
        \dur, 0.5,
        \type, Pseq([\note, \rest, \rest, \rest, \note, \rest, \rest, \rest], inf),
        \amp, Pstep(Pseq([0.055, 0.075, 0.095], inf), Pseq([32, 32, 64], inf))
    ).play(clock, quant: 4);

    Pbind(
        \instrument, \rainSnare,
        \dur, 0.5,
        \type, Pseq([\rest, \rest, \note, \rest, \rest, \rest, \note, \rest], inf),
        \amp, Pstep(Pseq([0.028, 0.038, 0.05], inf), Pseq([32, 32, 64], inf)),
        \pan, Pwhite(-0.08, 0.08, inf),
        \timingOffset, Pwhite(-0.035, 0.035, inf)
    ).play(clock, quant: 4);

    Pbind(
        \instrument, \rainHat,
        \dur, 0.5,
        \type, Pwrand([\note, \rest], [0.68, 0.32], inf),
        \amp, Pstep(Pseq([0.004, 0.007, 0.01], inf), Pseq([32, 32, 64], inf)),
        \pan, Pwhite(-0.4, 0.4, inf),
        \timingOffset, Pwhite(-0.045, 0.045, inf)
    ).play(clock, quant: 4);

    "Clair de Lune lo-fi ambient arrangement: 32 bars, 116.4-second cycle.".postln;
};
)
