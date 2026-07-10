// Starlight Rewrite — energetic anime-song inspired instrumental
// The D Blackadder chord is [D, G#, C, E]: root, #4, b7, 9.
(
var clock;
var progression;
var bassLine;

s = Server.default;
s.options.memSize = 65536;

s.waitForBoot {
    SynthDef(\animeSaw, { |out=0, freq=440, amp=0.055, gate=1, pan=0|
        var env = Env.adsr(0.11, 0.35, 0.68, 1.15).kr(gate: gate, doneAction: Done.freeSelf);
        var detune = [-0.012, -0.004, 0.004, 0.011].midiratio;
        var sound = Mix(Saw.ar(freq * detune)) * 0.22;
        sound = RLPF.ar(sound, 1500 + (env * 1800), 0.42) * env * amp;
        sound = FreeVerb2.ar(sound, DelayC.ar(sound, 0.08, 0.027), 0.42, 0.86, 0.38);
        Out.ar(out, Balance2.ar(sound[0], sound[1], pan));
    }).add;

    SynthDef(\brightPluck, { |out=0, freq=440, amp=0.045, pan=0|
        var env = Env.perc(0.004, 0.28, curve: -5).kr(doneAction: Done.freeSelf);
        var sound = Pulse.ar(freq * [1, 1.003], 0.42).sum * 0.25;
        sound = LPF.ar(sound, 4200) * env;
        sound = sound + (CombC.ar(sound, 0.3, 0.1875, 1.1) * 0.16);
        Out.ar(out, Pan2.ar(sound * amp, pan));
    }).add;

    SynthDef(\drivingBass, { |out=0, freq=110, amp=0.11, gate=1|
        var env = Env.adsr(0.008, 0.09, 0.78, 0.14).kr(gate: gate, doneAction: Done.freeSelf);
        var sub = SinOsc.ar(freq * 0.5, 0, 0.72);
        var edge = Pulse.ar(freq * [0.998, 1.002], 0.46).sum * 0.2;
        var sound = LPF.ar(edge, 820) + sub;
        sound = (sound * 1.35).tanh * env * amp;
        Out.ar(out, (sound * 0.66) ! 2);
    }).add;

    SynthDef(\animeKick, { |out=0, amp=0.17|
        var env = Env.perc(0.001, 0.22, curve: -7).kr(doneAction: Done.freeSelf);
        var pitch = Env([125, 52], [0.045], -8).kr;
        Out.ar(out, (SinOsc.ar(pitch) * env * amp) ! 2);
    }).add;

    SynthDef(\animeSnare, { |out=0, amp=0.09|
        var env = Env.perc(0.003, 0.18, curve: -5).kr(doneAction: Done.freeSelf);
        var noise = BPF.ar(WhiteNoise.ar, 2400, 0.75);
        var body = SinOsc.ar(190, 0, 0.22);
        Out.ar(out, ((noise + body) * env * amp) ! 2);
    }).add;

    SynthDef(\animeHat, { |out=0, amp=0.022, pan=0|
        var env = Env.perc(0.001, 0.052, curve: -8).kr(doneAction: Done.freeSelf);
        Out.ar(out, Pan2.ar(HPF.ar(WhiteNoise.ar, 7200) * env * amp, pan));
    }).add;

    SynthDef(\heroLead, { |out=0, freq=440, amp=0.052, gate=1, pan=0|
        var env = Env.adsr(0.16, 0.34, 0.66, 1.3).kr(gate: gate, doneAction: Done.freeSelf);
        var drift = SinOsc.kr(0.17, Rand(0, 2pi), 0.006, 1);
        var vibrato = SinOsc.kr(4.8, 0, 0.005, 1);
        var core = SinOsc.ar(freq * drift * vibrato, 0, 0.62);
        var air = VarSaw.ar(freq * [0.5, 1.003], 0, SinOsc.kr(0.11).range(0.3, 0.7)).sum * 0.13;
        var sound = LPF.ar(core + air, 2800) * env * amp;
        var echo = DelayC.ar(sound, 0.7, [0.31, 0.43]) * 0.32;
        sound = FreeVerb2.ar(sound + echo[0], sound + echo[1], 0.58, 0.92, 0.46);
        Out.ar(out, Balance2.ar(sound[0], sound[1], pan));
    }).add;

    s.sync;
    clock = TempoClock(168 / 60).permanent_(true);

    progression = [
        [62, 66, 69, 73], // Dmaj9
        [61, 64, 69, 73], // A/C#
        [59, 62, 66, 69], // Bm7
        [54, 57, 61, 64], // F#m7
        [55, 59, 62, 66], // Gmaj7
        [54, 57, 62, 66], // D/F#
        [50, 56, 60, 64], // D Blackadder: D G# C E
        [49, 57, 61, 64], // A/C#, resolves the tension
        [62, 66, 69, 73], // Dmaj9
        [61, 64, 69, 73], // A/C#
        [59, 62, 66, 69], // Bm7
        [55, 59, 62, 66], // Gmaj7
        [52, 55, 59, 62], // Em7
        [50, 56, 60, 64], // D Blackadder
        [57, 61, 64, 71], // A(add9)
        [57, 61, 64, 69]  // A
    ];
    bassLine = [38, 37, 35, 30, 31, 30, 38, 37, 38, 37, 35, 31, 28, 38, 33, 33];

    Pbind(
        \instrument, \animeSaw,
        \midinote, Pseq(progression, inf),
        \dur, 4,
        \legato, 0.92,
        \amp, Pseq([0.047, 0.044, 0.05, 0.044, 0.052, 0.046, 0.057, 0.05], inf),
        \pan, Pwhite(-0.08, 0.08, inf)
    ).play(clock, quant: 4);

    Pbind(
        \instrument, \drivingBass,
        \midinote, Pdup(8, Pseq(bassLine, inf)) + Pseq([0, 0, 12, 0, 0, 7, 12, 7], inf),
        \dur, 0.5,
        \legato, 0.72,
        \amp, 0.092
    ).play(clock, quant: 4);

    Pbind(
        \instrument, \brightPluck,
        \midinote, Pseq(progression.collect({ |chord| chord.wrapExtend(8) }).flat, inf),
        \dur, 0.5,
        \amp, Pseq([0.025, 0.032, 0.027, 0.036], inf),
        \pan, Pseq([-0.32, 0.32], inf)
    ).play(clock, quant: 4);

    Pbind(
        \instrument, \animeKick,
        \dur, 0.25,
        \type, Pseq([
            \note, Pwrand([\rest, \note], [0.86, 0.14]), \rest, Pwrand([\rest, \note], [0.72, 0.28]),
            \rest, \rest, Pwrand([\rest, \note], [0.38, 0.62]), \rest,
            Pwrand([\rest, \note], [0.7, 0.3]), \rest, Pwrand([\rest, \note], [0.32, 0.68]), \rest,
            \rest, Pwrand([\rest, \note], [0.48, 0.52]), \rest, Pwrand([\rest, \note], [0.78, 0.22])
        ], inf),
        \amp, Pwhite(0.13, 0.175, inf),
        \timingOffset, Pwhite(-0.009, 0.009, inf)
    ).play(clock, quant: 4);

    Pbind(
        \instrument, \animeSnare,
        \dur, 0.25,
        \type, Pseq([
            \rest, \rest, Pwrand([\rest, \note], [0.9, 0.1]), \rest,
            \note, \rest, \rest, Pwrand([\rest, \note], [0.82, 0.18]),
            \rest, \rest, Pwrand([\rest, \note], [0.64, 0.36]), \rest,
            \note, \rest, \rest, Pwrand([\rest, \note], [0.58, 0.42])
        ], inf),
        \amp, Pwhite(0.035, 0.086, inf),
        \timingOffset, Pwhite(-0.012, 0.012, inf)
    ).play(clock, quant: 4);

    Pbind(
        \instrument, \animeHat,
        \dur, 0.25,
        \type, Pwrand([\note, \rest], [0.78, 0.22], inf),
        \amp, Pwhite(0.01, 0.024, inf),
        \pan, Pwhite(-0.25, 0.25, inf),
        \timingOffset, Pwhite(-0.014, 0.014, inf)
    ).play(clock, quant: 4);

    Pbind(
        \instrument, \heroLead,
        \midinote, Pseq([
            74, 76, 78, 81, 78, 76, 74, 73,
            71, 73, 74, 78, 76, 74, 73, 69,
            71, 74, 78, 81, 83, 81, 78, 76,
            74, 73, 71, 69, 71, 73, 74, Rest(1)
        ], inf),
        \dur, Pseq([0.5, 0.5, 1, 1, 0.5, 0.5, 1, 1], inf),
        \legato, 0.94,
        \amp, Pseq([0.038, 0.042, 0.046, 0.05], inf),
        \pan, Pwhite(-0.1, 0.1, inf)
    ).play(clock, quant: 4);

    "Starlight Rewrite is playing. D Blackadder appears before each resolution.".postln;
};
)
