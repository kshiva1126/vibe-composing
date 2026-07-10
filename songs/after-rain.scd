// After Rain — nostalgic lo-fi hip hop
// Stop with Ctrl+C when running from the terminal.
(
var clock;
var chords;
var bassNotes;

s = Server.default;
s.options.memSize = 65536;

s.waitForBoot {
    SynthDef(\dustyKeys, { |out=0, freq=440, amp=0.1, gate=1, pan=0|
        var env = Env.adsr(0.04, 0.4, 0.65, 1.8, curve: -3).kr(gate: gate, doneAction: Done.freeSelf);
        var wobble = SinOsc.kr(0.23, Rand(0, 2pi), 0.004, 1);
        var sound = VarSaw.ar(freq * wobble * [1, 1.003], 0, 0.32);
        sound = sound + (SinOsc.ar(freq * 2, 0, 0.12));
        sound = LPF.ar(sound, 2200) * env * amp;
        sound = FreeVerb2.ar(sound[0], sound[1], 0.32, 0.72, 0.35);
        Out.ar(out, Balance2.ar(sound[0], sound[1], pan));
    }).add;

    SynthDef(\warmBass, { |out=0, freq=110, amp=0.12, gate=1|
        var env = Env.adsr(0.02, 0.2, 0.7, 0.35).kr(gate: gate, doneAction: Done.freeSelf);
        var sound = SinOsc.ar(freq) + (VarSaw.ar(freq * 0.5, 0, 0.4) * 0.22);
        sound = LPF.ar(sound, 420) * env * amp;
        Out.ar(out, sound ! 2);
    }).add;

    SynthDef(\softKick, { |out=0, amp=0.18|
        var env = Env.perc(0.001, 0.42, curve: -6).kr(doneAction: Done.freeSelf);
        var pitch = Env([90, 48], [0.055], -7).kr;
        var sound = SinOsc.ar(pitch) + (BPF.ar(Hasher.ar(Sweep.ar), 900, 0.25) * 0.06);
        Out.ar(out, (sound * env * amp) ! 2);
    }).add;

    SynthDef(\softSnare, { |out=0, amp=0.1, pan=0|
        var env = Env.perc(0.008, 0.24, curve: -5).kr(doneAction: Done.freeSelf);
        var noise = LPF.ar(HPF.ar(WhiteNoise.ar, 900), 6500);
        var body = SinOsc.ar(185, 0, 0.22);
        Out.ar(out, Pan2.ar((noise + body) * env * amp, pan));
    }).add;

    SynthDef(\softHat, { |out=0, amp=0.025, pan=0|
        var env = Env.perc(0.002, 0.075, curve: -7).kr(doneAction: Done.freeSelf);
        var sound = HPF.ar(WhiteNoise.ar, 6500) * env * amp;
        Out.ar(out, Pan2.ar(sound, pan));
    }).add;

    SynthDef(\memoryLead, { |out=0, freq=440, amp=0.045, gate=1, pan=0|
        var env = Env.adsr(0.08, 0.25, 0.55, 0.8).kr(gate: gate, doneAction: Done.freeSelf);
        var vibrato = SinOsc.kr(4.3, 0, 0.006, 1);
        var sound = SinOsc.ar(freq * vibrato) + (LFTri.ar(freq * 0.5) * 0.16);
        sound = LPF.ar(sound, 1800) * env * amp;
        sound = sound + (CombC.ar(sound, 0.5, 0.375, 2.4) * 0.18);
        Out.ar(out, Pan2.ar(sound, pan));
    }).add;

    SynthDef(\vinylRoom, { |out=0, amp=0.014|
        var hiss = HPF.ar(PinkNoise.ar(0.45), 1700);
        var crackle = Decay2.ar(Dust2.ar(7), 0.001, 0.025) * WhiteNoise.ar;
        var sway = SinOsc.kr(0.09, 0, 0.25, 0.75);
        Out.ar(out, ((hiss + (crackle * 2.5)) * sway * amp) ! 2);
    }).add;

    s.sync;

    clock = TempoClock(74 / 60).permanent_(true);
    chords = [
        [57, 60, 64, 67], // Am7
        [53, 57, 60, 64], // Fmaj7
        [48, 52, 55, 59], // Cmaj7
        [55, 59, 62, 65]  // G7
    ];
    bassNotes = [33, 29, 36, 31];

    Synth(\vinylRoom);

    Pbind(
        \instrument, \dustyKeys,
        \midinote, Pseq(chords, inf),
        \dur, 4,
        \legato, 0.9,
        \amp, Pseq([0.062, 0.057, 0.064, 0.055], inf),
        \pan, Pwhite(-0.12, 0.12, inf)
    ).play(clock, quant: 4);

    Pbind(
        \instrument, \warmBass,
        \midinote, Pseq(bassNotes, inf),
        \dur, 4,
        \legato, 0.72,
        \amp, 0.11
    ).play(clock, quant: 4);

    Pbind(
        \instrument, \softKick,
        \dur, 1,
        \type, Pseq([\note, \rest, \note, \rest, \note, \rest, \rest, \note], inf),
        \amp, Pseq([0.17, 0.14, 0.15, 0.16], inf)
    ).play(clock, quant: 4);

    Pbind(
        \instrument, \softSnare,
        \dur, 1,
        \type, Pseq([\rest, \note, \rest, \note], inf),
        \amp, Pwhite(0.065, 0.085, inf),
        \pan, Pwhite(-0.08, 0.08, inf)
    ).play(clock, quant: 4);

    Pbind(
        \instrument, \softHat,
        \dur, 0.5,
        \type, Pwrand([\note, \rest], [0.82, 0.18], inf),
        \amp, Pwhite(0.014, 0.025, inf),
        \pan, Pwhite(-0.3, 0.3, inf),
        \timingOffset, Pwhite(-0.018, 0.018, inf)
    ).play(clock, quant: 4);

    Pbind(
        \instrument, \memoryLead,
        \scale, Scale.minorPentatonic,
        \root, 9,
        \octave, 5,
        \degree, Pseq([
            Rest(1), 0, 2, 4, Rest(1), 2,
            Rest(2), 4, 3, 2, 0, Rest(1),
            Rest(2), 0, 2, 4, 5, 4,
            Rest(2), 2, 0, Rest(2)
        ], inf),
        \dur, Pseq([1, 0.5, 0.5, 1, 1, 1, 1, 0.5, 0.5, 1, 1, 1], inf),
        \legato, 0.55,
        \amp, Pwhite(0.025, 0.042, inf),
        \pan, Pwhite(-0.22, 0.22, inf)
    ).play(clock, quant: 4);

    "After Rain is playing. Press Ctrl+C to stop.".postln;
};
)
