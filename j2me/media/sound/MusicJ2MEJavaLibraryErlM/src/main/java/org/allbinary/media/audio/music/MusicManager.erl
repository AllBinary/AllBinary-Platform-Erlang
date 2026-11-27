% Generated Code Do Not Modify
% package org.allbinary.media.audio.music
% import org.allbinary.thread.ARunnable
% import javax.microedition.media.Player
% import javax.microedition.media.PlayerListener
% import org.allbinary.AvianUtil
% import org.allbinary.logic.communication.log.PreLogUtil
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.logic.string.StringUtil
% import org.allbinary.media.audio.NoSound
% import org.allbinary.media.audio.PlayerStateUtil
% import org.allbinary.media.audio.Sound
% import org.allbinary.string.CommonLabels
% import org.allbinary.string.CommonSeps
% import org.allbinary.string.CommonStrings
% import org.allbinary.time.GameTickTimeDelayHelper
% import org.allbinary.time.GameTickTimeDelayHelperFactory
% import org.allbinary.time.TimeDelayHelper
% import org.allbinary.util.BasicArrayList
% import org.allbinary.util.BasicArrayListUtil
% import org.allbinary.media.audio.music.MusicManager.MusicManagerPlayerListener

-module('MusicManager').
-allbinary_package('org.allbinary.media.audio.music').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

init_fields(This) ->
    erlang:put({This, commonStrings}, 'CommonStrings':getInstance()),
    erlang:put({This, commonSeps}, 'CommonSeps':getInstance()),
    erlang:put({This, basicArrayListUtil}, 'BasicArrayListUtil':getInstance()),
    erlang:put({This, gameTickTimeDelayHelper}, 'GameTickTimeDelayHelperFactory':getInstance()),
    erlang:put({This, playerStateUtil}, 'PlayerStateUtil':getInstance()),
    erlang:put({This, timeDelayHelper}, 'TimeDelayHelper':new(0)),
    erlang:put({This, playerListener}, 'MusicManagerPlayerListener':new(This, This)),
    erlang:put({This, 'PLAY'}, "Play "),
    erlang:put({This, 'SONG'}, " for: "),
    erlang:put({This, 'NEXT_SONG'}, allbinary_java:string_concat([erlang:get({'CommonLabels':getInstance(), 'NEXT'}), " Song: "])),
    erlang:put({This, 'STOPPING'}, "Stopping Current Song: "),
    erlang:put({This, 'ENDING'}, "Ending Current Song: "),
    erlang:put({This, 'WAITING_FOR_MEDIA_TO_END'}, "Waiting for media to end"),
    erlang:put({This, 'ALREADY_PLAYING'}, "Already Playing: "),
    erlang:put({This, 'ALREADY_ENDED'}, "Last Song already ended: "),
    allbinary_java:init_field(This, songList, undefined),
    erlang:put({This, currentSongSound}, 'NoSound':getInstance()),
    erlang:put({This, nextSongSound}, 'NoSound':getInstance()),
    allbinary_java:init_field(This, reset, false),
    allbinary_java:init_field(This, noDuration, false),
    erlang:put({This, stopped}, true),
    ok.


new(MusicServiceClass, SongList) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, MusicServiceClass, SongList),
    This.

'$init'(This, MusicServiceClass, SongList) ->
    init_fields(This),
        erlang:put({This, songList}, SongList).

startNewSong(This) ->
        case (erlang:get({This, nextSongSound}) =:= 'NoSound':getInstance()) of
            true ->
            RandomSongSound = (fun(Target_N67161) -> (erlang:get({Target_N67161, '$class'})):getRandom(Target_N67161, erlang:get({This, songList})) end)(erlang:get({This, basicArrayListUtil})),
            (erlang:get({This, '$class'})):nextSong(This, RandomSongSound, 0, 0);
            false -> ok
        end,
        (erlang:get({This, '$class'})):process(This).

