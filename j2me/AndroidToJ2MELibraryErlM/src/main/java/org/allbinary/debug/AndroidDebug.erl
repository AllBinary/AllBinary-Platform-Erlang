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
% package org.allbinary.debug
% import android.os.Debug

-module('AndroidDebug').
-allbinary_package('org.allbinary.debug').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
% implements DebugInterface
-allbinary_implements(['DebugInterface']).

init_fields(This) ->
    erlang:put({This, startTime}, 'Long':'MAX_VALUE'()),
    erlang:put({This, running}, false),
    erlang:put({This, bufferSize}, ((32 * 1024) * 1024)),
    ok.

new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    init_fields(This).


start(This) ->
        (erlang:get({This, '$class'})):setStartTime(This, erlang:system_time(millisecond)),
        'Debug':startMethodTracing("trace", erlang:get({This, bufferSize})),
        (erlang:get({This, '$class'})):setRunning(This, true).

stop(This) ->
        erlang:put({This, startTime}, 'Long':'MAX_VALUE'()),
        'Debug':stopMethodTracing(),
        (erlang:get({This, '$class'})):setRunning(This, false).

getMaxTime(This) ->
        120000.

setStartTime(This, StartTime) when is_integer(StartTime) ->
        erlang:put({This, startTime}, StartTime).

getStartTime(This) ->
        erlang:get({This, startTime}).

setRunning(This, Running) when is_boolean(Running) ->
        erlang:put({This, running}, Running).

isRunning(This) ->
        erlang:get({This, running}).

