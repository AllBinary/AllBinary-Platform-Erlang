% Generated Code Do Not Modify
% package org.allbinary.media.audio.music
% import android.app.Activity
% import android.content.Context
% import android.content.Intent
% import org.allbinary.android.AndroidServicesUtil
% import org.allbinary.data.resource.ResourceUtil
% import org.allbinary.logic.communication.log.PreLogUtil
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.logic.string.StringUtil
% import org.allbinary.media.audio.NoSound
% import org.allbinary.media.audio.Sound
% import org.allbinary.string.CommonStateStrings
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
    erlang:put({This, 'PLAY'}, "Play "),
    erlang:put({This, 'FOR'}, " for: "),
    erlang:put({This, commonStrings}, 'CommonStrings':getInstance()),
    erlang:put({This, musicStrings}, 'MusicStrings':getInstance()),
    erlang:put({This, commonStateStrings}, 'CommonStateStrings':getInstance()),
    erlang:put({This, basicArrayListUtil}, 'BasicArrayListUtil':getInstance()),
    erlang:put({This, resourceUtil}, 'ResourceUtil':getInstance()),
    erlang:put({This, androidServicesUtil}, 'AndroidServicesUtil':getInstance()),
    erlang:put({This, gameTickTimeDelayHelper}, 'GameTickTimeDelayHelperFactory':getInstance()),
    erlang:put({This, timeDelayHelper}, 'TimeDelayHelper':new(0)),
    erlang:put({This, timeDelayHelper2}, 'TimeDelayHelper':new(1200)),
    allbinary_java:init_field(This, songList, undefined),
    erlang:put({This, currentSongSound}, 'NoSound':getInstance()),
    erlang:put({This, nextSongSound}, 'NoSound':getInstance()),
    erlang:put({This, leftVolume}, 100),
    erlang:put({This, rightVolume}, 100),
    allbinary_java:init_field(This, musicServiceClass, undefined),
    allbinary_java:init_field(This, currentIntent, undefined),
    ok.


new(MusicServiceClass, SongList) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, MusicServiceClass, SongList),
    This.

'$init'(This, MusicServiceClass, SongList) ->
    init_fields(This),
        'PreLogUtil':put((erlang:get({erlang:get({This, commonStateStrings}), 'CONTEXT'}) + (fun(Target_N66878) -> (erlang:get({Target_N66878, '$class'})):getContext(Target_N66878) end)(erlang:get({This, resourceUtil}))), This, erlang:get({erlang:get({This, commonStrings}), 'CONSTRUCTOR'})),
        erlang:put({This, musicServiceClass}, MusicServiceClass),
        erlang:put({This, currentIntent}, 'Intent':new((fun(Target_N66982) -> (erlang:get({Target_N66982, '$class'})):getContext(Target_N66982) end)(erlang:get({This, resourceUtil})), MusicServiceClass)),
        erlang:put({This, songList}, SongList).

nextSong(This, NextSongSound, LeftVolume, RightVolume) when is_integer(LeftVolume), is_integer(RightVolume) ->
        erlang:put({local, ?MODULE, 'N67106', nextSongSound}, NextSongSound),
        case (erlang:get({local, ?MODULE, 'N67106', nextSongSound}) =:= undefined) of
            true ->
            erlang:put({local, ?MODULE, 'N67106', nextSongSound}, 'NoSound':getInstance());
            false -> ok
        end,
        erlang:put({This, nextSongSound}, erlang:get({local, ?MODULE, 'N67106', nextSongSound})),
        erlang:put({This, leftVolume}, LeftVolume),
        erlang:put({This, rightVolume}, RightVolume),
        (erlang:get({This, '$class'})):reset(This).

reset(This) ->
        erlang:put({erlang:get({This, timeDelayHelper}), delay}, 0).

