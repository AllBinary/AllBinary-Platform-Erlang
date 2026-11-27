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
% package org.allbinary.game.layer.weapon
% import org.allbinary.animation.Animation
% import org.allbinary.animation.FeaturedAnimationInterfaceFactoryInterfaceFactory
% import org.allbinary.animation.NullIndexedAnimationFactory
% import org.allbinary.game.combat.damage.ExplosionResources
% import org.allbinary.game.multiplayer.layer.RemoteInfo
% import org.allbinary.graphics.GameRectangle
% import org.allbinary.physics.movement.Movement
% import org.allbinary.view.ViewPositionBase

-module('SimpleWeaponLayer').
-allbinary_package('org.allbinary.game.layer.weapon').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['WeaponLayer']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('WeaponLayer', Function, Arguments).

init_fields(This) ->
    ok.


% throws Exception
createDestroyed() ->
        (fun(Target_N65836) -> (erlang:get({Target_N65836, '$class'})):getInstanceAnimation(Target_N65836, (fun(Target_N65896) -> (erlang:get({Target_N65896, '$class'})):getInstance(Target_N65896, 0) end)('NullIndexedAnimationFactory':getFactoryInstance())) end)((fun(Target_N65843) -> (erlang:get({Target_N65843, '$class'})):getProcedural(Target_N65843, erlang:get({'ExplosionResources':getInstance(), 'THIRD_EXPLOSION_RESOURCE'})) end)('FeaturedAnimationInterfaceFactoryInterfaceFactory':getInstance())).

new(Name, RemoteInfo, MultiPlayerType, Movement, AnimationInterface, DestroyedAnimationInterface, Rectangle, ViewPosition) when (is_list(Name) orelse Name =:= undefined), is_integer(MultiPlayerType) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Name, RemoteInfo, MultiPlayerType, Movement, AnimationInterface, DestroyedAnimationInterface, Rectangle, ViewPosition),
    This.

'$init'(This, Name, RemoteInfo, MultiPlayerType, Movement, AnimationInterface, DestroyedAnimationInterface, Rectangle, ViewPosition) when (is_list(Name) orelse Name =:= undefined), is_integer(MultiPlayerType) ->
        'WeaponLayer':'$init'(This, Name, RemoteInfo, MultiPlayerType, Movement, AnimationInterface, DestroyedAnimationInterface, Rectangle, ViewPosition),
        init_fields(This),
        (erlang:get({This, '$class'})):setCollidableInferface(This, 'CollidableWeaponBehavior':new(true)).

