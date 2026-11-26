%
% AllBinary Open License Version 1
% Copyright (c) 2011 AllBinary
% 
% By agreeing to this license you and any business entity you represent are
% legally bound to the AllBinary Open License Version 1 legal agreement.
% 
% You may obtain the AllBinary Open License Version 1 legal agreement from
% AllBinary or the root directory of AllBinary's AllBinary Platform repository.
% 
% Created By: Travis Berthelot
%  
% Generated Code Do Not Modify
% package org.allbinary.media.audio
% import android.media.MediaPlayer
% import org.allbinary.logic.communication.log.LogUtil

-module('MediaPlayerUtil').
-allbinary_package('org.allbinary.media.audio').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

static_init() ->
    erlang:put({?MODULE, instance}, 'MediaPlayerUtil':new()),
    ok.

init_fields(This) ->
    erlang:put({This, logUtil}, 'LogUtil':getInstance()),
    ok.

new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    init_fields(This).


getInstance() ->
        erlang:get(allbinary_java:static_key('MediaPlayerUtil', instance)).

% throws Exception
waitForMediaPlayer(This, MediaPlayer) ->
        MESSAGE = "Not Stopped Waiting",
        METHOD_NAME = "wait",
        erlang:put({local, ?MODULE, 'N65792', index}, 0),
        (fun Loop() -> case ((erlang:get({MediaPlayer, '$class'})):isPlaying(MediaPlayer) andalso (erlang:get({local, ?MODULE, 'N65792', index}) < 50)) of true ->
            (fun(Target_N65914) -> (erlang:get({Target_N65914, '$class'})):putF(Target_N65914, MESSAGE, This, METHOD_NAME) end)(erlang:get({This, logUtil})),
            timer:sleep(100),
            erlang:put({local, ?MODULE, 'N65792', index}, erlang:get({local, ?MODULE, 'N65792', index}) + 1),
            Loop();
        false -> ok end end)().

