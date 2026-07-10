// Environment variables are supplied by render-mp3.
var songPath = "SC_SONG_PATH".getenv;
var wavPath = "SC_WAV_PATH".getenv;
var duration = "SC_DURATION".getenv.asFloat;

if(songPath.isNil or: { wavPath.isNil }) {
    "SC_SONG_PATH and SC_WAV_PATH are required.".error;
    1.exit;
};

thisProcess.interpreter.executeFile(songPath);

Server.default.waitForBoot {
    Server.default.record(path: wavPath, numChannels: 2);
    ("Recording " ++ duration ++ " seconds to " ++ wavPath).postln;

    SystemClock.sched(duration, {
        Server.default.stopRecording;
        nil;
    });

    SystemClock.sched(duration + 1.0, {
        Server.default.quit;
        nil;
    });

    SystemClock.sched(duration + 1.5, {
        0.exit;
        nil;
    });
};
