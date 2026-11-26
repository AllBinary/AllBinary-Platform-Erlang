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
% package org.allbinary.game.ag.layer.hud.basic.time
% import org.allbinary.logic.math.PrimitiveLongSingleton
% import org.allbinary.logic.math.PrimitiveLongUtil
% import org.allbinary.time.GameTickTimeDelayHelper
% import org.allbinary.time.GameTickTimeDelayHelperFactory

-module('HudTimer').
-allbinary_package('org.allbinary.game.ag.layer.hud.basic.time').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

init_fields(This) ->
    erlang:put({This, startTime}, (-1)),
    allbinary_java:init_field(This, hundredthTime, 0),
    allbinary_java:init_field(This, maxTime, 0),
    allbinary_java:init_field(This, modifier, 0),
    erlang:put({This, hundrethsString}, erlang:get({'PrimitiveLongSingleton':getInstance(), 'ZERO'})),
    erlang:put({This, totalDigits}, 1),
    allbinary_java:init_field(This, primitiveLongUtil, undefined),
    erlang:put({This, 'MAX'}, array:from_list([$L, $O, $L])),
    erlang:put({This, gameTickTimeDelayHelper}, 'GameTickTimeDelayHelperFactory':getInstance()),
    ok.


new(MaxTime) when is_integer(MaxTime) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, MaxTime),
    This.

'$init'(This, MaxTime) when is_integer(MaxTime) ->
    init_fields(This),
        erlang:put({This, primitiveLongUtil}, 'PrimitiveLongUtil':createPowerOfTen(MaxTime)),
        erlang:put({This, maxTime}, MaxTime).

start(This) ->
        erlang:put({This, hundredthTime}, 0),
        erlang:put({This, startTime}, erlang:get({erlang:get({This, gameTickTimeDelayHelper}), startTime})).

get(This) ->
        erlang:get({This, hundredthTime}).

update(This) ->
        LastLowerTime = erlang:get({This, hundredthTime}),
        erlang:put({local, ?MODULE, 'N66303', currentTime}, ((((erlang:get({This, modifier}) + erlang:get({erlang:get({This, gameTickTimeDelayHelper}), startTime}))) - erlang:get({This, startTime})))),
        case (erlang:get({local, ?MODULE, 'N66303', currentTime}) < 0) of
            true ->
            erlang:put({local, ?MODULE, 'N66303', currentTime}, 0);
            false -> ok
        end,
        erlang:put({This, hundredthTime}, (erlang:get({local, ?MODULE, 'N66303', currentTime}) div 100)),
        case (erlang:get({This, hundredthTime}) >= erlang:get({This, maxTime})) of
            true ->
            case (erlang:get({This, startTime}) > 0) of
                true ->
                erlang:put({This, hundrethsString}, erlang:get({This, 'MAX'}));
                false -> ok
            end;
            false ->
            case (LastLowerTime =/= erlang:get({This, hundredthTime})) of
            true ->
            erlang:put({This, hundrethsString}, (fun(Target_N66593) -> (erlang:get({Target_N66593, '$class'})):getCharArray(Target_N66593, erlang:get({This, hundredthTime})) end)(erlang:get({This, primitiveLongUtil}))),
            erlang:put({This, totalDigits}, (fun(Target_N66658) -> (erlang:get({Target_N66658, '$class'})):getCurrentTotalDigits(Target_N66658) end)(erlang:get({This, primitiveLongUtil})));
            false -> ok
        end
        end.

reduce(This, Value) when is_integer(Value) ->
        erlang:put({This, modifier}, (erlang:get({This, modifier}) - Value)).

add(This, Value) when is_integer(Value) ->
        erlang:put({This, modifier}, (erlang:get({This, modifier}) + Value)).

getTimeChars(This) ->
        erlang:get({This, hundrethsString}).

getCurrentTotalDigits(This) ->
        erlang:get({This, totalDigits}).

