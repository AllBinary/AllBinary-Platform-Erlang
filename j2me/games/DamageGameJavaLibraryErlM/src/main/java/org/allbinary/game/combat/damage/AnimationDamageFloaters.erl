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
% package org.allbinary.game.combat.damage
% import javax.microedition.lcdui.Graphics
% import org.allbinary.animation.IndexedAnimation
% import org.allbinary.graphics.displayable.CanvasStrings
% import org.allbinary.layer.AllBinaryLayer
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.string.CommonStrings
% import org.allbinary.util.CircularIndexUtil
% import org.allbinary.view.ViewPosition
% import org.allbinary.view.ViewPositionBase

-module('AnimationDamageFloaters').
-allbinary_package('org.allbinary.game.combat.damage').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['DamageFloaters']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('DamageFloaters', Function, Arguments).

init_fields(This) ->
    erlang:put({This, logUtil}, 'LogUtil':getInstance()),
    allbinary_java:init_field(This, layerInterface, undefined),
    allbinary_java:init_field(This, animationInterfaceArray, undefined),
    allbinary_java:init_field(This, circularIndexUtil, undefined),
    allbinary_java:init_field(This, dx, 0),
    allbinary_java:init_field(This, dy, 0),
    ok.


new(LayerInterface, AnimationInterfaceArray, Dx, Dy) when (is_tuple(AnimationInterfaceArray) orelse AnimationInterfaceArray =:= undefined), is_integer(Dx), is_integer(Dy) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, LayerInterface, AnimationInterfaceArray, Dx, Dy),
    This.

'$init'(This, LayerInterface, AnimationInterfaceArray, Dx, Dy) when (is_tuple(AnimationInterfaceArray) orelse AnimationInterfaceArray =:= undefined), is_integer(Dx), is_integer(Dy) ->
    'DamageFloaters':'$init'(This),
    init_fields(This),
        erlang:put({This, animationInterfaceArray}, AnimationInterfaceArray),
        lists:foreach(fun(Index) ->
            (fun(Target_N66091) -> (erlang:get({Target_N66091, '$class'})):setFrame(Target_N66091, ((fun(Target_N66127) -> (erlang:get({Target_N66127, '$class'})):getSize(Target_N66127) end)(array:get(Index, erlang:get({This, animationInterfaceArray}))) - 1)) end)(array:get(Index, erlang:get({This, animationInterfaceArray})))
        end, lists:seq((array:size(erlang:get({This, animationInterfaceArray})) - 1), 0, -1)),
        erlang:put({This, layerInterface}, LayerInterface),
        erlang:put({This, circularIndexUtil}, 'CircularIndexUtil':createInstance(array:size(erlang:get({This, animationInterfaceArray})))),
        erlang:put({This, dx}, Dx),
        erlang:put({This, dy}, Dy).

add(This, Damage) when is_integer(Damage) ->
        I = (fun(Target_N66499) -> (erlang:get({Target_N66499, '$class'})):getIndex(Target_N66499) end)(erlang:get({This, circularIndexUtil})),
        (fun(Target_N66533) -> (erlang:get({Target_N66533, '$class'})):setFrame(Target_N66533, 0) end)(array:get(I, erlang:get({This, animationInterfaceArray}))),
        (fun(Target_N66579) -> (erlang:get({Target_N66579, '$class'})):next(Target_N66579) end)(erlang:get({This, circularIndexUtil}));
add(This, Argument1) ->
    'DamageFloaters':add(This, Argument1).

paint(This, Graphics) ->
        try
            ViewPosition = (fun(Target_N66681) -> (erlang:get({Target_N66681, '$class'})):getViewPosition(Target_N66681) end)(erlang:get({This, layerInterface})),
            X = (erlang:get({ViewPosition, '$class'})):getX(ViewPosition),
            Y = (erlang:get({ViewPosition, '$class'})):getY(ViewPosition),
            lists:foreach(fun(Index) ->
                AnimationInterface = array:get(Index, erlang:get({This, animationInterfaceArray})),
                case ((erlang:get({AnimationInterface, '$class'})):getFrame(AnimationInterface) < ((erlang:get({AnimationInterface, '$class'})):getAnimationSize(AnimationInterface) - 1)) of
                    true ->
                    Delta = ((erlang:get({AnimationInterface, '$class'})):getFrame(AnimationInterface) * 20),
                    (erlang:get({AnimationInterface, '$class'})):paintXY(AnimationInterface, Graphics, (X + erlang:get({This, dx})), ((Y - Delta) + erlang:get({This, dy}))),
                    (erlang:get({AnimationInterface, '$class'})):nextFrame(AnimationInterface);
                    false -> ok
                end
            end, lists:seq(0, array:size(erlang:get({This, animationInterfaceArray})) - 1))
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            CommonStrings = 'CommonStrings':getInstance(),
            CanvasStrings = 'CanvasStrings':getInstance(),
            (fun(Target_N67279) -> (erlang:get({Target_N67279, '$class'})):put(Target_N67279, erlang:get({CommonStrings, 'EXCEPTION'}), This, erlang:get({CanvasStrings, 'PAINT'}), E) end)(erlang:get({This, logUtil}))
        end.

