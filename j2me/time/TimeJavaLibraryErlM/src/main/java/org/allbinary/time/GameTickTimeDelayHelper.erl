% 
% AllBinary Open License Version 1 
% Copyright (c) 2022 AllBinary 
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
% package org.allbinary.time

-module('GameTickTimeDelayHelper').
-allbinary_package('org.allbinary.time').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

init_fields(This) ->
    allbinary_java:init_field(This, timeDelta, 0),
    allbinary_java:init_field(This, startTime, 0),
    allbinary_java:init_field(This, lastStartTime, 0),
    ok.


new(StartTime) when is_integer(StartTime) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, StartTime),
    This.

'$init'(This, StartTime) when is_integer(StartTime) ->
    init_fields(This),
        erlang:put({This, startTime}, StartTime),
        erlang:put({This, lastStartTime}, 0).

setStartTime(This) ->
        erlang:put({This, startTime}, erlang:system_time(millisecond)),
        erlang:get({This, startTime}).

loop(This) ->
        case (erlang:get({This, lastStartTime}) =:= 'Long':'MIN_VALUE'()) of
            true ->
            erlang:put({This, timeDelta}, 0);
            false ->
            erlang:put({This, timeDelta}, (erlang:system_time(millisecond) - erlang:get({This, lastStartTime})))
        end.

getTimeFromStart(This) ->
        (erlang:get({This, startTime}) - erlang:get({This, lastStartTime})).

