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
        (fun(Target_N66223) -> (erlang:get({Target_N66223, '$class'})):putF(Target_N66223, erlang:get({erlang:get({This, commonStrings}), 'START'}), This, erlang:get({erlang:get({This, commonStateStrings}), 'BIND'})) end)(erlang:get({This, logUtil})),
        undefined.

onCreate(This) ->
        (fun(Target_N66373) -> (erlang:get({Target_N66373, '$class'})):putF(Target_N66373, erlang:get({erlang:get({This, commonStrings}), 'START'}), This, erlang:get({erlang:get({This, commonStateStrings}), 'CREATE'})) end)(erlang:get({This, logUtil})).

onDestroy(This) ->
        (fun(Target_N66480) -> (erlang:get({Target_N66480, '$class'})):putF(Target_N66480, erlang:get({erlang:get({This, commonStrings}), 'START'}), This, erlang:get({erlang:get({This, commonStateStrings}), 'DESTROY'})) end)(erlang:get({This, logUtil})),
        case (erlang:get({This, player}) =/= erlang:get(allbinary_java:static_key('NullAndroidCanvas', 'NULL_MEDIA_PLAYER'))) of
            true ->
            (fun(Target_N66591) -> (erlang:get({Target_N66591, '$class'})):putF(Target_N66591, erlang:get({erlang:get({This, commonStrings}), 'START'}), This, erlang:get({erlang:get({This, commonStateStrings}), 'PAUSE'})) end)(erlang:get({This, logUtil})),
            (fun(Target_N66658) -> (erlang:get({Target_N66658, '$class'})):stop(Target_N66658) end)(erlang:get({This, player})),
            (fun(Target_N66681) -> (erlang:get({Target_N66681, '$class'})):reset(Target_N66681) end)(erlang:get({This, player})),
            (fun(Target_N66704) -> (erlang:get({Target_N66704, '$class'})):release(Target_N66704) end)(erlang:get({This, player}));
            false -> ok
        end.

pause(This) ->
        case (erlang:get({This, player}) =/= erlang:get(allbinary_java:static_key('NullAndroidCanvas', 'NULL_MEDIA_PLAYER'))) of
            true ->
            (fun(Target_N66810) -> (erlang:get({Target_N66810, '$class'})):putF(Target_N66810, erlang:get({erlang:get({This, commonStrings}), 'START'}), This, erlang:get({erlang:get({This, commonStateStrings}), 'PAUSE'})) end)(erlang:get({This, logUtil})),
            (fun(Target_N66877) -> (erlang:get({Target_N66877, '$class'})):pause(Target_N66877) end)(erlang:get({This, player}));
            false -> ok
        end.

resume(This) ->
        case ((erlang:get({This, player}) =/= erlang:get(allbinary_java:static_key('NullAndroidCanvas', 'NULL_MEDIA_PLAYER'))) andalso (not (fun(Target_N66968) -> (erlang:get({Target_N66968, '$class'})):isPlaying(Target_N66968) end)(erlang:get({This, player})))) of
            true ->
            (fun(Target_N66997) -> (erlang:get({Target_N66997, '$class'})):putF(Target_N66997, erlang:get({erlang:get({This, commonStrings}), 'START'}), This, erlang:get({erlang:get({This, commonStateStrings}), 'RESUME'})) end)(erlang:get({This, logUtil})),
            (fun(Target_N67064) -> (erlang:get({Target_N67064, '$class'})):start(Target_N67064) end)(erlang:get({This, player}));
            false -> ok
        end.

start(This) ->
        erlang:put({This, player}, 'MediaPlayer':create(This, erlang:get({This, songId}))),
        (fun(Target_N67168) -> (erlang:get({Target_N67168, '$class'})):setVolume(Target_N67168, ((float(erlang:get({This, leftVolume}))) / 100.0), ((float(erlang:get({This, rightVolume}))) / 100.0)) end)(erlang:get({This, player})),
        (fun(Target_N67258) -> (erlang:get({Target_N67258, '$class'})):setLooping(Target_N67258, false) end)(erlang:get({This, player})),
        (fun(Target_N67288) -> (erlang:get({Target_N67288, '$class'})):start(Target_N67288) end)(erlang:get({This, player})).

onStart(This, Intent, Startid) when is_integer(Startid) ->
        (erlang:get({This, '$class'})):onStartCommandIntent(This, Intent),
        (fun(Target_N67366) -> (erlang:get({Target_N67366, '$class'})):putF(Target_N67366, erlang:get({erlang:get({This, commonStrings}), 'START'}), This, erlang:get({erlang:get({This, commonStateStrings}), 'START'})) end)(erlang:get({This, logUtil}));
onStart(This, Argument1, Argument2) ->
    'Service':onStart(This, Argument1, Argument2).

onStartCommand(This, Intent, Flags, StartId) when is_integer(Flags), is_integer(StartId) ->
        (erlang:get({This, '$class'})):onStartCommandIntent(This, Intent),
        erlang:get(allbinary_java:static_key('Service', 'START_STICKY'));
onStartCommand(This, Argument1, Argument2, Argument3) ->
    'Service':onStartCommand(This, Argument1, Argument2, Argument3).

onStartCommandIntent(This, Intent) ->
        try
        (fun(Target_N67670) -> (erlang:get({Target_N67670, '$class'})):putF(Target_N67670, erlang:get({erlang:get({This, commonStrings}), 'START'}), This, erlang:get({erlang:get({This, commonStateStrings}), 'ON_START_COMMAND'})) end)(erlang:get({This, logUtil})),
        MusicStrings = 'MusicStrings':getInstance(),
        case (Intent =/= undefined) of
            true ->
            Command = (erlang:get({Intent, '$class'})):getIntExtra(Intent, erlang:get({erlang:get({This, commonStateStrings}), 'ON_START_COMMAND'}), (-1)),
            (fun(Target_N67922) -> (erlang:get({Target_N67922, '$class'})):putF(Target_N67922, (erlang:get({'CommonLabels':getInstance(), 'COMMAND_LABEL'}) + Command), This, erlang:get({erlang:get({This, commonStateStrings}), 'ON_START_COMMAND'})) end)(erlang:get({This, logUtil})),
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
            case ((erlang:get({This, player}) =/= erlang:get(allbinary_java:static_key('NullAndroidCanvas', 'NULL_MEDIA_PLAYER'))) andalso (fun(Target_N68390) -> (erlang:get({Target_N68390, '$class'})):isPlaying(Target_N68390) end)(erlang:get({This, player}))) of
                true ->
                Player = erlang:get({This, player}),
                (fun(Target_N68463) -> (erlang:get({Target_N68463, '$class'})):putF(Target_N68463, erlang:get({This, 'ALREADY_PLAYING'}), This, erlang:get({erlang:get({This, commonStateStrings}), 'ON_START_COMMAND'})) end)(erlang:get({This, logUtil})),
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
% Java nested class MusicRunnable: move it to its own module 'MusicRunnable'

