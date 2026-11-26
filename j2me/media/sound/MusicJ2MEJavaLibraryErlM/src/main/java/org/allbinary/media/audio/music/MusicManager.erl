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
    erlang:put({This, playerListener}, 'MusicManagerPlayerListener':new(This)),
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
            RandomSongSound = (fun(Target_N67575) -> (erlang:get({Target_N67575, '$class'})):getRandom(Target_N67575, erlang:get({This, songList})) end)(erlang:get({This, basicArrayListUtil})),
            (erlang:get({This, '$class'})):nextSong(This, RandomSongSound, 0, 0);
            false -> ok
        end,
        (erlang:get({This, '$class'})):process(This).

nextSong(This, NextSongSound, LeftVolume, RightVolume) when is_integer(LeftVolume), is_integer(RightVolume) ->
        'PreLogUtil':put((fun(Target_N67734) -> (erlang:get({Target_N67734, '$class'})):toString(Target_N67734) end)((fun(Target_N67741) -> (erlang:get({Target_N67741, '$class'})):append(Target_N67741, (erlang:get({NextSongSound, '$class'})):getResource(NextSongSound)) end)((fun(Target_N67748) -> (erlang:get({Target_N67748, '$class'})):append(Target_N67748, erlang:get({This, 'NEXT_SONG'})) end)('StringMaker':new()))), This, erlang:get({erlang:get({This, commonStrings}), 'PROCESS'})),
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
            case ((fun(Target_N68073) -> (erlang:get({Target_N68073, '$class'})):size(Target_N68073) end)(erlang:get({This, songList})) =:= 0) of
                true ->
                throw({'$return', ok});
                false -> ok
            end,
            case ((((fun(Target_N68122) -> (erlang:get({Target_N68122, '$class'})):isTime(Target_N68122, erlang:get({erlang:get({This, gameTickTimeDelayHelper}), startTime})) end)(erlang:get({This, timeDelayHelper})) andalso (not erlang:get({This, noDuration})))) orelse erlang:get({This, reset})) of
                true ->
                erlang:put({This, reset}, false),
                erlang:put({This, noDuration}, false),
                EndingCurrentSongSound = erlang:get({This, currentSongSound}),
                NextSongSound = erlang:get({This, nextSongSound}),
                erlang:put({This, nextSongSound}, 'NoSound':getInstance()),
                case (NextSongSound =:= 'NoSound':getInstance()) of
                    true ->
                    erlang:put({This, currentSongSound}, (fun(Target_N68465) -> (erlang:get({Target_N68465, '$class'})):getRandom(Target_N68465, erlang:get({This, songList})) end)('BasicArrayListUtil':getInstance()));
                    false ->
                    erlang:put({This, currentSongSound}, NextSongSound)
                end,
                StartingCurrentSongSound = erlang:get({This, currentSongSound}),
                Duration = trunc((fun(Target_N68583) -> (erlang:get({Target_N68583, '$class'})):getDuration(Target_N68583) end)(erlang:get({This, currentSongSound}))),
                erlang:put({erlang:get({This, timeDelayHelper}), delay}, Duration),
                case (Duration =< 0) of
                    true ->
                    NO_DURATION_FOR = "No Duration for: ",
                    'PreLogUtil':put((fun(Target_N68754) -> (erlang:get({Target_N68754, '$class'})):toString(Target_N68754) end)((fun(Target_N68761) -> (erlang:get({Target_N68761, '$class'})):append(Target_N68761, (fun(Target_N68801) -> (erlang:get({Target_N68801, '$class'})):getResource(Target_N68801) end)(erlang:get({This, currentSongSound}))) end)((fun(Target_N68768) -> (erlang:get({Target_N68768, '$class'})):append(Target_N68768, NO_DURATION_FOR) end)('StringMaker':new()))), This, erlang:get({erlang:get({This, commonStrings}), 'PROCESS'})),
                    (fun(Target_N68855) -> (erlang:get({Target_N68855, '$class'})):addPlayerListener(Target_N68855, erlang:get({This, playerListener})) end)((fun(Target_N68862) -> (erlang:get({Target_N68862, '$class'})):getPlayerP(Target_N68862) end)(erlang:get({This, currentSongSound}))),
                    erlang:put({This, noDuration}, true);
                    false -> ok
                end,
                case (EndingCurrentSongSound =/= 'NoSound':getInstance()) of
                    true ->
                    case ((EndingCurrentSongSound =:= StartingCurrentSongSound) andalso ((fun(Target_N69190) -> (erlang:get({Target_N69190, '$class'})):getState(Target_N69190) end)((erlang:get({EndingCurrentSongSound, '$class'})):getPlayerP(EndingCurrentSongSound)) =:= erlang:get(allbinary_java:static_key('Player', 'STARTED')))) of
                        true ->
                        'PreLogUtil':put((fun(Target_N69795) -> (erlang:get({Target_N69795, '$class'})):toString(Target_N69795) end)((fun(Target_N69802) -> (erlang:get({Target_N69802, '$class'})):append(Target_N69802, (erlang:get({EndingCurrentSongSound, '$class'})):getResource(EndingCurrentSongSound)) end)((fun(Target_N69809) -> (erlang:get({Target_N69809, '$class'})):append(Target_N69809, erlang:get({This, 'ALREADY_PLAYING'})) end)('StringMaker':new()))), This, erlang:get({erlang:get({This, commonStrings}), 'PROCESS'})),
                        'PreLogUtil':put((fun(Target_N69909) -> (erlang:get({Target_N69909, '$class'})):toString(Target_N69909) end)((fun(Target_N69916) -> (erlang:get({Target_N69916, '$class'})):appendlong(Target_N69916, Duration) end)((fun(Target_N69923) -> (erlang:get({Target_N69923, '$class'})):append(Target_N69923, erlang:get({This, 'SONG'})) end)((fun(Target_N69930) -> (erlang:get({Target_N69930, '$class'})):append(Target_N69930, (erlang:get({EndingCurrentSongSound, '$class'})):getResource(EndingCurrentSongSound)) end)((fun(Target_N69937) -> (erlang:get({Target_N69937, '$class'})):append(Target_N69937, erlang:get({This, 'STOPPING'})) end)('StringMaker':new()))))), This, erlang:get({erlang:get({This, commonStrings}), 'PROCESS'})),
                        (fun(Target_N70051) -> (erlang:get({Target_N70051, '$class'})):stop(Target_N70051) end)((erlang:get({EndingCurrentSongSound, '$class'})):getPlayerP(EndingCurrentSongSound)),
                        (erlang:get({This, '$class'})):waitForStateChange(This, EndingCurrentSongSound, StartingCurrentSongSound);
                        false ->
                        case ((fun(Target_N69244) -> (erlang:get({Target_N69244, '$class'})):getState(Target_N69244) end)((erlang:get({EndingCurrentSongSound, '$class'})):getPlayerP(EndingCurrentSongSound)) =:= erlang:get(allbinary_java:static_key('Player', 'STARTED'))) of
                            true ->
                            'PreLogUtil':put((fun(Target_N69564) -> (erlang:get({Target_N69564, '$class'})):toString(Target_N69564) end)((fun(Target_N69571) -> (erlang:get({Target_N69571, '$class'})):appendlong(Target_N69571, Duration) end)((fun(Target_N69578) -> (erlang:get({Target_N69578, '$class'})):append(Target_N69578, erlang:get({This, 'SONG'})) end)((fun(Target_N69585) -> (erlang:get({Target_N69585, '$class'})):append(Target_N69585, (erlang:get({EndingCurrentSongSound, '$class'})):getResource(EndingCurrentSongSound)) end)((fun(Target_N69592) -> (erlang:get({Target_N69592, '$class'})):append(Target_N69592, erlang:get({This, 'STOPPING'})) end)('StringMaker':new()))))), This, erlang:get({erlang:get({This, commonStrings}), 'PROCESS'})),
                            (fun(Target_N69702) -> (erlang:get({Target_N69702, '$class'})):stop(Target_N69702) end)((erlang:get({EndingCurrentSongSound, '$class'})):getPlayerP(EndingCurrentSongSound)),
                            (erlang:get({This, '$class'})):waitForStateChange(This, EndingCurrentSongSound, StartingCurrentSongSound);
                            false ->
                            'PreLogUtil':put((fun(Target_N69310) -> (erlang:get({Target_N69310, '$class'})):toString(Target_N69310) end)((fun(Target_N69317) -> (erlang:get({Target_N69317, '$class'})):append(Target_N69317, (erlang:get({StartingCurrentSongSound, '$class'})):getResource(StartingCurrentSongSound)) end)((fun(Target_N69324) -> (erlang:get({Target_N69324, '$class'})):append(Target_N69324, erlang:get({This, 'PLAY'})) end)((fun(Target_N69331) -> (erlang:get({Target_N69331, '$class'})):append(Target_N69331, erlang:get({This, 'ALREADY_ENDED'})) end)('StringMaker':new())))), This, erlang:get({erlang:get({This, commonStrings}), 'PROCESS'})),
                            case 'AvianUtil':isAvian() of
                                true ->
                                (fun(Target_N69453) -> (erlang:get({Target_N69453, '$class'})):stop(Target_N69453) end)((erlang:get({EndingCurrentSongSound, '$class'})):getPlayerP(EndingCurrentSongSound)),
                                (fun(Target_N69481) -> (erlang:get({Target_N69481, '$class'})):stop(Target_N69481) end)((erlang:get({StartingCurrentSongSound, '$class'})):getPlayerP(StartingCurrentSongSound));
                                false -> ok
                            end,
                            (fun(Target_N69512) -> (erlang:get({Target_N69512, '$class'})):start(Target_N69512) end)((erlang:get({StartingCurrentSongSound, '$class'})):getPlayerP(StartingCurrentSongSound))
                        end
                    end;
                    false ->
                    'PreLogUtil':put((fun(Target_N68978) -> (erlang:get({Target_N68978, '$class'})):toString(Target_N68978) end)((fun(Target_N68985) -> (erlang:get({Target_N68985, '$class'})):appendlong(Target_N68985, Duration) end)((fun(Target_N68992) -> (erlang:get({Target_N68992, '$class'})):append(Target_N68992, erlang:get({This, 'SONG'})) end)((fun(Target_N68999) -> (erlang:get({Target_N68999, '$class'})):append(Target_N68999, (fun(Target_N69042) -> (erlang:get({Target_N69042, '$class'})):getResource(Target_N69042) end)(erlang:get({This, currentSongSound}))) end)((fun(Target_N69006) -> (erlang:get({Target_N69006, '$class'})):append(Target_N69006, erlang:get({This, 'PLAY'})) end)('StringMaker':new()))))), This, erlang:get({erlang:get({This, commonStrings}), 'PROCESS'})),
                    (fun(Target_N69119) -> (erlang:get({Target_N69119, '$class'})):start(Target_N69119) end)((fun(Target_N69126) -> (erlang:get({Target_N69126, '$class'})):getPlayerP(Target_N69126) end)(erlang:get({This, currentSongSound})))
                end;
                false -> ok
            end
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            erlang:put({local, ?MODULE, 'N68025', resource}, erlang:get({'StringUtil':getInstance(), 'EMPTY_STRING'})),
            case (erlang:get({This, currentSongSound}) =/= 'NoSound':getInstance()) of
                true ->
                erlang:put({local, ?MODULE, 'N68025', resource}, (fun(Target_N70245) -> (erlang:get({Target_N70245, '$class'})):getResource(Target_N70245) end)(erlang:get({This, currentSongSound})));
                false -> ok
            end,
            'PreLogUtil':putOE(allbinary_java:string_concat([erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION_LABEL'}), erlang:get({local, ?MODULE, 'N68025', resource})]), This, erlang:get({erlang:get({This, commonStrings}), 'PROCESS'}), E)
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

% throws Exception
waitForStateChange(This, EndingCurrentSongSound, StartingCurrentSongSound) ->
        (fun Loop() -> case ((fun(Target_N70498) -> (erlang:get({Target_N70498, '$class'})):getState(Target_N70498) end)((erlang:get({EndingCurrentSongSound, '$class'})):getPlayerP(EndingCurrentSongSound)) =:= erlang:get(allbinary_java:static_key('Player', 'STARTED'))) of true ->
            'PreLogUtil':put(erlang:get({This, 'WAITING_FOR_MEDIA_TO_END'}), This, erlang:get({erlang:get({This, commonStrings}), 'PROCESS'})),
            timer:sleep(100),
            Loop();
        false -> ok end end)(),
        'PreLogUtil':put((fun(Target_N70560) -> (erlang:get({Target_N70560, '$class'})):toString(Target_N70560) end)((fun(Target_N70567) -> (erlang:get({Target_N70567, '$class'})):append(Target_N70567, (erlang:get({StartingCurrentSongSound, '$class'})):getResource(StartingCurrentSongSound)) end)((fun(Target_N70574) -> (erlang:get({Target_N70574, '$class'})):append(Target_N70574, erlang:get({This, 'PLAY'})) end)((fun(Target_N70581) -> (erlang:get({Target_N70581, '$class'})):append(Target_N70581, erlang:get({erlang:get({This, commonSeps}), 'SPACE'})) end)((fun(Target_N70588) -> (erlang:get({Target_N70588, '$class'})):append(Target_N70588, (fun(Target_N70609) -> (erlang:get({Target_N70609, '$class'})):convert(Target_N70609, (fun(Target_N70629) -> (erlang:get({Target_N70629, '$class'})):getState(Target_N70629) end)((erlang:get({EndingCurrentSongSound, '$class'})):getPlayerP(EndingCurrentSongSound))) end)(erlang:get({This, playerStateUtil}))) end)('StringMaker':new()))))), This, erlang:get({erlang:get({This, commonStrings}), 'PROCESS'})),
        (fun(Target_N70744) -> (erlang:get({Target_N70744, '$class'})):start(Target_N70744) end)((erlang:get({StartingCurrentSongSound, '$class'})):getPlayerP(StartingCurrentSongSound)).

% throws Exception
stop(This) ->
        try
            CurrentSongSound = erlang:get({This, currentSongSound}),
            case (CurrentSongSound =/= 'NoSound':getInstance()) of
                true ->
                erlang:put({This, stopped}, true),
                'PreLogUtil':put((fun(Target_N70994) -> (erlang:get({Target_N70994, '$class'})):toString(Target_N70994) end)((fun(Target_N71001) -> (erlang:get({Target_N71001, '$class'})):append(Target_N71001, (erlang:get({CurrentSongSound, '$class'})):getResource(CurrentSongSound)) end)((fun(Target_N71008) -> (erlang:get({Target_N71008, '$class'})):append(Target_N71008, erlang:get({This, 'ENDING'})) end)('StringMaker':new()))), This, erlang:get({erlang:get({This, commonStrings}), 'PROCESS'})),
                (fun(Target_N71095) -> (erlang:get({Target_N71095, '$class'})):stop(Target_N71095) end)((erlang:get({CurrentSongSound, '$class'})):getPlayerP(CurrentSongSound));
                false -> ok
            end,
            (fun(Target_N71126) -> (erlang:get({Target_N71126, '$class'})):setStartTime(Target_N71126, 0) end)(erlang:get({This, timeDelayHelper})),
            'PreLogUtil':put((fun(Target_N71173) -> (erlang:get({Target_N71173, '$class'})):toString(Target_N71173) end)((fun(Target_N71180) -> (erlang:get({Target_N71180, '$class'})):append(Target_N71180, (fun(Target_N71231) -> (erlang:get({Target_N71231, '$class'})):toString(Target_N71231, CurrentSongSound) end)('StringUtil':getInstance())) end)((fun(Target_N71187) -> (erlang:get({Target_N71187, '$class'})):append(Target_N71187, erlang:get({erlang:get({This, commonStrings}), 'END'})) end)('StringMaker':new()))), This, erlang:get({erlang:get({This, commonStrings}), 'END'}))
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            erlang:put({local, ?MODULE, 'N70852', resource}, erlang:get({'StringUtil':getInstance(), 'EMPTY_STRING'})),
            case (erlang:get({This, currentSongSound}) =/= 'NoSound':getInstance()) of
                true ->
                erlang:put({local, ?MODULE, 'N70852', resource}, (fun(Target_N71409) -> (erlang:get({Target_N71409, '$class'})):getResource(Target_N71409) end)(erlang:get({This, currentSongSound})));
                false -> ok
            end,
            'PreLogUtil':putOE(allbinary_java:string_concat([erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION_LABEL'}), erlang:get({local, ?MODULE, 'N70852', resource})]), This, erlang:get({erlang:get({This, commonStrings}), 'END'}), E)
        end.
% Java nested class MusicManagerPlayerListener: move it to its own module 'MusicManagerPlayerListener'

