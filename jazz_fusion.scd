// Jazz Fusion Backing Track - Ethereal & Chill (Extended + Prog Metal Drums)
// Key: D minor (works for D Dorian and D Aeolian)
// Tempo: 85 BPM

(
s.waitForBoot({

    // SynthDefs - Improved timbres
    SynthDef(\epiano, {
        arg freq=440, amp=0.3, gate=1, pan=0, release=2;
        var sig, env, tone, harmonics, click;
        env = EnvGen.kr(Env.adsr(0.001, 0.5, 0.6, release), gate, doneAction:2);

        // Rhodes-style FM tines
        tone = SinOsc.ar(freq) * 0.4;
        harmonics = Mix.ar([
            SinOsc.ar(freq * SinOsc.ar(freq * 14).range(1, 1.02)) * 0.2,
            SinOsc.ar(freq * 2.003) * 0.15,
            SinOsc.ar(freq * 3.997) * 0.08,
            SinOsc.ar(freq * 5.01) * 0.04
        ]);

        // Key click/attack
        click = HPF.ar(WhiteNoise.ar(0.3), 3000) * EnvGen.kr(Env.perc(0.001, 0.01));

        sig = (tone + harmonics + click);
        sig = MoogFF.ar(sig, freq * 5, 2.5);
        sig = sig * env * amp;
        sig = sig + DelayC.ar(sig, 0.02, LFNoise1.kr(0.3).range(0.01, 0.015)) * 0.2;  // Chorus
        sig = Pan2.ar(sig, pan);
        sig = FreeVerb.ar(sig, 0.4, 0.85, 0.5);
        Out.ar(0, sig);
    }).add;

    SynthDef(\bass, {
        arg freq=110, amp=0.4, gate=1, release=0.8;
        var sig, env, filter, sub, harmonics, attack;
        env = EnvGen.kr(Env.adsr(0.005, 0.15, 0.85, release), gate, doneAction:2);
        attack = EnvGen.kr(Env.perc(0.001, 0.05));

        // Multi-layer bass
        sub = SinOsc.ar(freq) * 0.5;
        harmonics = Mix.ar([
            Pulse.ar(freq, LFNoise1.kr(1).range(0.3, 0.7)) * 0.4,
            Saw.ar(freq * 1.001) * 0.3,
            Saw.ar(freq * 0.999) * 0.3
        ]);

        sig = (sub * 0.6) + (harmonics * 0.4);
        filter = MoogFF.ar(sig, (freq * 8) + (attack * freq * 3), 2);
        sig = (filter * 0.8) + (sig * 0.2);

        // Subtle saturation
        sig = (sig * 1.2).tanh;
        sig = sig * env * amp;
        Out.ar(0, sig ! 2);
    }).add;

    SynthDef(\pad, {
        arg freq=220, amp=0.15, gate=1, pan=0;
        var sig, env, layers;
        env = EnvGen.kr(Env.asr(3, 1, 4), gate, doneAction:2);

        // Detuned layers with movement
        layers = Mix.ar([
            Saw.ar(freq + LFNoise1.kr(0.4).range(-0.8, 0.8)) * 0.2,
            Saw.ar(freq * 1.005 + LFNoise1.kr(0.3).range(-0.6, 0.6)) * 0.2,
            Saw.ar(freq * 0.995 + LFNoise1.kr(0.5).range(-0.7, 0.7)) * 0.2,
            Pulse.ar(freq * 0.5, LFNoise1.kr(0.2).range(0.3, 0.7)) * 0.25,
            SinOsc.ar(freq * 0.5) * 0.15
        ]);

        sig = LPF.ar(layers, 2200);
        sig = sig + BPF.ar(sig, freq * 2, 0.5) * 0.3;  // Add some mid presence
        sig = sig * env * amp;
        sig = Pan2.ar(sig, pan);
        sig = FreeVerb.ar(sig, 0.75, 0.9, 0.5);
        Out.ar(0, sig);
    }).add;

    // Drum SynthDefs - More realistic
    SynthDef(\kick, {
        arg amp=0.8, pan=0;
        var sig, env, pitchenv, body, click, sub;
        env = EnvGen.kr(Env.perc(0.001, 0.35, curve: -6), doneAction:2);
        pitchenv = EnvGen.kr(Env.perc(0.001, 0.08)) * 70;

        // Layered kick: sub, body, click
        sub = SinOsc.ar(45 + pitchenv) * 0.5;
        body = SinOsc.ar(60 + pitchenv) * 0.3;
        click = HPF.ar(LPF.ar(WhiteNoise.ar(1), 8000), 2000) * EnvGen.kr(Env.perc(0.001, 0.01)) * 0.4;

        sig = (sub + body + click) * env;
        sig = sig + (sig.distort * 0.15);  // Subtle saturation
        sig = sig * amp;
        sig = Pan2.ar(sig, pan);
        Out.ar(0, sig);
    }).add;

    SynthDef(\snare, {
        arg amp=0.4, pan=0;
        var sig, env, tone, snares, body, shell;
        env = EnvGen.kr(Env.perc(0.001, 0.18), doneAction:2);

        // Multi-layer snare
        tone = SinOsc.ar(200) * 0.15;
        body = SinOsc.ar(180) * EnvGen.kr(Env.perc(0.001, 0.05)) * 0.2;
        snares = HPF.ar(WhiteNoise.ar(1), 1500) * 0.4;
        snares = snares + BPF.ar(WhiteNoise.ar(1), 3000, 0.3) * 0.3;
        shell = BPF.ar(WhiteNoise.ar(0.5), 400, 1) * EnvGen.kr(Env.perc(0.001, 0.08)) * 0.2;

        sig = (tone + body + snares + shell) * env;
        sig = sig + (BPF.ar(sig, 200, 1.5) * 0.2);  // Body resonance
        sig = sig * amp;
        sig = Pan2.ar(sig, pan);
        Out.ar(0, sig);
    }).add;

    SynthDef(\hihat, {
        arg amp=0.2, pan=0, release=0.05;
        var sig, env, metal;
        env = EnvGen.kr(Env.perc(0.001, release), doneAction:2);

        // Metallic layers
        metal = Mix.ar([
            HPF.ar(WhiteNoise.ar(1), 7000) * 0.5,
            BPF.ar(WhiteNoise.ar(1), 9000, 0.5) * 0.3,
            BPF.ar(WhiteNoise.ar(1), 12000, 0.3) * 0.2
        ]);

        sig = metal * env * amp;
        sig = sig + (sig * SinOsc.ar(327) * 0.02);  // Slight metallic ring
        sig = Pan2.ar(sig, pan);
        Out.ar(0, sig);
    }).add;

    SynthDef(\ride, {
        arg amp=0.25, pan=0.3;
        var sig, env, metal, bell, shimmer;
        env = EnvGen.kr(Env.perc(0.001, 0.4, curve: -2), doneAction:2);

        // Complex metallic sound
        bell = Mix.ar([
            SinOsc.ar(800) * 0.08,
            SinOsc.ar(1071) * 0.06,
            SinOsc.ar(1453) * 0.04,
            SinOsc.ar(1968) * 0.03
        ]);

        metal = HPF.ar(WhiteNoise.ar(0.6), 6000);
        shimmer = BPF.ar(WhiteNoise.ar(0.4), 8000, 0.5);

        sig = (bell + metal + shimmer) * env;
        sig = sig + CombC.ar(sig, 0.1, 0.03, 0.2) * 0.15;  // Metallic resonance
        sig = sig * amp;
        sig = Pan2.ar(sig, pan);
        Out.ar(0, sig);
    }).add;

    SynthDef(\tom, {
        arg freq=120, amp=0.5, pan=0;
        var sig, env, pitchenv, tone, shell, attack;
        env = EnvGen.kr(Env.perc(0.001, 0.3, curve: -4), doneAction:2);
        pitchenv = EnvGen.kr(Env.perc(0.001, 0.12)) * freq * 1.8;

        // Layered tom sound
        tone = SinOsc.ar(freq + pitchenv) * 0.7;
        shell = BPF.ar(WhiteNoise.ar(0.3), freq * 2, 0.8) * 0.25;
        attack = HPF.ar(WhiteNoise.ar(0.5), freq * 4) * EnvGen.kr(Env.perc(0.001, 0.02)) * 0.2;

        sig = (tone + shell + attack) * env;
        sig = sig + (BPF.ar(sig, freq, 2) * 0.3);  // Resonance
        sig = sig * amp;
        sig = Pan2.ar(sig, pan);
        Out.ar(0, sig);
    }).add;

    s.sync;

    // Tempo
    TempoClock.tempo = 85/60;

    // Extended chord voicings - 16 bar form with a journey
    // Section A (8 bars) - Establishing and developing
    ~dmin9 = [62, 65, 69, 72, 76];     // D F A C E
    ~em7 = [64, 67, 71, 74];           // E G B D
    ~fmaj9 = [65, 69, 72, 76, 79];     // F A C E G
    ~gmin9 = [67, 70, 74, 77, 81];     // G Bb D F A

    // Section B (8 bars) - Lift and return
    ~amin9 = [69, 72, 76, 79, 83];     // A C E G B
    ~bbmaj9 = [70, 74, 77, 81, 84];    // Bb D F A C
    ~cmaj9 = [72, 76, 79, 83, 86];     // C E G B D
    ~gm7sus = [67, 72, 74, 77];        // G C D F (sus sound)

    // Patterns
    ~chordPat = Pbind(
        \instrument, \epiano,
        \midinote, Pseq([
            // Section A - home base, exploring
            ~dmin9, ~dmin9,
            ~em7, ~fmaj9,
            ~gmin9, ~gmin9,
            ~fmaj9, ~em7,
            // Section B - lift up, tension and release
            ~amin9, ~bbmaj9,
            ~cmaj9, ~gm7sus,
            ~gmin9, ~fmaj9,
            ~em7, ~dmin9
        ], inf),
        \dur, 2,
        \amp, 0.25,
        \release, 3,
        \pan, Pwhite(-0.3, 0.3)
    );

    ~padPat = Pbind(
        \instrument, \pad,
        \midinote, Pseq([
            [50, 57, 62],   // D min
            [52, 59, 64],   // E min
            [55, 62, 67],   // G min
            [53, 60, 65],   // F maj
            [58, 65, 70],   // Bb maj
            [57, 64, 69],   // A min
            [60, 67, 72],   // C maj
            [55, 62, 67]    // G min
        ], inf),
        \dur, 4,
        \amp, 0.12,
        \pan, Pseq([-0.5, 0.5], inf)
    );

    // Progressive bass line - melodic, rhythmic, counterpoint
    // Inspired by Leprous/Periphery/Exivious
    ~bassPat = Pbind(
        \instrument, \bass,
        \midinote, Pseq([
            // Bar 1-2: Dmin9 - melodic approach
            50, 57, 53, 57, 50, 45, 50, 53,
            // Bar 3-4: Em7 -> Fmaj9 - counterpoint movement
            52, 59, 55, 52, 53, 57, 60, 62, 60, 57,
            // Bar 5-6: Gmin9 - syncopated groove
            55, \rest, 55, 62, 58, 55, 53, 55,
            55, 50, 55, 57, 55, 62, 58,
            // Bar 7-8: Fmaj9 -> Em7 - building tension
            53, 60, 57, 53, 52, 59, 64, 62,
            52, 50, 48, 47, 50, 52, 53, 55,
            // Bar 9-10: Amin9 -> Bbmaj9 - lift up
            57, 64, 60, 57, 55, 57, 60,
            58, 62, 65, 62, 58, 55, 58, 60,
            // Bar 11-12: Cmaj9 -> Gm7sus - peak
            60, 67, 64, 60, 59, 60, 62,
            55, 62, 67, 64, 62, 60, 59, 57,
            // Bar 13-14: Gmin9 -> Fmaj9 - descending
            55, 62, 58, 55, 53, 55, 57, 58,
            53, 60, 57, 55, 53, 50, 53,
            // Bar 15-16: Em7 -> Dmin9 - return home
            52, 59, 55, 52, 50, 52, 55,
            50, 57, 53, 50, 48, 50, 45, 38, 50
        ], inf),
        \dur, Pseq([
            // Rhythmic complexity - odd groupings
            0.5, 0.25, 0.25, 0.5, 0.5, 0.25, 0.75, 0.5,
            0.5, 0.25, 0.75, 0.5, 0.5, 0.25, 0.25, 0.5, 0.5,
            0.5, 0.25, 0.5, 0.25, 0.5, 0.75, 0.75, 0.5,
            0.5, 0.25, 0.5, 0.25, 0.5, 0.5, 0.5,
            0.5, 0.5, 0.5, 0.5, 0.5, 0.25, 0.25, 0.5,
            0.5, 0.25, 0.25, 0.25, 0.25, 0.25, 0.25, 0.5,
            0.5, 0.5, 0.5, 0.5, 0.25, 0.75, 0.5,
            0.5, 0.25, 0.25, 0.5, 0.5, 0.25, 0.5, 0.5,
            0.5, 0.5, 0.5, 0.5, 0.5, 0.25, 0.75,
            0.5, 0.5, 0.5, 0.5, 0.75, 0.25, 0.5,
            0.5, 0.25, 0.25, 0.25, 0.25, 0.5, 0.5, 0.5,
            0.5, 0.5, 0.5, 0.5, 0.25, 0.25, 0.25, 0.25,
            0.5, 0.25, 0.25, 0.5, 0.5, 0.25, 0.25, 0.25, 0.25, 0.5, 0.5
        ], inf),
        \amp, Prand([0.26, 0.28, 0.24, 0.3, 0.22], inf),  // Dynamic variation
        \release, Prand([0.5, 0.6, 0.4, 0.7], inf)
    );

    // Prog Metal Drum Patterns
    ~kickPat = Pbind(
        \instrument, \kick,
        \dur, Pseq([
            // Bar 1-2: Establishing groove
            Pseq([1, 0.5, 0.5, 1, 0.75, 0.25], 1),
            Pseq([1, 0.5, 0.5, 1, 1], 1),
            // Bar 3-4: Variation
            Pseq([1, 1, 0.5, 0.5, 1], 1),
            Pseq([0.75, 0.25, 0.5, 0.5, 1, 0.5, 0.5], 1),
            // Bar 5-6: Back to groove
            Pseq([1, 0.5, 0.5, 1, 0.75, 0.25], 1),
            Pseq([1, 0.5, 0.5, 1, 1], 1),
            // Bar 7-8: Fill setup
            Pseq([1, 1, 0.5, 0.5, 1], 1),
            Pseq([0.5, 0.5, 0.5, 0.5, 0.5, 0.5, 0.5, 0.5], 1),
            // Bar 9-16: Section B (similar with variations)
            Pseq([1, 0.5, 0.5, 1, 1], 2),
            Pseq([0.75, 0.25, 1, 0.5, 0.5, 1], 1),
            Pseq([1, 0.5, 0.5, 1, 0.75, 0.25], 1),
            Pseq([1, 1, 0.5, 0.5, 1], 1),
            Pseq([1, 0.5, 0.5, 1, 1], 1),
            Pseq([0.75, 0.25, 0.5, 0.5, 0.5, 0.5, 0.5, 0.5], 1),
            Pseq([0.25, 0.25, 0.25, 0.25, 0.5, 0.5, 0.5, 0.5, 0.5], 1)
        ], inf),
        \amp, 0.6
    );

    ~snarePat = Pbind(
        \instrument, \snare,
        \dur, Pseq([
            // Backbeats and ghost notes
            Pseq([1, 0.75, 0.25, 1, 1], 2),
            Pseq([1, 0.5, 0.25, 0.25, 1, 0.5, 0.5], 1),
            Pseq([1, 1, 0.5, 0.5, 1], 1),
            Pseq([1, 0.5, 0.5, 1, 0.5, 0.5], 1),
            Pseq([1, 1, 1, 0.5, 0.5], 1),
            Pseq([1, 0.5, 0.25, 0.25, 1, 1], 1),
            Pseq([0.5, 0.5, 1, 0.5, 0.5, 1], 1),
            Pseq([1, 0.5, 0.5, 0.5, 0.5, 0.5, 0.5], 1),
            Pseq([0.25, 0.25, 0.25, 0.25, 0.5, 0.5, 0.5, 0.5, 1], 1)
        ], inf),
        \amp, Pseq([
            Pn(Pseq([0.5, 0.15, 0.5, 0.15]), 8),  // Ghost notes
            Pn(Pseq([0.5, 0.15, 0.5, 0.4, 0.5]), 8)
        ], inf)
    );

    ~hihatPat = Pbind(
        \instrument, \hihat,
        \dur, Prand([
            Pseq([0.25], 16),
            Pseq([0.25, 0.25, 0.125, 0.125], 8),
            Pseq([0.25, 0.125, 0.125], 10),
            Pseq([0.25, 0.25, 0.25, 0.125, 0.125], 6)
        ], inf),
        \amp, Prand([0.15, 0.18, 0.12, 0.2], inf),
        \release, Prand([0.04, 0.06, 0.08], inf)
    );

    ~ridePat = Pbind(
        \instrument, \ride,
        \dur, Pseq([
            Pseq([0.5], 32),  // Section A - steady ride
            Pseq([0.25, 0.25, 0.5], 21), Pseq([0.25], 5)  // Section B - variation
        ], inf),
        \amp, Prand([0.22, 0.25, 0.28], inf),
        \pan, Pwhite(0.2, 0.4)
    );

    ~tomPat = Pbind(
        \instrument, \tom,
        \freq, Pseq([
            \rest, \rest, \rest, \rest,
            \rest, \rest, \rest, Pseq([150, 120, 100], 1),  // Fill at bar 8
            \rest, \rest, \rest, \rest,
            \rest, \rest, \rest, Pseq([150, 120], 1)  // Small fill at bar 16
        ], inf),
        \dur, Pseq([
            Pseq([4], 7), Pseq([0.5, 0.5, 0.5], 1), Pseq([0.5],1),
            Pseq([4], 7), Pseq([0.75, 0.75], 1), Pseq([0.5], 5)
        ], inf),
        \amp, 0.45,
        \pan, Pseq([-0.3, 0, 0.3], inf)
    );

    // Play it
    ~chords = ~chordPat.play(quant: 4);
    ~pads = ~padPat.play(quant: 4);
    ~bass = ~bassPat.play(quant: 4);
    ~kick = ~kickPat.play(quant: 4);
    ~snare = ~snarePat.play(quant: 4);
    ~hihat = ~hihatPat.play(quant: 4);
    ~ride = ~ridePat.play(quant: 4);
    ~toms = ~tomPat.play(quant: 4);

    "Jazz Fusion + Prog Metal Drums + Bass - Ready to shred!".postln;
});
)

// To stop:
// ~chords.stop; ~pads.stop; ~bass.stop; ~kick.stop; ~snare.stop; ~hihat.stop; ~ride.stop; ~toms.stop;
