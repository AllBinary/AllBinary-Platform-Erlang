% Generated Code Do Not Modify
% package org.allbinary.media.audio.music
% import android.app.Service
% import android.content.Intent
% import android.media.MediaPlayer
% import android.os.IBinder
% import org.allbinary.android.NullAndroidCanvas
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.string.CommonLabels
% import org.allbinary.string.CommonStateStrings
% import org.allbinary.string.CommonStrings
% import org.allbinary.thread.ARunnable
% import org.allbinary.media.audio.music.MusicStrings
% import org.allbinary.media.audio.music.BaseMusicService.MusicRunnable

-module('BaseMusicService').
-allbinary_package('org.allbinary.media.audio.music').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['Service']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('Service', Function, Arguments).

init_fields(This) ->
    erlang:put({This, logUtil}, 'LogUtil':getInstance()),
    erlang:put({This, commonStrings}, 'CommonStrings':getInstance()),
    erlang:put({This, commonStateStrings}, 'CommonStateStrings':getInstance()),
    erlang:put({This, 'ALREADY_PLAYING'}, "This is one song per music service"),
    erlang:put({This, 'WAITING_FOR_MUSIC_TO_END'}, "Waiting for music to end"),
    erlang:put({This, player}, erlang:get(allbinary_java:static_key('NullAndroidCanvas', 'NULL_MEDIA_PLAYER'))),
    erlang:put({This, songId}, (-1)),
    erlang:put({This, leftVolume}, (-1)),
    erlang:put({This, rightVolume}, (-1)),
    ok.

new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    'Service':'$init'(This),
    init_fields(This).


onBind(This, Intent) ->
        (fun(Target_N66270) -> (erlang:get({Target_N66270, '$class'})):putF(Target_N66270, erlang:get({erlang:get({This, commonStrings}), 'START'}), This, erlang:get({erlang:get({This, commonStateStrings}), 'BIND'})) end)(erlang:get({This, logUtil})),
        undefined.

onCreate(This) ->
        (fun(Target_N66420) -> (erlang:get({Target_N66420, '$class'})):putF(Target_N66420, erlang:get({erlang:get({This, commonStrings}), 'START'}), This, erlang:get({erlang:get({This, commonStateStrings}), 'CREATE'})) end)(erlang:get({This, logUtil})).

onDestroy(This) ->
        (fun(Target_N66527) -> (erlang:get({Target_N66527, '$class'})):putF(Target_N66527, erlang:get({erlang:get({This, commonStrings}), 'START'}), This, erlang:get({erlang:get({This, commonStateStrings}), 'DESTROY'})) end)(erlang:get({This, logUtil})),
        case (erlang:get({This, player}) =/= erlang:get(allbinary_java:static_key('NullAndroidCanvas', 'NULL_MEDIA_PLAYER'))) of
            true ->
            (fun(Target_N66638) -> (erlang:get({Target_N66638, '$class'})):putF(Target_N66638, erlang:get({erlang:get({This, commonStrings}), 'START'}), This, erlang:get({erlang:get({This, commonStateStrings}), 'PAUSE'})) end)(erlang:get({This, logUtil})),
            (fun(Target_N66705) -> (erlang:get({Target_N66705, '$class'})):stop(Target_N66705) end)(erlang:get({This, player})),
            (fun(Target_N66728) -> (erlang:get({Target_N66728, '$class'})):reset(Target_N66728) end)(erlang:get({This, player})),
            (fun(Target_N66751) -> (erlang:get({Target_N66751, '$class'})):release(Target_N66751) end)(erlang:get({This, player}));
            false -> ok
        end.

pause(This) ->
        case (erlang:get({This, player}) =/= erlang:get(allbinary_java:static_key('NullAndroidCanvas', 'NULL_MEDIA_PLAYER'))) of
            true ->
            (fun(Target_N66857) -> (erlang:get({Target_N66857, '$class'})):putF(Target_N66857, erlang:get({erlang:get({This, commonStrings}), 'START'}), This, erlang:get({erlang:get({This, commonStateStrings}), 'PAUSE'})) end)(erlang:get({This, logUtil})),
            (fun(Target_N66924) -> (erlang:get({Target_N66924, '$class'})):pause(Target_N66924) end)(erlang:get({This, player}));
            false -> ok
        end.

resume(This) ->
        case ((erlang:get({This, player}) =/= erlang:get(allbinary_java:static_key('NullAndroidCanvas', 'NULL_MEDIA_PLAYER'))) andalso (not (fun(Target_N67015) -> (erlang:get({Target_N67015, '$class'})):isPlaying(Target_N67015) end)(erlang:get({This, player})))) of
            true ->
            (fun(Target_N67044) -> (erlang:get({Target_N67044, '$class'})):putF(Target_N67044, erlang:get({erlang:get({This, commonStrings}), 'START'}), This, erlang:get({erlang:get({This, commonStateStrings}), 'RESUME'})) end)(erlang:get({This, logUtil})),
            (fun(Target_N67111) -> (erlang:get({Target_N67111, '$class'})):start(Target_N67111) end)(erlang:get({This, player}));
            false -> ok
        end.