process(This) ->
        try
        case ((fun(Target_N67426) -> (erlang:get({Target_N67426, '$class'})):size(Target_N67426) end)(erlang:get({This, songList})) =:= 0) of
            true ->
            throw({'$return', ok});
            false -> ok
        end,
        case (fun(Target_N67464) -> (erlang:get({Target_N67464, '$class'})):isTime(Target_N67464, erlang:get({erlang:get({This, gameTickTimeDelayHelper}), startTime})) end)(erlang:get({This, timeDelayHelper})) of
            true ->
            (erlang:get({This, '$class'})):startNewSong(This),
            throw({'$return', ok});
            false -> ok
        end,
        case (fun(Target_N67534) -> (erlang:get({Target_N67534, '$class'})):isTime(Target_N67534, erlang:get({erlang:get({This, gameTickTimeDelayHelper}), startTime})) end)(erlang:get({This, timeDelayHelper2})) of
            true ->
            case (fun(Target_N67583) -> (erlang:get({Target_N67583, '$class'})):isServiceRunning(Target_N67583, 'Class':getName(erlang:get({This, musicServiceClass}))) end)(erlang:get({This, androidServicesUtil})) of
                true ->
                ok;
                false ->
                (erlang:get({This, '$class'})):startNewSong(This)
            end;
            false -> ok
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

show(This) ->
        erlang:put({local, ?MODULE, 'N67670', index}, (fun(Target_N68005) -> (erlang:get({Target_N68005, '$class'})):size(Target_N68005) end)(erlang:get({This, songList}))),
        (fun Loop() -> case (begin erlang:put({local, ?MODULE, 'N67670', index}, erlang:get({local, ?MODULE, 'N67670', index}) - 1), erlang:get({local, ?MODULE, 'N67670', index}) end >= 0) of true ->
            Sound = (fun(Target_N67707) -> (erlang:get({Target_N67707, '$class'})):get(Target_N67707, erlang:get({local, ?MODULE, 'N67670', index})) end)(erlang:get({This, songList})),
            Duration = trunc((erlang:get({Sound, '$class'})):getDuration(Sound)),
            'PreLogUtil':put((fun(Target_N67836) -> (erlang:get({Target_N67836, '$class'})):toString(Target_N67836) end)((fun(Target_N67843) -> (erlang:get({Target_N67843, '$class'})):appendlong(Target_N67843, Duration) end)((fun(Target_N67850) -> (erlang:get({Target_N67850, '$class'})):append(Target_N67850, erlang:get({This, 'FOR'})) end)((fun(Target_N67857) -> (erlang:get({Target_N67857, '$class'})):append(Target_N67857, (erlang:get({Sound, '$class'})):getResource(Sound)) end)((fun(Target_N67864) -> (erlang:get({Target_N67864, '$class'})):append(Target_N67864, erlang:get({This, 'PLAY'})) end)('StringMaker':new()))))), This, erlang:get({erlang:get({This, commonStrings}), 'PROCESS'})),
            Loop();
        false -> ok end end)().