nextSong(This, NextSongSound, LeftVolume, RightVolume) when is_integer(LeftVolume), is_integer(RightVolume) ->
        'PreLogUtil':put((fun(Target_N67320) -> (erlang:get({Target_N67320, '$class'})):toString(Target_N67320) end)((fun(Target_N67327) -> (erlang:get({Target_N67327, '$class'})):append(Target_N67327, (erlang:get({NextSongSound, '$class'})):getResource(NextSongSound)) end)((fun(Target_N67334) -> (erlang:get({Target_N67334, '$class'})):append(Target_N67334, erlang:get({This, 'NEXT_SONG'})) end)('StringMaker':new()))), This, erlang:get({erlang:get({This, commonStrings}), 'PROCESS'})),
        erlang:put({This, nextSongSound}, NextSongSound),
        (erlang:get({This, '$class'})):reset(This),
        erlang:put({This, stopped}, false).

reset(This) ->
        erlang:put({This, reset}, true).

process(This) ->
        try
        try
            case erlang:get({This, stopped}) of
                true ->
                throw({'$return', ok});
                false -> ok
            end,
            case ((fun(Target_N67659) -> (erlang:get({Target_N67659, '$class'})):size(Target_N67659) end)(erlang:get({This, songList})) =:= 0) of
                true ->
                throw({'$return', ok});
                false -> ok
            end,
            case ((((fun(Target_N67708) -> (erlang:get({Target_N67708, '$class'})):isTime(Target_N67708, erlang:get({erlang:get({This, gameTickTimeDelayHelper}), startTime})) end)(erlang:get({This, timeDelayHelper})) andalso (not erlang:get({This, noDuration})))) orelse erlang:get({This, reset})) of
                true ->
                erlang:put({This, reset}, false),
                erlang:put({This, noDuration}, false),
                EndingCurrentSongSound = erlang:get({This, currentSongSound}),
                NextSongSound = erlang:get({This, nextSongSound}),
                erlang:put({This, nextSongSound}, 'NoSound':getInstance()),
                case (NextSongSound =:= 'NoSound':getInstance()) of
                    true ->
                    erlang:put({This, currentSongSound}, (fun(Target_N68051) -> (erlang:get({Target_N68051, '$class'})):getRandom(Target_N68051, erlang:get({This, songList})) end)('BasicArrayListUtil':getInstance()));
                    false ->
                    erlang:put({This, currentSongSound}, NextSongSound)
                end,
                StartingCurrentSongSound = erlang:get({This, currentSongSound}),
                Duration = trunc((fun(Target_N68169) -> (erlang:get({Target_N68169, '$class'})):getDuration(Target_N68169) end)(erlang:get({This, currentSongSound}))),
                erlang:put({erlang:get({This, timeDelayHelper}), delay}, Duration),
                case (Duration =< 0) of
                    true ->
                    NO_DURATION_FOR = "No Duration for: ",
                    'PreLogUtil':put((fun(Target_N68340) -> (erlang:get({Target_N68340, '$class'})):toString(Target_N68340) end)((fun(Target_N68347) -> (erlang:get({Target_N68347, '$class'})):append(Target_N68347, (fun(Target_N68387) -> (erlang:get({Target_N68387, '$class'})):getResource(Target_N68387) end)(erlang:get({This, currentSongSound}))) end)((fun(Target_N68354) -> (erlang:get({Target_N68354, '$class'})):append(Target_N68354, NO_DURATION_FOR) end)('StringMaker':new()))), This, erlang:get({erlang:get({This, commonStrings}), 'PROCESS'})),
                    (fun(Target_N68441) -> (erlang:get({Target_N68441, '$class'})):addPlayerListener(Target_N68441, erlang:get({This, playerListener})) end)((fun(Target_N68448) -> (erlang:get({Target_N68448, '$class'})):getPlayerP(Target_N68448) end)(erlang:get({This, currentSongSound}))),
                    erlang:put({This, noDuration}, true);
                    false -> ok
                end,
                case (EndingCurrentSongSound =/= 'NoSound':getInstance()) of
                    true ->
                    case ((EndingCurrentSongSound =:= StartingCurrentSongSound) andalso ((fun(Target_N68776) -> (erlang:get({Target_N68776, '$class'})):getState(Target_N68776) end)((erlang:get({EndingCurrentSongSound, '$class'})):getPlayerP(EndingCurrentSongSound)) =:= erlang:get(allbinary_java:static_key('Player', 'STARTED')))) of
                        true ->
                        'PreLogUtil':put((fun(Target_N69381) -> (erlang:get({Target_N69381, '$class'})):toString(Target_N69381) end)((fun(Target_N69388) -> (erlang:get({Target_N69388, '$class'})):append(Target_N69388, (erlang:get({EndingCurrentSongSound, '$class'})):getResource(EndingCurrentSongSound)) end)((fun(Target_N69395) -> (erlang:get({Target_N69395, '$class'})):append(Target_N69395, erlang:get({This, 'ALREADY_PLAYING'})) end)('StringMaker':new()))), This, erlang:get({erlang:get({This, commonStrings}), 'PROCESS'})),
                        'PreLogUtil':put((fun(Target_N69495) -> (erlang:get({Target_N69495, '$class'})):toString(Target_N69495) end)((fun(Target_N69502) -> (erlang:get({Target_N69502, '$class'})):appendlong(Target_N69502, Duration) end)((fun(Target_N69509) -> (erlang:get({Target_N69509, '$class'})):append(Target_N69509, erlang:get({This, 'SONG'})) end)((fun(Target_N69516) -> (erlang:get({Target_N69516, '$class'})):append(Target_N69516, (erlang:get({EndingCurrentSongSound, '$class'})):getResource(EndingCurrentSongSound)) end)((fun(Target_N69523) -> (erlang:get({Target_N69523, '$class'})):append(Target_N69523, erlang:get({This, 'STOPPING'})) end)('StringMaker':new()))))), This, erlang:get({erlang:get({This, commonStrings}), 'PROCESS'})),
                        (fun(Target_N69637) -> (erlang:get({Target_N69637, '$class'})):stop(Target_N69637) end)((erlang:get({EndingCurrentSongSound, '$class'})):getPlayerP(EndingCurrentSongSound)),
                        (erlang:get({This, '$class'})):waitForStateChange(This, EndingCurrentSongSound, StartingCurrentSongSound);
                        false ->
                        case ((fun(Target_N68830) -> (erlang:get({Target_N68830, '$class'})):getState(Target_N68830) end)((erlang:get({EndingCurrentSongSound, '$class'})):getPlayerP(EndingCurrentSongSound)) =:= erlang:get(allbinary_java:static_key('Player', 'STARTED'))) of
                            true ->
                            'PreLogUtil':put((fun(Target_N69150) -> (erlang:get({Target_N69150, '$class'})):toString(Target_N69150) end)((fun(Target_N69157) -> (erlang:get({Target_N69157, '$class'})):appendlong(Target_N69157, Duration) end)((fun(Target_N69164) -> (erlang:get({Target_N69164, '$class'})):append(Target_N69164, erlang:get({This, 'SONG'})) end)((fun(Target_N69171) -> (erlang:get({Target_N69171, '$class'})):append(Target_N69171, (erlang:get({EndingCurrentSongSound, '$class'})):getResource(EndingCurrentSongSound)) end)((fun(Target_N69178) -> (erlang:get({Target_N69178, '$class'})):append(Target_N69178, erlang:get({This, 'STOPPING'})) end)('StringMaker':new()))))), This, erlang:get({erlang:get({This, commonStrings}), 'PROCESS'})),
                            (fun(Target_N69288) -> (erlang:get({Target_N69288, '$class'})):stop(Target_N69288) end)((erlang:get({EndingCurrentSongSound, '$class'})):getPlayerP(EndingCurrentSongSound)),
                            (erlang:get({This, '$class'})):waitForStateChange(This, EndingCurrentSongSound, StartingCurrentSongSound);
                            false ->
                            'PreLogUtil':put((fun(Target_N68896) -> (erlang:get({Target_N68896, '$class'})):toString(Target_N68896) end)((fun(Target_N68903) -> (erlang:get({Target_N68903, '$class'})):append(Target_N68903, (erlang:get({StartingCurrentSongSound, '$class'})):getResource(StartingCurrentSongSound)) end)((fun(Target_N68910) -> (erlang:get({Target_N68910, '$class'})):append(Target_N68910, erlang:get({This, 'PLAY'})) end)((fun(Target_N68917) -> (erlang:get({Target_N68917, '$class'})):append(Target_N68917, erlang:get({This, 'ALREADY_ENDED'})) end)('StringMaker':new())))), This, erlang:get({erlang:get({This, commonStrings}), 'PROCESS'})),
                            case 'AvianUtil':isAvian() of
                                true ->
                                (fun(Target_N69039) -> (erlang:get({Target_N69039, '$class'})):stop(Target_N69039) end)((erlang:get({EndingCurrentSongSound, '$class'})):getPlayerP(EndingCurrentSongSound)),
                                (fun(Target_N69067) -> (erlang:get({Target_N69067, '$class'})):stop(Target_N69067) end)((erlang:get({StartingCurrentSongSound, '$class'})):getPlayerP(StartingCurrentSongSound));
                                false -> ok
                            end,
                            (fun(Target_N69098) -> (erlang:get({Target_N69098, '$class'})):start(Target_N69098) end)((erlang:get({StartingCurrentSongSound, '$class'})):getPlayerP(StartingCurrentSongSound))
                        end
                    end;
                    false ->
                    'PreLogUtil':put((fun(Target_N68564) -> (erlang:get({Target_N68564, '$class'})):toString(Target_N68564) end)((fun(Target_N68571) -> (erlang:get({Target_N68571, '$class'})):appendlong(Target_N68571, Duration) end)((fun(Target_N68578) -> (erlang:get({Target_N68578, '$class'})):append(Target_N68578, erlang:get({This, 'SONG'})) end)((fun(Target_N68585) -> (erlang:get({Target_N68585, '$class'})):append(Target_N68585, (fun(Target_N68628) -> (erlang:get({Target_N68628, '$class'})):getResource(Target_N68628) end)(erlang:get({This, currentSongSound}))) end)((fun(Target_N68592) -> (erlang:get({Target_N68592, '$class'})):append(Target_N68592, erlang:get({This, 'PLAY'})) end)('StringMaker':new()))))), This, erlang:get({erlang:get({This, commonStrings}), 'PROCESS'})),
                    (fun(Target_N68705) -> (erlang:get({Target_N68705, '$class'})):start(Target_N68705) end)((fun(Target_N68712) -> (erlang:get({Target_N68712, '$class'})):getPlayerP(Target_N68712) end)(erlang:get({This, currentSongSound})))
                end;
                false -> ok
            end
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            erlang:put({local, ?MODULE, 'N67611', resource}, erlang:get({'StringUtil':getInstance(), 'EMPTY_STRING'})),
            case (erlang:get({This, currentSongSound}) =/= 'NoSound':getInstance()) of
                true ->
                erlang:put({local, ?MODULE, 'N67611', resource}, (fun(Target_N69831) -> (erlang:get({Target_N69831, '$class'})):getResource(Target_N69831) end)(erlang:get({This, currentSongSound})));
                false -> ok
            end,
            'PreLogUtil':putOE(allbinary_java:string_concat([erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION_LABEL'}), erlang:get({local, ?MODULE, 'N67611', resource})]), This, erlang:get({erlang:get({This, commonStrings}), 'PROCESS'}), E)
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

% throws Exception
waitForStateChange(This, EndingCurrentSongSound, StartingCurrentSongSound) ->
        (fun Loop() -> case ((fun(Target_N70084) -> (erlang:get({Target_N70084, '$class'})):getState(Target_N70084) end)((erlang:get({EndingCurrentSongSound, '$class'})):getPlayerP(EndingCurrentSongSound)) =:= erlang:get(allbinary_java:static_key('Player', 'STARTED'))) of true ->
            'PreLogUtil':put(erlang:get({This, 'WAITING_FOR_MEDIA_TO_END'}), This, erlang:get({erlang:get({This, commonStrings}), 'PROCESS'})),
            timer:sleep(100),
            Loop();
        false -> ok end end)(),
        'PreLogUtil':put((fun(Target_N70146) -> (erlang:get({Target_N70146, '$class'})):toString(Target_N70146) end)((fun(Target_N70153) -> (erlang:get({Target_N70153, '$class'})):append(Target_N70153, (erlang:get({StartingCurrentSongSound, '$class'})):getResource(StartingCurrentSongSound)) end)((fun(Target_N70160) -> (erlang:get({Target_N70160, '$class'})):append(Target_N70160, erlang:get({This, 'PLAY'})) end)((fun(Target_N70167) -> (erlang:get({Target_N70167, '$class'})):append(Target_N70167, erlang:get({erlang:get({This, commonSeps}), 'SPACE'})) end)((fun(Target_N70174) -> (erlang:get({Target_N70174, '$class'})):append(Target_N70174, (fun(Target_N70195) -> (erlang:get({Target_N70195, '$class'})):convert(Target_N70195, (fun(Target_N70215) -> (erlang:get({Target_N70215, '$class'})):getState(Target_N70215) end)((erlang:get({EndingCurrentSongSound, '$class'})):getPlayerP(EndingCurrentSongSound))) end)(erlang:get({This, playerStateUtil}))) end)('StringMaker':new()))))), This, erlang:get({erlang:get({This, commonStrings}), 'PROCESS'})),
        (fun(Target_N70330) -> (erlang:get({Target_N70330, '$class'})):start(Target_N70330) end)((erlang:get({StartingCurrentSongSound, '$class'})):getPlayerP(StartingCurrentSongSound)).

% throws Exception
stop(This) ->
        try
            CurrentSongSound = erlang:get({This, currentSongSound}),
            case (CurrentSongSound =/= 'NoSound':getInstance()) of
                true ->
                erlang:put({This, stopped}, true),
                'PreLogUtil':put((fun(Target_N70580) -> (erlang:get({Target_N70580, '$class'})):toString(Target_N70580) end)((fun(Target_N70587) -> (erlang:get({Target_N70587, '$class'})):append(Target_N70587, (erlang:get({CurrentSongSound, '$class'})):getResource(CurrentSongSound)) end)((fun(Target_N70594) -> (erlang:get({Target_N70594, '$class'})):append(Target_N70594, erlang:get({This, 'ENDING'})) end)('StringMaker':new()))), This, erlang:get({erlang:get({This, commonStrings}), 'PROCESS'})),
                (fun(Target_N70681) -> (erlang:get({Target_N70681, '$class'})):stop(Target_N70681) end)((erlang:get({CurrentSongSound, '$class'})):getPlayerP(CurrentSongSound));
                false -> ok
            end,
            (fun(Target_N70712) -> (erlang:get({Target_N70712, '$class'})):setStartTime(Target_N70712, 0) end)(erlang:get({This, timeDelayHelper})),
            'PreLogUtil':put((fun(Target_N70759) -> (erlang:get({Target_N70759, '$class'})):toString(Target_N70759) end)((fun(Target_N70766) -> (erlang:get({Target_N70766, '$class'})):append(Target_N70766, (fun(Target_N70817) -> (erlang:get({Target_N70817, '$class'})):toString(Target_N70817, CurrentSongSound) end)('StringUtil':getInstance())) end)((fun(Target_N70773) -> (erlang:get({Target_N70773, '$class'})):append(Target_N70773, erlang:get({erlang:get({This, commonStrings}), 'END'})) end)('StringMaker':new()))), This, erlang:get({erlang:get({This, commonStrings}), 'END'}))
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            erlang:put({local, ?MODULE, 'N70438', resource}, erlang:get({'StringUtil':getInstance(), 'EMPTY_STRING'})),
            case (erlang:get({This, currentSongSound}) =/= 'NoSound':getInstance()) of
                true ->
                erlang:put({local, ?MODULE, 'N70438', resource}, (fun(Target_N70995) -> (erlang:get({Target_N70995, '$class'})):getResource(Target_N70995) end)(erlang:get({This, currentSongSound})));
                false -> ok
            end,
            'PreLogUtil':putOE(allbinary_java:string_concat([erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION_LABEL'}), erlang:get({local, ?MODULE, 'N70438', resource})]), This, erlang:get({erlang:get({This, commonStrings}), 'END'}), E)
        end.

