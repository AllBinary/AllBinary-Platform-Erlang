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
% package org.allbinary.math
% import jsinterop.annotations.JsType
% import org.allbinary.logic.math.SmallIntegerSingletonFactory
% import org.allbinary.logic.string.StringMaker
% import jsinterop.annotations.JsProperty
% import jsinterop.annotations.JsMethod
% import jsinterop.annotations.JsConstructor

-module('AngleIncrementInfo').
-allbinary_package('org.allbinary.math').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

static_init() ->
    erlang:put({?MODULE, 'INCREMENT'}, "Inc: "),
    ok.

init_fields(This) ->
    allbinary_java:init_field(This, angleIncrement, 0),
    allbinary_java:init_field(This, 'DOWN_FRAME', undefined),
    allbinary_java:init_field(This, 'UP_FRAME', undefined),
    allbinary_java:init_field(This, 'LEFT_FRAME', undefined),
    allbinary_java:init_field(This, 'RIGHT_FRAME', undefined),
    erlang:put({This, frameUtil}, 'FrameUtil':getInstance()),
    ok.


new(AngleIncrement) when is_integer(AngleIncrement) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, AngleIncrement),
    This.

'$init'(This, AngleIncrement) when is_integer(AngleIncrement) ->
    init_fields(This),
        erlang:put({This, angleIncrement}, AngleIncrement),
        AngleFactory = 'AngleFactory':getInstance(),
        SmallIntegerSingletonFactory = 'SmallIntegerSingletonFactory':getInstance(),
        erlang:put({This, 'DOWN_FRAME'}, (erlang:get({SmallIntegerSingletonFactory, '$class'})):getAt(SmallIntegerSingletonFactory, allbinary_java:divide((fun(Target_N66107) -> (erlang:get({Target_N66107, '$class'})):getValue(Target_N66107) end)(erlang:get({AngleFactory, 'DOWN'})), erlang:get({This, angleIncrement})))),
        erlang:put({This, 'UP_FRAME'}, (erlang:get({SmallIntegerSingletonFactory, '$class'})):getAt(SmallIntegerSingletonFactory, trunc((fun(Target_N66185) -> (erlang:get({Target_N66185, '$class'})):getValue(Target_N66185) end)(erlang:get({AngleFactory, 'UP'}))))),
        erlang:put({This, 'LEFT_FRAME'}, (erlang:get({SmallIntegerSingletonFactory, '$class'})):getAt(SmallIntegerSingletonFactory, allbinary_java:divide((fun(Target_N66257) -> (erlang:get({Target_N66257, '$class'})):getValue(Target_N66257) end)(erlang:get({AngleFactory, 'LEFT'})), erlang:get({This, angleIncrement})))),
        erlang:put({This, 'RIGHT_FRAME'}, (erlang:get({SmallIntegerSingletonFactory, '$class'})):getAt(SmallIntegerSingletonFactory, allbinary_java:divide((fun(Target_N66336) -> (erlang:get({Target_N66336, '$class'})):getValue(Target_N66336) end)(erlang:get({AngleFactory, 'RIGHT'})), erlang:get({This, angleIncrement})))).

getFrameAngle(This, Frame) when is_integer(Frame) ->
        (fun(Target_N66482) -> (erlang:get({Target_N66482, '$class'})):getFrameAngle(Target_N66482, Frame, erlang:get({This, angleIncrement})) end)(erlang:get({This, frameUtil})).

getAngleIncrement(This) ->
        erlang:get({This, angleIncrement}).

toString(This) ->
        (fun(Target_N66686) -> (erlang:get({Target_N66686, '$class'})):toString(Target_N66686) end)((fun(Target_N66693) -> (erlang:get({Target_N66693, '$class'})):appendshort(Target_N66693, erlang:get({This, angleIncrement})) end)((fun(Target_N66700) -> (erlang:get({Target_N66700, '$class'})):append(Target_N66700, erlang:get(allbinary_java:static_key('AngleIncrementInfo', 'INCREMENT'))) end)('StringMaker':new()))).

getClosestGeneralDirection(This, Angle) when is_integer(Angle) ->
        erlang:put({local, ?MODULE, 'N66789', closestDirection}, (fun(Target_N66808) -> (erlang:get({Target_N66808, '$class'})):getAt(Target_N66808, 360) end)('SmallIntegerSingletonFactory':getInstance())),
        case (((fun(Target_N66866) -> (erlang:get({Target_N66866, '$class'})):intValue(Target_N66866) end)(erlang:get({This, 'UP_FRAME'})) - Angle) < ((fun(Target_N66898) -> (erlang:get({Target_N66898, '$class'})):intValue(Target_N66898) end)(erlang:get({local, ?MODULE, 'N66789', closestDirection})) - Angle)) of
            true ->
            erlang:put({local, ?MODULE, 'N66789', closestDirection}, erlang:get({This, 'UP_FRAME'}));
            false -> ok
        end,
        case (((fun(Target_N66971) -> (erlang:get({Target_N66971, '$class'})):intValue(Target_N66971) end)(erlang:get({This, 'DOWN_FRAME'})) - Angle) < ((fun(Target_N67003) -> (erlang:get({Target_N67003, '$class'})):intValue(Target_N67003) end)(erlang:get({local, ?MODULE, 'N66789', closestDirection})) - Angle)) of
            true ->
            erlang:put({local, ?MODULE, 'N66789', closestDirection}, erlang:get({This, 'DOWN_FRAME'}));
            false -> ok
        end,
        case (((fun(Target_N67076) -> (erlang:get({Target_N67076, '$class'})):intValue(Target_N67076) end)(erlang:get({This, 'LEFT_FRAME'})) - Angle) < ((fun(Target_N67108) -> (erlang:get({Target_N67108, '$class'})):intValue(Target_N67108) end)(erlang:get({local, ?MODULE, 'N66789', closestDirection})) - Angle)) of
            true ->
            erlang:put({local, ?MODULE, 'N66789', closestDirection}, erlang:get({This, 'LEFT_FRAME'}));
            false -> ok
        end,
        case (((fun(Target_N67181) -> (erlang:get({Target_N67181, '$class'})):intValue(Target_N67181) end)(erlang:get({This, 'RIGHT_FRAME'})) - Angle) < ((fun(Target_N67213) -> (erlang:get({Target_N67213, '$class'})):intValue(Target_N67213) end)(erlang:get({local, ?MODULE, 'N66789', closestDirection})) - Angle)) of
            true ->
            erlang:put({local, ?MODULE, 'N66789', closestDirection}, erlang:get({This, 'RIGHT_FRAME'}));
            false -> ok
        end,
        (fun(Target_N67278) -> (erlang:get({Target_N67278, '$class'})):intValue(Target_N67278) end)(erlang:get({local, ?MODULE, 'N66789', closestDirection})).

