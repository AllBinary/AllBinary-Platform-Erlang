% Generated Code Do Not Modify
% package org.allbinary.media.audio.music.BaseMusicService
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
% import org.allbinary.media.audio.music.BaseMusicService

-module('MusicRunnable').
-allbinary_package('org.allbinary.media.audio.music.BaseMusicService').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['ARunnable']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('ARunnable', Function, Arguments).

init_fields(This) ->
    allbinary_java:init_field(This, baseMusicService, undefined),
    allbinary_java:init_field(This, player, undefined),
    allbinary_java:init_field(This, intent, undefined),
    ok.


new(BaseMusicService, Player, Intent) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, BaseMusicService, Player, Intent),
    This.

'$init'(This, BaseMusicService, Player, Intent) ->
    'ARunnable':'$init'(This),
    init_fields(This),
        erlang:put({This, baseMusicService}, BaseMusicService),
        erlang:put({This, player}, Player),
        erlang:put({This, intent}, Intent).

run(This) ->
        LogUtil = 'LogUtil':getInstance(),
        CommonStrings = 'CommonStrings':getInstance(),
        CommonStateStrings = 'CommonStateStrings':getInstance(),
        try
            (fun Loop() -> case (fun(Target_N66395) -> (erlang:get({Target_N66395, '$class'})):isPlaying(Target_N66395) end)(erlang:get({This, player})) of true ->
                (erlang:get({LogUtil, '$class'})):putF(LogUtil, erlang:get({erlang:get({This, baseMusicService}), 'WAITING_FOR_MUSIC_TO_END'}), This, erlang:get({CommonStateStrings, 'ON_START_COMMAND'})),
                timer:sleep(1200),
                Loop();
            false -> ok end end)(),
            (fun(Target_N66418) -> (erlang:get({Target_N66418, '$class'})):onStartCommandIntent(Target_N66418, erlang:get({This, intent})) end)(erlang:get({This, baseMusicService}))
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            (erlang:get({LogUtil, '$class'})):put(LogUtil, erlang:get({CommonStrings, 'EXCEPTION'}), This, erlang:get({CommonStateStrings, 'ON_START_COMMAND'}), E)
        end.

