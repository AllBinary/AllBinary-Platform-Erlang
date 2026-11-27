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
% package org.allbinary.game.ag.ai.tactical
% import javax.microedition.lcdui.MidpCanvas
% import org.allbinary.game.ai.BasicAI
% import org.allbinary.game.input.GameInput
% import org.allbinary.graphics.displayable.DisplayInfoSingleton
% import org.allbinary.layer.AllBinaryLayer
% import org.allbinary.layer.AllBinaryLayerManager

-module('LurchAI').
-allbinary_package('org.allbinary.game.ag.ai.tactical').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['BasicAI']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('BasicAI', Function, Arguments).

init_fields(This) ->
    erlang:put({This, currentRelativeAngle}, 0),
    allbinary_java:init_field(This, currentSpeed, 0),
    ok.


new(OwnerLayerInterface, GameInput) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, OwnerLayerInterface, GameInput),
    This.

'$init'(This, OwnerLayerInterface, GameInput) ->
        'BasicAI':'$init'(This, OwnerLayerInterface, GameInput),
        init_fields(This).

% throws Exception
processAI(This, AllBinaryLayerManager) ->
        case (erlang:get({This, currentSpeed}) =:= (-1)) of
            true ->
            erlang:put({This, currentSpeed}, 5);
            false ->
            erlang:put({This, currentSpeed}, (-1))
        end,
        OwnerLayerInterface = (erlang:get({This, '$class'})):getOwnerLayerInterface(This),
        erlang:put({local, ?MODULE, 'N65909', x}, (erlang:get({OwnerLayerInterface, '$class'})):getXP(OwnerLayerInterface)),
        case (((erlang:get({OwnerLayerInterface, '$class'})):getXP(OwnerLayerInterface) - erlang:get({This, currentSpeed})) =< 0) of
            true ->
            (erlang:get({This, '$class'})):reverse(This),
            (erlang:get({This, '$class'})):drop(This);
            false -> ok
        end,
        case (((erlang:get({OwnerLayerInterface, '$class'})):getX2(OwnerLayerInterface) + erlang:get({This, currentSpeed})) > (fun(Target_N66219) -> (erlang:get({Target_N66219, '$class'})):getLastWidth(Target_N66219) end)('DisplayInfoSingleton':getInstance())) of
            true ->
            (erlang:get({This, '$class'})):reverse(This),
            (erlang:get({This, '$class'})):accelerate(This),
            (erlang:get({This, '$class'})):drop(This);
            false -> ok
        end,
        case (erlang:get({This, currentRelativeAngle}) =:= 0) of
            true ->
            erlang:put({local, ?MODULE, 'N65909', x}, (erlang:get({local, ?MODULE, 'N65909', x}) + erlang:get({This, currentSpeed})));
            false ->
            case (erlang:get({This, currentRelativeAngle}) =:= 180) of
            true ->
            erlang:put({local, ?MODULE, 'N65909', x}, (erlang:get({local, ?MODULE, 'N65909', x}) - erlang:get({This, currentSpeed})));
            false -> ok
        end
        end,
        (erlang:get({OwnerLayerInterface, '$class'})):setPosition(OwnerLayerInterface, erlang:get({local, ?MODULE, 'N65909', x}), (erlang:get({OwnerLayerInterface, '$class'})):getYP(OwnerLayerInterface), (erlang:get({OwnerLayerInterface, '$class'})):getZP(OwnerLayerInterface)),
        case (erlang:get({This, currentRelativeAngle}) =:= 0) of
            true ->
            'BasicAI':processKeyAI(This, erlang:get(allbinary_java:static_key('MidpCanvas', 'KEY_NUM0')));
            false ->
            case (erlang:get({This, currentRelativeAngle}) =:= 180) of
            true ->
            'BasicAI':processKeyAI(This, erlang:get(allbinary_java:static_key('MidpCanvas', 'KEY_POUND')));
            false -> ok
        end
        end.

reverse(This) ->
        case (erlang:get({This, currentRelativeAngle}) =:= 180) of
            true ->
            erlang:put({This, currentRelativeAngle}, 0);
            false ->
            case (erlang:get({This, currentRelativeAngle}) =:= 0) of
            true ->
            erlang:put({This, currentRelativeAngle}, 180);
            false -> ok
        end
        end.

accelerate(This) ->
        case (erlang:get({This, currentSpeed}) < 20) of
            true ->
            erlang:put({This, currentSpeed}, erlang:get({This, currentSpeed}) + 1);
            false -> ok
        end.

drop(This) ->
        OwnerLayerInterface = (erlang:get({This, '$class'})):getOwnerLayerInterface(This),
        erlang:put({local, ?MODULE, 'N66880', y}, (erlang:get({OwnerLayerInterface, '$class'})):getYP(OwnerLayerInterface)),
        case (((erlang:get({OwnerLayerInterface, '$class'})):getY2(OwnerLayerInterface) + (erlang:get({OwnerLayerInterface, '$class'})):getHeight(OwnerLayerInterface)) > (fun(Target_N67009) -> (erlang:get({Target_N67009, '$class'})):getLastHeight(Target_N67009) end)('DisplayInfoSingleton':getInstance())) of
            true ->
            erlang:put({local, ?MODULE, 'N66880', y}, 0);
            false ->
            erlang:put({local, ?MODULE, 'N66880', y}, (erlang:get({local, ?MODULE, 'N66880', y}) + ((erlang:get({OwnerLayerInterface, '$class'})):getHeight(OwnerLayerInterface) + 1)))
        end,
        (erlang:get({OwnerLayerInterface, '$class'})):setPosition(OwnerLayerInterface, (erlang:get({OwnerLayerInterface, '$class'})):getXP(OwnerLayerInterface), erlang:get({local, ?MODULE, 'N66880', y}), (erlang:get({OwnerLayerInterface, '$class'})):getZP(OwnerLayerInterface)).

