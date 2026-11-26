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
% import javax.microedition.lcdui.Canvas
% import org.allbinary.direction.Direction
% import org.allbinary.direction.DirectionFactory
% import org.allbinary.math.AngleIncrementInfo
% import org.allbinary.math.AngleInfo

-module('BasicDirectionAIHelper').
-allbinary_package('org.allbinary.game.ai.path').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

init_fields(This) ->
    allbinary_java:init_field(This, name, undefined),
    allbinary_java:init_field(This, angleInfo, undefined),
    ok.


new(Name, AngleInfo) when (is_list(Name) orelse Name =:= undefined) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Name, AngleInfo),
    This.

'$init'(This, Name, AngleInfo) when (is_list(Name) orelse Name =:= undefined) ->
    init_fields(This),
        erlang:put({This, name}, Name),
        erlang:put({This, angleInfo}, AngleInfo).

turnAI(This, Frame) when is_integer(Frame) ->
        erlang:put({local, ?MODULE, 'N65902', keyDirection}, (-1)),
        DirectionAngle = (fun(Target_N65960) -> (erlang:get({Target_N65960, '$class'})):getFrameAngle(Target_N65960, Frame) end)((fun(Target_N65967) -> (erlang:get({Target_N65967, '$class'})):getAngleIncrementInfo(Target_N65967) end)(erlang:get({This, angleInfo}))),
        Angle = (fun(Target_N66032) -> (erlang:get({Target_N66032, '$class'})):getAngle(Target_N66032) end)(erlang:get({This, angleInfo})),
        Degrees = erlang:abs((DirectionAngle - Angle)),
        case (Degrees < 180) of
            true ->
            case (Angle > DirectionAngle) of
                true ->
                erlang:put({local, ?MODULE, 'N65902', keyDirection}, erlang:get(allbinary_java:static_key('Canvas', 'LEFT')));
                false ->
                case (Angle < DirectionAngle) of
                true ->
                erlang:put({local, ?MODULE, 'N65902', keyDirection}, erlang:get(allbinary_java:static_key('Canvas', 'RIGHT')));
                false -> ok
            end
            end;
            false ->
            case (Angle > DirectionAngle) of
                true ->
                erlang:put({local, ?MODULE, 'N65902', keyDirection}, erlang:get(allbinary_java:static_key('Canvas', 'RIGHT')));
                false ->
                case (Angle < DirectionAngle) of
                true ->
                erlang:put({local, ?MODULE, 'N65902', keyDirection}, erlang:get(allbinary_java:static_key('Canvas', 'LEFT')));
                false -> ok
            end
            end
        end,
        erlang:get({local, ?MODULE, 'N65902', keyDirection}).

getAIKeyPressed(This, Frame) ->
        try
        Angle = trunc((fun(Target_N66507) -> (erlang:get({Target_N66507, '$class'})):getFrameAngle(Target_N66507, (erlang:get({Frame, '$class'})):intValue(Frame)) end)((fun(Target_N66514) -> (erlang:get({Target_N66514, '$class'})):getAngleIncrementInfo(Target_N66514) end)(erlang:get({This, angleInfo})))),
        case ((fun(Target_N66581) -> (erlang:get({Target_N66581, '$class'})):getAngle(Target_N66581) end)(erlang:get({This, angleInfo})) =/= Angle) of
            true ->
            throw({'$return', (erlang:get({This, '$class'})):turnAI(This, (erlang:get({Frame, '$class'})):intValue(Frame))});
            false ->
            throw({'$return', erlang:get(allbinary_java:static_key('Canvas', 'UP'))})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

getAIKeyPressedFromDirection(This, GeographicMapDirectionData) ->
        erlang:put({local, ?MODULE, 'N66731', keyDirection}, (-1)),
        AngleIncrementInfo = (fun(Target_N66789) -> (erlang:get({Target_N66789, '$class'})):getAngleIncrementInfo(Target_N66789) end)(erlang:get({This, angleInfo})),
        DirectionFactory = 'DirectionFactory':getInstance(),
        case (GeographicMapDirectionData =:= erlang:get({DirectionFactory, 'DOWN'})) of
            true ->
            erlang:put({local, ?MODULE, 'N66731', keyDirection}, (erlang:get({This, '$class'})):getAIKeyPressed(This, erlang:get({AngleIncrementInfo, 'DOWN_FRAME'})));
            false ->
            case (GeographicMapDirectionData =:= erlang:get({DirectionFactory, 'UP'})) of
            true ->
            erlang:put({local, ?MODULE, 'N66731', keyDirection}, (erlang:get({This, '$class'})):getAIKeyPressed(This, erlang:get({AngleIncrementInfo, 'UP_FRAME'})));
            false ->
            case (GeographicMapDirectionData =:= erlang:get({DirectionFactory, 'LEFT'})) of
            true ->
            erlang:put({local, ?MODULE, 'N66731', keyDirection}, (erlang:get({This, '$class'})):getAIKeyPressed(This, erlang:get({AngleIncrementInfo, 'LEFT_FRAME'})));
            false ->
            case (GeographicMapDirectionData =:= erlang:get({DirectionFactory, 'RIGHT'})) of
            true ->
            erlang:put({local, ?MODULE, 'N66731', keyDirection}, (erlang:get({This, '$class'})):getAIKeyPressed(This, erlang:get({AngleIncrementInfo, 'RIGHT_FRAME'})));
            false -> ok
        end
        end
        end
        end,
        erlang:get({local, ?MODULE, 'N66731', keyDirection}).

getAngleInfoP(This) ->
        erlang:get({This, angleInfo}).

getName(This) ->
        erlang:get({This, name}).