start(This) ->
        erlang:put({This, player}, 'MediaPlayer':create(This, erlang:get({This, songId}))),
        (fun(Target_N67215) -> (erlang:get({Target_N67215, '$class'})):setVolume(Target_N67215, ((float(erlang:get({This, leftVolume}))) / 100.0), ((float(erlang:get({This, rightVolume}))) / 100.0)) end)(erlang:get({This, player})),
        (fun(Target_N67305) -> (erlang:get({Target_N67305, '$class'})):setLooping(Target_N67305, false) end)(erlang:get({This, player})),
        (fun(Target_N67335) -> (erlang:get({Target_N67335, '$class'})):start(Target_N67335) end)(erlang:get({This, player})).

onStart(This, Intent, Startid) when is_integer(Startid) ->
        (erlang:get({This, '$class'})):onStartCommandIntent(This, Intent),
        (fun(Target_N67413) -> (erlang:get({Target_N67413, '$class'})):putF(Target_N67413, erlang:get({erlang:get({This, commonStrings}), 'START'}), This, erlang:get({erlang:get({This, commonStateStrings}), 'START'})) end)(erlang:get({This, logUtil}));
onStart(This, Argument1, Argument2) ->
    'Service':onStart(This, Argument1, Argument2).

onStartCommand(This, Intent, Flags, StartId) when is_integer(Flags), is_integer(StartId) ->
        (erlang:get({This, '$class'})):onStartCommandIntent(This, Intent),
        erlang:get(allbinary_java:static_key('Service', 'START_STICKY'));
onStartCommand(This, Argument1, Argument2, Argument3) ->
    'Service':onStartCommand(This, Argument1, Argument2, Argument3).

onStartCommandIntent(This, Intent) ->
        try
        (fun(Target_N67717) -> (erlang:get({Target_N67717, '$class'})):putF(Target_N67717, erlang:get({erlang:get({This, commonStrings}), 'START'}), This, erlang:get({erlang:get({This, commonStateStrings}), 'ON_START_COMMAND'})) end)(erlang:get({This, logUtil})),
        MusicStrings = 'MusicStrings':getInstance(),
        case (Intent =/= undefined) of
            true ->
            Command = (erlang:get({Intent, '$class'})):getIntExtra(Intent, erlang:get({erlang:get({This, commonStateStrings}), 'ON_START_COMMAND'}), (-1)),
            (fun(Target_N67969) -> (erlang:get({Target_N67969, '$class'})):putF(Target_N67969, (erlang:get({'CommonLabels':getInstance(), 'COMMAND_LABEL'}) + Command), This, erlang:get({erlang:get({This, commonStateStrings}), 'ON_START_COMMAND'})) end)(erlang:get({This, logUtil})),
            case (Command =:= 1) of
                true ->
                (erlang:get({This, '$class'})):pause(This),
                throw({'$return', ok});
                false ->
                case (Command =:= 2) of
                true ->
                (erlang:get({This, '$class'})):resume(This),
                throw({'$return', ok});
                false ->
                erlang:put({This, songId}, (erlang:get({Intent, '$class'})):getIntExtra(Intent, erlang:get({MusicStrings, 'SONG_EXTRA'}), (-1))),
                erlang:put({This, leftVolume}, (erlang:get({Intent, '$class'})):getIntExtra(Intent, erlang:get({MusicStrings, 'LEFT_VOLUME'}), (-1))),
                erlang:put({This, rightVolume}, (erlang:get({Intent, '$class'})):getIntExtra(Intent, erlang:get({MusicStrings, 'RIGHT_VOLUME'}), (-1)))
            end
            end;
            false ->
            erlang:error({'RuntimeException', "Started service without intent"})
        end,
        case (erlang:get({This, songId}) =/= (-1)) of
            true ->
            erlang:garbage_collect(),
            case ((erlang:get({This, player}) =/= erlang:get(allbinary_java:static_key('NullAndroidCanvas', 'NULL_MEDIA_PLAYER'))) andalso (fun(Target_N68437) -> (erlang:get({Target_N68437, '$class'})):isPlaying(Target_N68437) end)(erlang:get({This, player}))) of
                true ->
                Player = erlang:get({This, player}),
                (fun(Target_N68510) -> (erlang:get({Target_N68510, '$class'})):putF(Target_N68510, erlang:get({This, 'ALREADY_PLAYING'}), This, erlang:get({erlang:get({This, commonStateStrings}), 'ON_START_COMMAND'})) end)(erlang:get({This, logUtil})),
                Runnable = 'MusicRunnable':new(This, Player, Intent),
                Thread = 'Thread':new(Runnable),
                (erlang:get({Thread, '$class'})):start(Thread),
                throw({'$return', ok});
                false -> ok
            end,
            (erlang:get({This, '$class'})):start(This);
            false -> ok
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

