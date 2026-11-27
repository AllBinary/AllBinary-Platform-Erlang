% 
% AllBinary Open License Version 1 
% Copyright (c) 2006 AllBinary 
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
% package org.allbinary.game.layer.geological.resources
% import org.allbinary.game.layer.SelectionHudPaintable
% import org.allbinary.game.layer.waypoint.WaypointLayer
% import org.allbinary.animation.AnimationInterfaceFactoryInterface
% import org.allbinary.animation.ProceduralAnimationInterfaceFactoryInterface
% import org.allbinary.game.identification.GameGroup
% import org.allbinary.game.layer.PathFindingLayerInterface
% import org.allbinary.graphics.GameRectangle
% import org.allbinary.game.multiplayer.layer.RemoteInfo

-module('ResourceWaypointLayer').
-allbinary_package('org.allbinary.game.layer.geological.resources').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['WaypointLayer']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('WaypointLayer', Function, Arguments).

init_fields(This) ->
    ok.


new(RemoteInfo, ParentLayer, GroupInterface, RootName, Name, AnimationInterfaceFactoryInterface, ProceduralAnimationInterfaceFactoryInterface, Rectangle, X, Y) when (is_tuple(GroupInterface) orelse GroupInterface =:= undefined), (is_list(RootName) orelse RootName =:= undefined), (is_list(Name) orelse Name =:= undefined), is_integer(X), is_integer(Y) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, RemoteInfo, ParentLayer, GroupInterface, RootName, Name, AnimationInterfaceFactoryInterface, ProceduralAnimationInterfaceFactoryInterface, Rectangle, X, Y),
    This.

'$init'(This, RemoteInfo, ParentLayer, GroupInterface, RootName, Name, AnimationInterfaceFactoryInterface, ProceduralAnimationInterfaceFactoryInterface, Rectangle, X, Y) when (is_tuple(GroupInterface) orelse GroupInterface =:= undefined), (is_list(RootName) orelse RootName =:= undefined), (is_list(Name) orelse Name =:= undefined), is_integer(X), is_integer(Y) ->
        'WaypointLayer':'$init'(This, RemoteInfo, ParentLayer, GroupInterface, RootName, Name, AnimationInterfaceFactoryInterface, ProceduralAnimationInterfaceFactoryInterface, Rectangle, X, Y),
        init_fields(This).

createHudPaintable(This) ->
        RtsLayerHudPaintable = 'GeologicalResourceInfoHudPaintableSingleton':getInstance(),
        (erlang:get({RtsLayerHudPaintable, '$class'})):setBasicColorP(RtsLayerHudPaintable, (fun(Target_N66275) -> (erlang:get({Target_N66275, '$class'})):getForegroundBasicColor(Target_N66275) end)(erlang:get({This, allBinaryGameLayerManagerP}))),
        (erlang:get({RtsLayerHudPaintable, '$class'})):setRtsLayer(RtsLayerHudPaintable, This),
        RtsLayerHudPaintable.

getHudPaintable(This) ->
        RtsLayerHudPaintable = 'GeologicalResourceInfoHudPaintableSingleton':getInstance(),
        RtsLayerHudPaintable.