startNewSong(This) ->
        try
            (fun(Target_N68073) -> (erlang:get({Target_N68073, '$class'})):stopService(Target_N68073, erlang:get({This, currentIntent})) end)((fun(Target_N68080) -> (erlang:get({Target_N68080, '$class'})):getContext(Target_N68080) end)(erlang:get({This, resourceUtil}))),
            case (erlang:get({This, nextSongSound}) =:= 'NoSound':getInstance()) of
                true ->
                erlang:put({This, currentSongSound}, (fun(Target_N68254) -> (erlang:get({Target_N68254, '$class'})):getRandom(Target_N68254, erlang:get({This, songList})) end)(erlang:get({This, basicArrayListUtil})));
                false ->
                erlang:put({This, currentSongSound}, erlang:get({This, nextSongSound})),
                erlang:put({This, nextSongSound}, 'NoSound':getInstance())
            end,
            Duration = trunc((fun(Target_N68322) -> (erlang:get({Target_N68322, '$class'})):getDuration(Target_N68322) end)(erlang:get({This, currentSongSound}))),
            'PreLogUtil':put((fun(Target_N68378) -> (erlang:get({Target_N68378, '$class'})):toString(Target_N68378) end)((fun(Target_N68385) -> (erlang:get({Target_N68385, '$class'})):appendlong(Target_N68385, Duration) end)((fun(Target_N68392) -> (erlang:get({Target_N68392, '$class'})):append(Target_N68392, erlang:get({This, 'FOR'})) end)((fun(Target_N68399) -> (erlang:get({Target_N68399, '$class'})):append(Target_N68399, (fun(Target_N68442) -> (erlang:get({Target_N68442, '$class'})):getResource(Target_N68442) end)(erlang:get({This, currentSongSound}))) end)((fun(Target_N68406) -> (erlang:get({Target_N68406, '$class'})):append(Target_N68406, erlang:get({This, 'PLAY'})) end)('StringMaker':new()))))), This, erlang:get({erlang:get({This, commonStrings}), 'PROCESS'})),
            erlang:put({erlang:get({This, timeDelayHelper}), delay}, Duration),
            (fun(Target_N68567) -> (erlang:get({Target_N68567, '$class'})):putExtra(Target_N68567, erlang:get({erlang:get({This, musicStrings}), 'SONG_EXTRA'}), (fun(Target_N68606) -> (erlang:get({Target_N68606, '$class'})):intValue(Target_N68606) end)((fun(Target_N68613) -> (erlang:get({Target_N68613, '$class'})):getResourceId(Target_N68613, (fun(Target_N68633) -> (erlang:get({Target_N68633, '$class'})):getResource(Target_N68633) end)(erlang:get({This, currentSongSound}))) end)(erlang:get({This, resourceUtil})))) end)(erlang:get({This, currentIntent})),
            (fun(Target_N68661) -> (erlang:get({Target_N68661, '$class'})):putExtra(Target_N68661, erlang:get({erlang:get({This, musicStrings}), 'LEFT_VOLUME'}), erlang:get({This, leftVolume})) end)(erlang:get({This, currentIntent})),
            (fun(Target_N68717) -> (erlang:get({Target_N68717, '$class'})):putExtra(Target_N68717, erlang:get({erlang:get({This, musicStrings}), 'RIGHT_VOLUME'}), erlang:get({This, rightVolume})) end)(erlang:get({This, currentIntent})),
            (fun(Target_N68773) -> (erlang:get({Target_N68773, '$class'})):startService(Target_N68773, erlang:get({This, currentIntent})) end)((fun(Target_N68780) -> (erlang:get({Target_N68780, '$class'})):getContext(Target_N68780) end)(erlang:get({This, resourceUtil})))
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            erlang:put({local, ?MODULE, 'N68054', resource}, erlang:get({'StringUtil':getInstance(), 'EMPTY_STRING'})),
            case (erlang:get({This, currentSongSound}) =/= undefined) of
                true ->
                erlang:put({local, ?MODULE, 'N68054', resource}, (fun(Target_N68924) -> (erlang:get({Target_N68924, '$class'})):getResource(Target_N68924) end)(erlang:get({This, currentSongSound})));
                false -> ok
            end,
            'PreLogUtil':putOE(allbinary_java:string_concat([erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION_LABEL'}), erlang:get({local, ?MODULE, 'N68054', resource})]), This, erlang:get({erlang:get({This, commonStrings}), 'PROCESS'}), E)
        end.

% throws Exception
stop(This) ->
        (fun(Target_N69083) -> (erlang:get({Target_N69083, '$class'})):stopService(Target_N69083, erlang:get({This, currentIntent})) end)((fun(Target_N69090) -> (erlang:get({Target_N69090, '$class'})):getContext(Target_N69090) end)(erlang:get({This, resourceUtil}))).

pause(Activity, MusicServiceClass) ->
        CommonStateStrings = 'CommonStateStrings':getInstance(),
        MusicPauseIntent = 'Intent':new(Activity, MusicServiceClass),
        (erlang:get({MusicPauseIntent, '$class'})):putExtra(MusicPauseIntent, erlang:get({CommonStateStrings, 'ON_START_COMMAND'}), 1),
        (erlang:get({Activity, '$class'})):startService(Activity, MusicPauseIntent).

resume(Activity, MusicServiceClass) ->
        case (fun(Target_N69442) -> (erlang:get({Target_N69442, '$class'})):isServiceRunning(Target_N69442, 'Class':getName(MusicServiceClass)) end)('AndroidServicesUtil':getInstance()) of
            true ->
            CommonStateStrings = 'CommonStateStrings':getInstance(),
            MusicResumeIntent = 'Intent':new(Activity, MusicServiceClass),
            (erlang:get({MusicResumeIntent, '$class'})):putExtra(MusicResumeIntent, erlang:get({CommonStateStrings, 'ON_START_COMMAND'}), 2),
            (erlang:get({Activity, '$class'})):startService(Activity, MusicResumeIntent);
            false -> ok
        end.

