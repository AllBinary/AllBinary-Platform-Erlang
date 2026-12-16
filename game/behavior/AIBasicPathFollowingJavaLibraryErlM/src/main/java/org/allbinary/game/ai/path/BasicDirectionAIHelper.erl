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
% package org.allbinary.game.ai.path
% import javax.microedition.lcdui.MidpCanvas
% import org.allbinary.direction.Direction
% import org.allbinary.direction.DirectionFactory
% import org.allbinary.math.AngleIncrementInfo
% import org.allbinary.math.AngleInfo

-module('BasicDirectionAIHelper').
-allbinary_package('org.allbinary.game.ai.path').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

init_fields(This) ->
    allbinary_java:init_field(This, 'name_pBasicDirectionAIHelper', undefined),
    allbinary_java:init_field(This, 'angleInfo_pBasicDirectionAIHelper', undefined),
    ok.


new(Name, AngleInfo) when (is_list(Name) orelse Name =:= undefined) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Name, AngleInfo),
    This.

'$init'(This, Name, AngleInfo) when (is_list(Name) orelse Name =:= undefined) ->
    init_fields(This),
        erlang:put({This, 'name_pBasicDirectionAIHelper'}, Name),
        erlang:put({This, 'angleInfo_pBasicDirectionAIHelper'}, AngleInfo).

turnAI(This, Frame) when is_integer(Frame) ->
        erlang:put({local, ?MODULE, 'N65903', keyDirection}, (-1)),
        DirectionAngle = (fun(Target_N65961) -> (erlang:get({Target_N65961, '$class'})):getFrameAngle(Target_N65961, Frame) end)((fun(Target_N65968) -> (erlang:get({Target_N65968, '$class'})):getAngleIncrementInfo(Target_N65968) end)(erlang:get({This, 'angleInfo_pBasicDirectionAIHelper'}))),
        Angle = (fun(Target_N66033) -> (erlang:get({Target_N66033, '$class'})):getAngle(Target_N66033) end)(erlang:get({This, 'angleInfo_pBasicDirectionAIHelper'})),
        Degrees = erlang:abs((DirectionAngle - Angle)),
        case (Degrees < 180) of
            true ->
            case (Angle > DirectionAngle) of
                true ->
                erlang:put({local, ?MODULE, 'N65903', keyDirection}, erlang:get(allbinary_java:static_key('MidpCanvas', 'LEFT')));
                false ->
                case (Angle < DirectionAngle) of
                true ->
                erlang:put({local, ?MODULE, 'N65903', keyDirection}, erlang:get(allbinary_java:static_key('MidpCanvas', 'RIGHT')));
                false -> ok
            end
            end;
            false ->
            case (Angle > DirectionAngle) of
                true ->
                erlang:put({local, ?MODULE, 'N65903', keyDirection}, erlang:get(allbinary_java:static_key('MidpCanvas', 'RIGHT')));
                false ->
                case (Angle < DirectionAngle) of
                true ->
                erlang:put({local, ?MODULE, 'N65903', keyDirection}, erlang:get(allbinary_java:static_key('MidpCanvas', 'LEFT')));
                false -> ok
            end
            end
        end,
        erlang:get({local, ?MODULE, 'N65903', keyDirection}).

getAIKeyPressed(This, Frame) ->
        try
        Angle = trunc((fun(Target_N66512) -> (erlang:get({Target_N66512, '$class'})):getFrameAngle(Target_N66512, (erlang:get({Frame, '$class'})):intValue(Frame)) end)((fun(Target_N66519) -> (erlang:get({Target_N66519, '$class'})):getAngleIncrementInfo(Target_N66519) end)(erlang:get({This, 'angleInfo_pBasicDirectionAIHelper'})))),
        case ((fun(Target_N66586) -> (erlang:get({Target_N66586, '$class'})):getAngle(Target_N66586) end)(erlang:get({This, 'angleInfo_pBasicDirectionAIHelper'})) =/= Angle) of
            true ->
            throw({'$return', (erlang:get({This, '$class'})):turnAI(This, (erlang:get({Frame, '$class'})):intValue(Frame))});
            false ->
            throw({'$return', erlang:get(allbinary_java:static_key('MidpCanvas', 'UP'))})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

getAIKeyPressedFromDirection(This, GeographicMapDirectionData) ->
        erlang:put({local, ?MODULE, 'N66737', keyDirection}, (-1)),
        AngleIncrementInfo = (fun(Target_N66795) -> (erlang:get({Target_N66795, '$class'})):getAngleIncrementInfo(Target_N66795) end)(erlang:get({This, 'angleInfo_pBasicDirectionAIHelper'})),
        DirectionFactory = 'DirectionFactory':getInstance(),
        case (GeographicMapDirectionData =:= erlang:get({DirectionFactory, 'DOWN'})) of
            true ->
            erlang:put({local, ?MODULE, 'N66737', keyDirection}, (erlang:get({This, '$class'})):getAIKeyPressed(This, erlang:get({AngleIncrementInfo, 'DOWN_FRAME'})));
            false ->
            case (GeographicMapDirectionData =:= erlang:get({DirectionFactory, 'UP'})) of
            true ->
            erlang:put({local, ?MODULE, 'N66737', keyDirection}, (erlang:get({This, '$class'})):getAIKeyPressed(This, erlang:get({AngleIncrementInfo, 'UP_FRAME'})));
            false ->
            case (GeographicMapDirectionData =:= erlang:get({DirectionFactory, 'LEFT'})) of
            true ->
            erlang:put({local, ?MODULE, 'N66737', keyDirection}, (erlang:get({This, '$class'})):getAIKeyPressed(This, erlang:get({AngleIncrementInfo, 'LEFT_FRAME'})));
            false ->
            case (GeographicMapDirectionData =:= erlang:get({DirectionFactory, 'RIGHT'})) of
            true ->
            erlang:put({local, ?MODULE, 'N66737', keyDirection}, (erlang:get({This, '$class'})):getAIKeyPressed(This, erlang:get({AngleIncrementInfo, 'RIGHT_FRAME'})));
            false -> ok
        end
        end
        end
        end,
        erlang:get({local, ?MODULE, 'N66737', keyDirection}).

getAngleInfoP(This) ->
        erlang:get({This, 'angleInfo_pBasicDirectionAIHelper'}).

getName(This) ->
        erlang:get({This, 'name_pBasicDirectionAIHelper'}).

