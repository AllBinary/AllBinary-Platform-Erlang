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
% package org.allbinary.game.layer.pickup
% import javax.microedition.khronos.opengles.GL
% import javax.microedition.lcdui.Graphics
% import org.allbinary.animation.Animation
% import org.allbinary.animation.NullAnimationFactory
% import org.allbinary.game.collision.CollidableAlwaysPickupNeverCollideBehaviorFactory
% import org.allbinary.game.combat.destroy.DestroyedLayerProcessor
% import org.allbinary.game.identification.BasicGroupFactory
% import org.allbinary.game.multiplayer.layer.MultiPlayerGameLayer
% import org.allbinary.game.multiplayer.layer.RemoteInfo
% import org.allbinary.graphics.GameRectangle
% import org.allbinary.image.opengles.OpenGLSurfaceChangedInterface
% import org.allbinary.view.ViewPositionBase

-module('PickupLayer').
-allbinary_package('org.allbinary.game.layer.pickup').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
% implements PickedUpLayerInterface
% implements PickupableInterface
-allbinary_super(['MultiPlayerGameLayer']).
-allbinary_implements(['PickedUpLayerInterface', 'PickupableInterface']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('MultiPlayerGameLayer', Function, Arguments).

init_fields(This) ->
    erlang:put({This, pickedUpLayerInterfaceFactoryInterface}, erlang:get(allbinary_java:static_key('CountedPickedUpLayerInterfaceFactory', 'NULL_COUNTED_PICKUP_LAYER_FACTORY'))),
    allbinary_java:init_field(This, destroyed, false),
    erlang:put({This, animationInterface}, (fun(Target_N66056) -> (erlang:get({Target_N66056, '$class'})):getInstance(Target_N66056, 0) end)('NullAnimationFactory':getFactoryInstance())),
    ok.


new(Name, RemoteInfo, Total, PickedUpLayerInterfaceFactoryInterface, AnimationInterface, Rectangle, ViewPosition) when (is_list(Name) orelse Name =:= undefined), is_integer(Total) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Name, RemoteInfo, Total, PickedUpLayerInterfaceFactoryInterface, AnimationInterface, Rectangle, ViewPosition),
    This.

'$init'(This, Name, RemoteInfo, Total, PickedUpLayerInterfaceFactoryInterface, AnimationInterface, Rectangle, ViewPosition) when (is_list(Name) orelse Name =:= undefined), is_integer(Total) ->
        'MultiPlayerGameLayer':'$init'(This, RemoteInfo, erlang:get({'BasicGroupFactory':getInstance(), 'NONE_ARRAY'}), Name, Rectangle, ViewPosition),
        init_fields(This),
        (erlang:get({This, '$class'})):setCollidableInferface(This, (fun(Target_N66189) -> (erlang:get({Target_N66189, '$class'})):createBehavior(Target_N66189) end)('CollidableAlwaysPickupNeverCollideBehaviorFactory':getInstance())),
        (erlang:get({This, '$class'})):setLayerWidth(This, 10),
        (erlang:get({This, '$class'})):setLayerHeight(This, 10),
        (erlang:get({This, '$class'})):init(This, PickedUpLayerInterfaceFactoryInterface, AnimationInterface).

init(This, PickedUpLayerInterfaceFactoryInterface, AnimationInterface) ->
        erlang:put({This, pickedUpLayerInterfaceFactoryInterface}, PickedUpLayerInterfaceFactoryInterface),
        erlang:put({This, animationInterface}, AnimationInterface),
        (erlang:get({This, '$class'})):setDestroyed(This, false).

initXYZ(This, X, Y, Z) when is_integer(X), is_integer(Y), is_integer(Z) ->
        (erlang:get({This, '$class'})):setPosition(This, X, Y, Z);
initXYZ(This, Argument1, Argument2, Argument3) ->
    'MultiPlayerGameLayer':initXYZ(This, Argument1, Argument2, Argument3).

paint(This, Graphics) ->
        ViewPosition = (erlang:get({This, '$class'})):getViewPosition(This),
        ViewX = (erlang:get({ViewPosition, '$class'})):getX(ViewPosition),
        ViewY = (erlang:get({ViewPosition, '$class'})):getY(ViewPosition),
        (fun(Target_N66902) -> (erlang:get({Target_N66902, '$class'})):paintXY(Target_N66902, Graphics, ViewX, ViewY) end)(erlang:get({This, animationInterface})).

paintThreed(This, Graphics) ->
        ViewPosition = (erlang:get({This, '$class'})):getViewPosition(This),
        ViewX = (erlang:get({ViewPosition, '$class'})):getX(ViewPosition),
        ViewY = (erlang:get({ViewPosition, '$class'})):getY(ViewPosition),
        (fun(Target_N67145) -> (erlang:get({Target_N67145, '$class'})):paintThreedXYZ(Target_N67145, Graphics, ViewX, ViewY, 3) end)(erlang:get({This, animationInterface})).

getPickedUpLayerInterfaceFactoryInterface(This) ->
        erlang:get({This, pickedUpLayerInterfaceFactoryInterface}).

setPickedUp(This) ->
        (erlang:get({This, '$class'})):setDestroyed(This, true).

isDestroyed(This) ->
        erlang:get({This, destroyed}).

setDestroyed(This, Destroyed) when is_boolean(Destroyed) ->
        erlang:put({This, destroyed}, Destroyed),
        case (erlang:get({This, '$class'})):isDestroyed(This) of
            true ->
            (fun(Target_N67468) -> (erlang:get({Target_N67468, '$class'})):add(Target_N67468, This) end)('DestroyedLayerProcessor':getInstance());
            false -> ok
        end;
setDestroyed(This, Argument1) ->
    'MultiPlayerGameLayer':setDestroyed(This, Argument1).

damage(This, Damage, DamageType) when is_integer(Damage), is_integer(DamageType) ->
        ok;
damage(This, Argument1, Argument2) ->
    'MultiPlayerGameLayer':damage(This, Argument1, Argument2).

getDamage(This, DamageType) when is_integer(DamageType) ->
        0;
getDamage(This, Argument1) ->
    'MultiPlayerGameLayer':getDamage(This, Argument1).

% throws Exception
set(This, Gl) ->
        OpenGLSurfaceChangedInterface = erlang:get({This, animationInterface}),
        (erlang:get({OpenGLSurfaceChangedInterface, '$class'})):set(OpenGLSurfaceChangedInterface, Gl).

