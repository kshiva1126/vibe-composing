// CLI向けの自己完結型テスト。音を再生後、サーバーとsclangを終了します。
Server.default.waitForBoot {
    "Audio test: server booted successfully.".postln;

    {
        var envelope = Env.perc(0.01, 0.5).kr(doneAction: Done.freeSelf);
        SinOsc.ar([523.25, 659.25], 0, 0.06) * envelope;
    }.play;

    SystemClock.sched(1.5, {
        Server.default.quit;
        nil;
    });

    SystemClock.sched(2.0, {
        0.exit;
        nil;
    });
};
