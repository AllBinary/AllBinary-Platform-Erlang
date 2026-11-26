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
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.string.CommonPhoneStrings
% import org.allbinary.string.CommonSeps
% import org.allbinary.string.CommonStrings
% import jsinterop.annotations.JsMethod
% import jsinterop.annotations.JsConstructor
% import jsinterop.annotations.JsProperty

-module('AngleFactory').
-allbinary_package('org.allbinary.math').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

static_init() ->
    erlang:put({?MODULE, instance}, 'AngleFactory':new()),
    ok.

init_fields(This) ->
    erlang:put({This, logUtil}, 'LogUtil':getInstance()),
    erlang:put({This, 'TOTAL_ANGLE'}, 360),
    erlang:put({This, 'QUARTER_TOTAL_ANGLE'}, 90),
    erlang:put({This, angleArray}, array:new(erlang:get({This, 'TOTAL_ANGLE'}), {default, undefined})),
    erlang:put({This, 'NEGATIVE_ONE'}, (-1)),
    erlang:put({This, 'NOT_ANGLE'}, 'NamedAngle':new(erlang:get({This, 'NEGATIVE_ONE'}), erlang:get({'CommonStrings':getInstance(), 'EMPTY'}))),
    allbinary_java:init_field(This, 'DOWN', undefined),
    allbinary_java:init_field(This, 'UP', undefined),
    allbinary_java:init_field(This, 'LEFT', undefined),
    allbinary_java:init_field(This, 'RIGHT', undefined),
    erlang:put({This, frameUtil}, 'FrameUtil':getInstance()),
    ok.


getInstance() ->
        erlang:get(allbinary_java:static_key('AngleFactory', instance)).

new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    init_fields(This),
        CommonPhoneStrings = 'CommonPhoneStrings':getInstance(),
        Total = array:size(erlang:get({This, angleArray})),
        erlang:put({This, 'UP'}, 'NamedAngle':new(0, erlang:get({CommonPhoneStrings, 'UP'}))),
        erlang:put({This, angleArray}, array:set(0, erlang:get({This, 'UP'}), erlang:get({This, angleArray}))),
        lists:foreach(fun(Index) ->
            erlang:put({This, angleArray}, array:set(Index, 'Angle':new(Index), erlang:get({This, angleArray})))
        end, lists:seq(1, 90 - 1)),
        erlang:put({This, 'RIGHT'}, 'NamedAngle':new(90, erlang:get({CommonPhoneStrings, 'RIGHT'}))),
        erlang:put({This, angleArray}, array:set(90, erlang:get({This, 'RIGHT'}), erlang:get({This, angleArray}))),
        lists:foreach(fun(Index) ->
            erlang:put({This, angleArray}, array:set(Index, 'Angle':new(Index), erlang:get({This, angleArray})))
        end, lists:seq(91, 180 - 1)),
        erlang:put({This, 'DOWN'}, 'NamedAngle':new(180, erlang:get({CommonPhoneStrings, 'DOWN'}))),
        erlang:put({This, angleArray}, array:set(180, erlang:get({This, 'DOWN'}), erlang:get({This, angleArray}))),
        lists:foreach(fun(Index) ->
            erlang:put({This, angleArray}, array:set(Index, 'Angle':new(Index), erlang:get({This, angleArray})))
        end, lists:seq(181, 270 - 1)),
        erlang:put({This, 'LEFT'}, 'NamedAngle':new(270, erlang:get({CommonPhoneStrings, 'LEFT'}))),
        erlang:put({This, angleArray}, array:set(270, erlang:get({This, 'LEFT'}), erlang:get({This, angleArray}))),
        lists:foreach(fun(Index) ->
            erlang:put({This, angleArray}, array:set(Index, 'Angle':new(Index), erlang:get({This, angleArray})))
        end, lists:seq(271, Total - 1)).

getAt(This, Index) when is_integer(Index) ->
        AdjustedIndex = trunc((fun(Target_N67618) -> (erlang:get({Target_N67618, '$class'})):adjustAngleToFrameAngle(Target_N67618, Index) end)(erlang:get({This, frameUtil}))),
        array:get(AdjustedIndex, erlang:get({This, angleArray})).

getClosestDirection(This, Angle) when is_integer(Angle) ->
        try
        case ((((Angle >= 315) andalso (Angle < 360))) orelse (((Angle >= 0) andalso (Angle < 45)))) of
            true ->
            throw({'$return', erlang:get({This, 'UP'})});
            false ->
            case ((Angle >= 45) andalso (Angle < 135)) of
            true ->
            throw({'$return', erlang:get({This, 'RIGHT'})});
            false ->
            case ((Angle >= 135) andalso (Angle < 225)) of
            true ->
            throw({'$return', erlang:get({This, 'DOWN'})});
            false ->
            case ((Angle >= 225) andalso (Angle < 315)) of
            true ->
            throw({'$return', erlang:get({This, 'LEFT'})});
            false -> ok
        end
        end
        end
        end,
        erlang:error({'RuntimeException'})
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

getGeneralDirection(This) ->
        erlang:get({This, 'NOT_ANGLE'}).

main(Args) when (is_tuple(Args) orelse Args =:= undefined) ->
        StringMaker = 'StringMaker':new(),
        AngleFactory = 'AngleFactory':getInstance(),
        lists:foreach(fun(Index) ->
            (fun(Target_N68304) -> (erlang:get({Target_N68304, '$class'})):append(Target_N68304, erlang:get({'CommonSeps':getInstance(), 'NEW_LINE'})) end)((fun(Target_N68311) -> (erlang:get({Target_N68311, '$class'})):appendshort(Target_N68311, trunc((fun(Target_N68382) -> (erlang:get({Target_N68382, '$class'})):getValue(Target_N68382) end)((erlang:get({AngleFactory, '$class'})):getClosestDirection(AngleFactory, Index)))) end)((fun(Target_N68318) -> (erlang:get({Target_N68318, '$class'})):append(Target_N68318, erlang:get({'CommonSeps':getInstance(), 'FORWARD_SLASH'})) end)((erlang:get({StringMaker, '$class'})):appendint(StringMaker, Index))))
        end, lists:seq(0, 360 - 1)),
        (fun(Target_N68517) -> (erlang:get({Target_N68517, '$class'})):putF(Target_N68517, (erlang:get({StringMaker, '$class'})):toString(StringMaker), "main", "main") end)('LogUtil':getInstance()).

