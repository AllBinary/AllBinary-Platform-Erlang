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
% package org.allbinary.game.ag.ai
% import javax.microedition.lcdui.Graphics
% import org.allbinary.bounds.BoundsVisitorInterface
% import org.allbinary.bounds.LayerBounds
% import org.allbinary.game.ai.BasicAI
% import org.allbinary.game.input.GameInput
% import org.allbinary.graphics.GameRectangle
% import org.allbinary.layer.AllBinaryLayer
% import org.allbinary.layer.AllBinaryLayerManager

-module('BoundBounceAI').
-allbinary_package('org.allbinary.game.ag.ai').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['BasicAI']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('BasicAI', Function, Arguments).

init_fields(This) ->
    erlang:put({This, currentRelativeAngle}, 0),
    allbinary_java:init_field(This, 'layerBounds_pBoundBounceAI', undefined),
    allbinary_java:init_field(This, 'boundsVisitorInterface_pBoundBounceAI', undefined),
    ok.


new(OwnerLayerInterface, GameInput, LayerBounds, BoundsVisitorInterface) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, OwnerLayerInterface, GameInput, LayerBounds, BoundsVisitorInterface),
    This.

'$init'(This, OwnerLayerInterface, GameInput, LayerBounds, BoundsVisitorInterface) ->
        'BasicAI':'$init'(This, OwnerLayerInterface, GameInput),
        init_fields(This),
        erlang:put({This, 'layerBounds_pBoundBounceAI'}, LayerBounds),
        erlang:put({This, 'boundsVisitorInterface_pBoundBounceAI'}, BoundsVisitorInterface).

paint(This, Graphics) ->
        Rectange = (fun(Target_N66114) -> (erlang:get({Target_N66114, '$class'})):getRectangleP(Target_N66114) end)(erlang:get({This, 'layerBounds_pBoundBounceAI'})),
        (erlang:get({Graphics, '$class'})):drawRect(Graphics, (fun(Target_N66170) -> (erlang:get({Target_N66170, '$class'})):getX(Target_N66170) end)((erlang:get({Rectange, '$class'})):getPoint(Rectange)), (fun(Target_N66194) -> (erlang:get({Target_N66194, '$class'})):getY(Target_N66194) end)((erlang:get({Rectange, '$class'})):getPoint(Rectange)), (erlang:get({Rectange, '$class'})):getWidth(Rectange), (erlang:get({Rectange, '$class'})):getHeight(Rectange)).

% throws Exception
processAI(This, AllBinaryLayerManager) ->
        (fun(Target_N66301) -> (erlang:get({Target_N66301, '$class'})):visit(Target_N66301, erlang:get({This, 'boundsVisitorInterface_pBoundBounceAI'})) end)(erlang:get({This, 'layerBounds_pBoundBounceAI'})).

