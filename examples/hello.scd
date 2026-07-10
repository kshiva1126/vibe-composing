// ファイル全体を評価すると、短い音を再生します。
(
s = Server.default;

s.waitForBoot {
    "SuperCollider server is ready.".postln;

    SynthDef(\hello, {
        var envelope = Env.perc(0.01, 1.2).kr(doneAction: Done.freeSelf);
        var tone = SinOsc.ar([440, 442], 0, 0.08) * envelope;
        Out.ar(0, tone);
    }).play;
};

s.boot;
)
