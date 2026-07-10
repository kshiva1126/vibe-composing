// Midnight Candy Parade — original Halloween instrumental
// 48 bars at 96 BPM = exactly 120 seconds per arrangement cycle.
(
var clock;
var aChords, bChords, chorusChords, bridgeChords, finalChords;
var chords, roots, levels;

s = Server.default;
s.options.memSize = 65536;

s.waitForBoot {
    SynthDef(\hauntedOrgan, { |out=0, freq=440, amp=0.045, gate=1, pan=0|
        var env = Env.adsr(0.06, 0.3, 0.72, 0.8).kr(gate: gate, doneAction: Done.freeSelf);
        var tremolo = SinOsc.kr(5.2, Rand(0, 2pi), 0.12, 0.88);
        var sound = SinOsc.ar(freq, 0, 0.52) + SinOsc.ar(freq * 2, 0, 0.2) + SinOsc.ar(freq * 3, 0, 0.09);
        sound = LPF.ar(sound, 2600) * env * tremolo * amp;
        sound = FreeVerb2.ar(sound, DelayC.ar(sound, 0.07, 0.029), 0.42, 0.88, 0.5);
        Out.ar(out, Balance2.ar(sound[0], sound[1], pan));
    }).add;

    SynthDef(\candyBell, { |out=0, freq=880, amp=0.035, pan=0|
        var env = Env.perc(0.002, 1.45, curve: -6).kr(doneAction: Done.freeSelf);
        var sound = SinOsc.ar(freq * [1, 2.01, 3.97], 0, [0.72, 0.22, 0.08]).sum;
        sound = sound + (CombC.ar(sound, 0.5, 0.375, 2.2) * 0.14);
        Out.ar(out, Pan2.ar(sound * env * amp, pan));
    }).add;

    SynthDef(\pizzBass, { |out=0, freq=80, amp=0.09|
        var env = Env.perc(0.006, 0.42, curve: -6).kr(doneAction: Done.freeSelf);
        var exciter = PinkNoise.ar(0.16) + Impulse.ar(0, 0, 0.5);
        var string = Pluck.ar(exciter, 1, 1 / freq, 1 / freq, 1.25, 0.35);
        var body = SinOsc.ar(freq, 0, 0.38);
        Out.ar(out, LPF.ar((string + body) * env * amp, 850) ! 2);
    }).add;

    SynthDef(\ghostLead, { |out=0, freq=440, amp=0.035, gate=1, pan=0|
        var env = Env.adsr(0.12, 0.18, 0.6, 0.9).kr(gate: gate, doneAction: Done.freeSelf);
        var glide = XLine.kr(freq * Rand(0.97, 1.03), freq, 0.16);
        var vibrato = SinOsc.kr(5.7, 0, 0.018, 1);
        var sound = SinOsc.ar(glide * vibrato) + (LFTri.ar(glide * 0.5) * 0.18);
        sound = sound * env * amp;
        sound = FreeVerb.ar(sound, 0.55, 0.91, 0.45);
        Out.ar(out, Pan2.ar(sound, pan));
    }).add;

    SynthDef(\paradeKick, { |out=0, amp=0.13|
        var env = Env.perc(0.001, 0.28, curve: -7).kr(doneAction: Done.freeSelf);
        var pitch = Env([105, 46], [0.06], -7).kr;
        Out.ar(out, (SinOsc.ar(pitch) * env * amp) ! 2);
    }).add;

    SynthDef(\boneSnare, { |out=0, amp=0.07, pan=0|
        var env = Env.perc(0.004, 0.18, curve: -5).kr(doneAction: Done.freeSelf);
        var rattle = BPF.ar(WhiteNoise.ar, 2600, 0.65);
        var knock = SinOsc.ar(210, 0, 0.18);
        Out.ar(out, Pan2.ar((rattle + knock) * env * amp, pan));
    }).add;

    SynthDef(\clockHat, { |out=0, amp=0.014, pan=0|
        var env = Env.perc(0.001, 0.045, curve: -9).kr(doneAction: Done.freeSelf);
        Out.ar(out, Pan2.ar(HPF.ar(WhiteNoise.ar, 7600) * env * amp, pan));
    }).add;

    SynthDef(\distantWind, { |out=0, amp=0.008|
        var wind = BPF.ar(PinkNoise.ar, LFNoise2.kr(0.12).range(380, 1100), 0.35);
        wind = wind * LFNoise2.kr(0.2).range(0.25, 1) * amp;
        Out.ar(out, [DelayC.ar(wind, 0.2, 0.07), wind]);
    }).add;

    SynthDef(\halloweenGlue, { |in=0, out=0|
        var signal = In.ar(in, 2);
        signal = Compander.ar(signal, signal, 0.24, 1, 0.62, 0.008, 0.12);
        signal = ((LPF.ar(signal, 10500)) * 2.0).tanh;
        ReplaceOut.ar(out, Limiter.ar(signal, 0.9, 0.02));
    }).add;

    s.sync;
    clock = TempoClock(96 / 60).permanent_(true);

    aChords = [
        [57, 60, 64, 68], [55, 59, 62, 65], [53, 57, 60, 64], [52, 56, 59, 62],
        [57, 60, 64, 68], [53, 56, 60, 63], [50, 54, 57, 60], [52, 56, 59, 62]
    ];
    bChords = [
        [50, 53, 57, 60], [51, 54, 58, 61], [52, 56, 59, 62], [53, 57, 60, 63],
        [54, 57, 61, 64], [55, 59, 62, 65], [56, 59, 63, 66], [52, 56, 59, 62]
    ];
    chorusChords = [
        [57, 60, 64, 69], [53, 57, 60, 65], [55, 59, 62, 67], [52, 56, 59, 64],
        [57, 60, 64, 68], [60, 63, 67, 71], [53, 57, 60, 64], [52, 56, 59, 62],
        [57, 60, 64, 69], [56, 59, 63, 66], [55, 59, 62, 65], [54, 57, 61, 64],
        [53, 57, 60, 65], [50, 54, 57, 62], [52, 56, 59, 62], [52, 55, 58, 61]
    ];
    bridgeChords = [
        [45, 48, 52, 55], [46, 49, 53, 56], [47, 50, 54, 57], [48, 51, 55, 58],
        [49, 52, 56, 59], [50, 53, 57, 60], [51, 54, 58, 61], [52, 56, 59, 62]
    ];
    finalChords = [
        [57, 60, 64, 69], [53, 57, 60, 65], [55, 59, 62, 67], [52, 56, 59, 64],
        [57, 60, 64, 68], [53, 56, 60, 63], [52, 56, 59, 62], [57, 60, 64, 69]
    ];

    chords = aChords ++ bChords ++ chorusChords ++ bridgeChords ++ finalChords;
    roots = chords.collect({ |chord| chord[0] - 24 });
    levels = Array.fill(8, 0.7) ++ Array.fill(8, 0.86) ++ Array.fill(16, 1.08)
        ++ Array.fill(8, 0.62) ++ Array.fill(8, 1.14);

    Synth(\distantWind);
    Synth.tail(s, \halloweenGlue);

    Pbind(
        \instrument, \hauntedOrgan,
        \midinote, Pseq(chords, inf),
        \dur, 4,
        \legato, 0.9,
        \amp, Pseq(levels, inf) * 0.044,
        \pan, Pwhite(-0.12, 0.12, inf)
    ).play(clock, quant: 4);

    Pbind(
        \instrument, \pizzBass,
        \midinote, Pdup(4, Pseq(roots, inf)) + Pseq([0, 12, 7, 12], inf),
        \dur, 1,
        \amp, Pdup(4, Pseq(levels, inf)).collect({ |x| x * 0.073 })
    ).play(clock, quant: 4);

    Pbind(
        \instrument, \candyBell,
        \midinote, Pseq([81, 84, 80, 83, 79, 82, 78, 81, 76, 80, 75, 79], inf),
        \dur, Pseq([0.5, 0.5, 1, 1, 0.5, 0.5, 2], inf),
        \type, Pseq([\note, \rest, \note, \note, \rest, \note, \rest], inf),
        \amp, Pstep(Pseq([0.018, 0.026, 0.038, 0.015, 0.042], inf), Pseq([32, 32, 64, 32, 32], inf)),
        \pan, Pwhite(-0.55, 0.55, inf)
    ).play(clock, quant: 4);

    Pbind(
        \instrument, \ghostLead,
        \midinote, Pseq([69, 72, 71, 68, Rest(1), 67, 65, 64, 68, 71, 74, 72, Rest(1), 70, 68, 64], inf),
        \dur, Pseq([1, 0.5, 0.5, 1, 1, 0.5, 0.5, 3], inf),
        \legato, 0.78,
        \amp, Pstep(Pseq([0.014, 0.022, 0.034, 0.012, 0.038], inf), Pseq([32, 32, 64, 32, 32], inf)),
        \pan, Pwhite(-0.3, 0.3, inf)
    ).play(clock, quant: 4);

    Pbind(
        \instrument, \paradeKick,
        \dur, 0.5,
        \type, Pseq([\note, \rest, \rest, \rest, \note, \rest, \rest, Pwrand([\rest, \note], [0.65, 0.35])], inf),
        \amp, Pstep(Pseq([0.085, 0.105, 0.132, 0.068, 0.138], inf), Pseq([32, 32, 64, 32, 32], inf))
    ).play(clock, quant: 4);

    Pbind(
        \instrument, \boneSnare,
        \dur, 0.5,
        \type, Pseq([\rest, \rest, \note, \rest, \rest, \rest, \note, \rest], inf),
        \amp, Pstep(Pseq([0.043, 0.055, 0.072, 0.035, 0.076], inf), Pseq([32, 32, 64, 32, 32], inf)),
        \pan, Pwhite(-0.08, 0.08, inf)
    ).play(clock, quant: 4);

    Pbind(
        \instrument, \clockHat,
        \dur, 0.25,
        \type, Pwrand([\note, \rest], [0.74, 0.26], inf),
        \amp, Pstep(Pseq([0.007, 0.011, 0.015, 0.005, 0.017], inf), Pseq([32, 32, 64, 32, 32], inf)),
        \pan, Pwhite(-0.38, 0.38, inf),
        \timingOffset, Pwhite(-0.018, 0.018, inf)
    ).play(clock, quant: 4);

    "Midnight Candy Parade: A -> B -> chorus -> bridge -> final chorus, 120-second cycle.".postln;
};
)
