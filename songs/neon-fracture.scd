// Neon Fracture — original aggressive brostep / dubstep track
(
var clock;

s = Server.default;
s.options.memSize = 65536;

s.waitForBoot {
    SynthDef(\fractureBass, { |out=0, freq=55, amp=0.12, gate=1, rate=4, bite=0.5|
        var env = Env.adsr(0.006, 0.05, 0.82, 0.08).kr(gate: gate, doneAction: Done.freeSelf);
        var wobble = LFTri.kr(rate, Rand(0, 2)).exprange(90, 2300 + (bite * 2600));
        var osc = Saw.ar(freq * [0.993, 1.007]).sum * 0.36;
        var throat = Pulse.ar(freq * [0.5, 1.5], [0.36, 0.58]).sum * 0.24;
        var sub = SinOsc.ar(freq * 0.5, 0, 0.95) + (SinOsc.ar(freq, 0, 0.18));
        var growl = RLPF.ar(osc + throat, wobble, 0.13 + (bite * 0.14));
        growl = HPF.ar((growl * 3.8).tanh, 75);
        growl = (growl + (DelayC.ar(growl, 0.03, [0.009, 0.017]) * 0.32)).sum * 0.5;
        Out.ar(out, (((growl * 0.82) + sub) * 1.25).tanh * env * amp ! 2);
    }).add;

    SynthDef(\fractureKick, { |out=0, amp=0.2|
        var env = Env.perc(0.001, 0.32, curve: -8).kr(doneAction: Done.freeSelf);
        var pitch = Env([190, 72, 47], [0.018, 0.065], [-9, -6]).kr;
        var sub = SinOsc.ar(pitch, 0, 0.95);
        var body = SinOsc.ar(pitch * 1.7, 0, 0.24) * Env.perc(0.001, 0.11).kr;
        var click = BPF.ar(Hasher.ar(Sweep.ar), 4800, 0.5) * Env.perc(0.001, 0.022).kr;
        var sound = ((sub + body + (click * 0.16)) * 1.5).tanh;
        Out.ar(out, (sound * env * amp) ! 2);
    }).add;

    SynthDef(\fractureSnare, { |out=0, amp=0.13|
        var env = Env.perc(0.002, 0.3, curve: -5).kr(doneAction: Done.freeSelf);
        var snapEnv = Env.perc(0.001, 0.075, curve: -7).kr;
        var noise = BPF.ar(WhiteNoise.ar, 1850, 0.78) + (HPF.ar(WhiteNoise.ar, 5600) * snapEnv * 0.5);
        var body = SinOsc.ar([168, 216], 0, [0.34, 0.17]).sum;
        var sound = ((noise + body) * 1.65).tanh;
        Out.ar(out, (sound * env * amp) ! 2);
    }).add;

    SynthDef(\fractureHat, { |out=0, amp=0.025, pan=0|
        var env = Env.perc(0.001, 0.055, curve: -9).kr(doneAction: Done.freeSelf);
        Out.ar(out, Pan2.ar(HPF.ar(WhiteNoise.ar, 7800) * env * amp, pan));
    }).add;

    SynthDef(\voidPad, { |out=0, freq=220, amp=0.035, gate=1, pan=0|
        var env = Env.adsr(0.5, 0.8, 0.65, 2.4).kr(gate: gate, doneAction: Done.freeSelf);
        var drift = LFNoise2.kr(0.15).range(0.996, 1.004);
        var sound = Mix(VarSaw.ar(freq * drift * [0.5, 1, 1.005], 0, 0.4)) * 0.2;
        sound = LPF.ar(sound, 1500) * env * amp;
        sound = FreeVerb2.ar(sound, DelayC.ar(sound, 0.1, 0.041), 0.65, 0.94, 0.5);
        Out.ar(out, Balance2.ar(sound[0], sound[1], pan));
    }).add;

    SynthDef(\laserStab, { |out=0, freq=440, amp=0.04, pan=0|
        var env = Env.perc(0.008, 0.22, curve: -6).kr(doneAction: Done.freeSelf);
        var sweep = XLine.kr(freq * 2.2, freq, 0.07);
        var sound = (Saw.ar(sweep) * 0.45) + (SinOsc.ar(freq) * 0.5);
        sound = BPF.ar(sound, 2600, 0.45) * env * amp;
        Out.ar(out, Pan2.ar(sound, pan));
    }).add;

    SynthDef(\thickMaster, { |in=0, out=0|
        var signal = In.ar(in, 2);
        var low = LPF.ar(signal, 150);
        var upper = signal - low;
        low = Compander.ar(low, low, 0.18, 1, 0.42, 0.004, 0.09) * 1.18;
        upper = Compander.ar(upper, upper, 0.24, 1, 0.48, 0.003, 0.075) * 1.06;
        signal = ((low + upper) * 3.8).tanh;
        signal = LeakDC.ar(signal);
        ReplaceOut.ar(out, Limiter.ar(signal, 0.94, 0.012));
    }).add;

    s.sync;
    clock = TempoClock(150 / 60).permanent_(true);

    Synth.tail(s, \thickMaster);

    Pbind(
        \instrument, \voidPad,
        \midinote, Pseq([[52, 55, 59, 64], [48, 52, 55, 59], [55, 59, 62, 67], [50, 54, 57, 62]], inf),
        \dur, 8,
        \legato, 0.96,
        \amp, 0.027,
        \pan, Pwhite(-0.15, 0.15, inf)
    ).play(clock, quant: 4);

    Pbind(
        \instrument, \fractureBass,
        \midinote, Pseq([28, 28, 28, 31, 28, 40, 28, 26, 28, 28, 35, 28, 31, 28, 26, 23], inf),
        \dur, Pseq([0.5, 0.25, 0.25, 0.5, 0.5, 0.25, 0.25, 1], inf),
        \type, Pseq([\note, \note, \rest, \note, \note, \rest, \note, \note], inf),
        \legato, Pwhite(0.45, 0.92, inf),
        \rate, Pseq([2, 8, 4, 12, 3, 16, 6, 2], inf),
        \bite, Pwhite(0.3, 0.9, inf),
        \amp, Pwhite(0.095, 0.125, inf)
    ).play(clock, quant: 4);

    Pbind(
        \instrument, \fractureKick,
        \dur, 0.25,
        \type, Pseq([\note, \rest, \rest, \rest, \rest, \rest, \note, \rest, \rest, \note, \rest, \rest, \rest, \rest, \note, \rest], inf),
        \amp, 0.19
    ).play(clock, quant: 4);

    Pbind(
        \instrument, \fractureSnare,
        \dur, 0.25,
        \type, Pseq([\rest, \rest, \rest, \rest, \rest, \rest, \rest, \rest, \note, \rest, \rest, \rest, \rest, \rest, \rest, Pwrand([\rest, \note], [0.55, 0.45])], inf),
        \amp, Pwhite(0.105, 0.135, inf)
    ).play(clock, quant: 4);

    Pbind(
        \instrument, \fractureHat,
        \dur, 0.125,
        \type, Pwrand([\note, \rest], [0.68, 0.32], inf),
        \amp, Pwhite(0.009, 0.024, inf),
        \pan, Pwhite(-0.45, 0.45, inf)
    ).play(clock, quant: 4);

    Pbind(
        \instrument, \laserStab,
        \midinote, Pseq([76, 79, 83, Rest(1), 74, 76, 71, Rest(1)], inf),
        \dur, Pseq([0.25, 0.25, 0.5, 1, 0.25, 0.25, 0.5, 1], inf),
        \amp, Pwhite(0.022, 0.04, inf),
        \pan, Pwhite(-0.65, 0.65, inf)
    ).play(clock, quant: 4);

    "Neon Fracture is playing. Original 150 BPM aggressive dubstep.".postln;
};
)
