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
% package org.allbinary.time
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.logic.string.StringUtil
% import org.allbinary.string.CommonLabels

-module('TimeDelayHelper').
-allbinary_package('org.allbinary.time').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

init_fields(This) ->
    erlang:put({This, startTime}, (-1)),
    erlang:put({This, elapsedTimeAtPause}, 'Long':'MIN_VALUE'()),
    allbinary_java:init_field(This, delay, 0),
    ok.


new(Delay) when is_integer(Delay) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Delay),
    This.

'$init'(This, Delay) when is_integer(Delay) ->
    init_fields(This),
        erlang:put({This, delay}, Delay),
        (erlang:get({This, '$class'})):setStartTimeTNT(This).

isTimeTNT(This) ->
        try
        CurrentTime = erlang:system_time(millisecond),
        case ((CurrentTime - erlang:get({This, startTime})) > erlang:get({This, delay})) of
            true ->
            erlang:put({This, startTime}, CurrentTime),
            throw({'$return', true});
            false -> ok
        end,
        false
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

isTimeSinceTNT(This, Delay) when is_integer(Delay) ->
        try
        CurrentTime = erlang:system_time(millisecond),
        case ((CurrentTime - erlang:get({This, startTime})) > Delay) of
            true ->
            erlang:put({This, startTime}, CurrentTime),
            throw({'$return', true});
            false -> ok
        end,
        false
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

isTime(This, CurrentTime) when is_integer(CurrentTime) ->
        try
        case ((CurrentTime - erlang:get({This, startTime})) > erlang:get({This, delay})) of
            true ->
            erlang:put({This, startTime}, CurrentTime),
            throw({'$return', true});
            false -> ok
        end,
        false
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

isTimeWithoutReset(This, CurrentTime) when is_integer(CurrentTime) ->
        try
        case ((CurrentTime - erlang:get({This, startTime})) > erlang:get({This, delay})) of
            true ->
            throw({'$return', true});
            false -> ok
        end,
        false
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

isTimeSince(This, Delay, CurrentTime) when is_integer(Delay), is_integer(CurrentTime) ->
        try
        case ((CurrentTime - erlang:get({This, startTime})) > erlang:get({This, delay})) of
            true ->
            erlang:put({This, startTime}, CurrentTime),
            throw({'$return', true});
            false -> ok
        end,
        false
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

getElapsedTNT(This) ->
        (erlang:system_time(millisecond) - erlang:get({This, startTime})).

getElapsed(This, CurrentTime) when is_integer(CurrentTime) ->
        (CurrentTime - erlang:get({This, startTime})).

isElapsed(This, CurrentTime, Time) when is_integer(CurrentTime), is_integer(Time) ->
        try
        case ((erlang:get({This, '$class'})):getElapsed(This, CurrentTime) > Time) of
            true ->
            throw({'$return', true});
            false ->
            throw({'$return', false})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

isElapsedTNT(This, Time) when is_integer(Time) ->
        try
        case ((erlang:get({This, '$class'})):getElapsedTNT(This) > Time) of
            true ->
            throw({'$return', true});
            false ->
            throw({'$return', false})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

setStartTime(This, StartTime) when is_integer(StartTime) ->
        erlang:put({This, startTime}, StartTime).

getStartTime(This) ->
        erlang:get({This, startTime}).

setStartTimeTNT(This) ->
        erlang:put({This, startTime}, erlang:system_time(millisecond)).

pause(This) ->
        erlang:put({This, elapsedTimeAtPause}, (erlang:get({This, '$class'})):getElapsedTNT(This)),
        erlang:put({This, startTime}, 'Long':'MAX_VALUE'()).

resume(This) ->
        try
        case (erlang:get({This, elapsedTimeAtPause}) =/= 'Long':'MIN_VALUE'()) of
            true ->
            erlang:put({This, startTime}, (erlang:system_time(millisecond) + erlang:get({This, elapsedTimeAtPause}))),
            erlang:put({This, elapsedTimeAtPause}, 'Long':'MIN_VALUE'()),
            (erlang:get({This, '$class'})):setStartTimeTNT(This),
            throw({'$return', true});
            false -> ok
        end,
        false
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

toStringAt(This, CurrentTime) when is_integer(CurrentTime) ->
        try
        Elapsed = (erlang:get({This, '$class'})):getElapsed(This, CurrentTime),
        case (Elapsed > 0) of
            true ->
            CommonLabels = 'CommonLabels':getInstance(),
            ElapsedAsString = allbinary_java:to_string(Elapsed),
            throw({'$return', (fun(Target_N67617) -> (erlang:get({Target_N67617, '$class'})):toString(Target_N67617) end)((fun(Target_N67624) -> (erlang:get({Target_N67624, '$class'})):append(Target_N67624, ElapsedAsString) end)((fun(Target_N67631) -> (erlang:get({Target_N67631, '$class'})):append(Target_N67631, erlang:get({CommonLabels, 'ELAPSED'})) end)((fun(Target_N67638) -> (erlang:get({Target_N67638, '$class'})):appendlong(Target_N67638, CurrentTime) end)((fun(Target_N67645) -> (erlang:get({Target_N67645, '$class'})):append(Target_N67645, erlang:get({CommonLabels, 'CURRENT'})) end)((fun(Target_N67652) -> (erlang:get({Target_N67652, '$class'})):appendlong(Target_N67652, erlang:get({This, startTime})) end)((fun(Target_N67659) -> (erlang:get({Target_N67659, '$class'})):append(Target_N67659, erlang:get({CommonLabels, 'START'})) end)('StringMaker':new())))))))});
            false ->
            throw({'$return', erlang:get({'StringUtil':getInstance(), 'EMPTY_STRING'})})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

toString(This) ->
        try
        CurrentTime = erlang:system_time(millisecond),
        Elapsed = (erlang:get({This, '$class'})):getElapsed(This, CurrentTime),
        case (Elapsed > 0) of
            true ->
            CommonLabels = 'CommonLabels':getInstance(),
            ElapsedAsString = allbinary_java:to_string(Elapsed),
            throw({'$return', (fun(Target_N68086) -> (erlang:get({Target_N68086, '$class'})):toString(Target_N68086) end)((fun(Target_N68093) -> (erlang:get({Target_N68093, '$class'})):append(Target_N68093, ElapsedAsString) end)((fun(Target_N68100) -> (erlang:get({Target_N68100, '$class'})):append(Target_N68100, erlang:get({CommonLabels, 'ELAPSED'})) end)((fun(Target_N68107) -> (erlang:get({Target_N68107, '$class'})):appendlong(Target_N68107, CurrentTime) end)((fun(Target_N68114) -> (erlang:get({Target_N68114, '$class'})):append(Target_N68114, erlang:get({CommonLabels, 'CURRENT'})) end)((fun(Target_N68121) -> (erlang:get({Target_N68121, '$class'})):appendlong(Target_N68121, erlang:get({This, startTime})) end)((fun(Target_N68128) -> (erlang:get({Target_N68128, '$class'})):append(Target_N68128, erlang:get({CommonLabels, 'START'})) end)('StringMaker':new())))))))});
            false ->
            throw({'$return', erlang:get({'StringUtil':getInstance(), 'EMPTY_STRING'})})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

