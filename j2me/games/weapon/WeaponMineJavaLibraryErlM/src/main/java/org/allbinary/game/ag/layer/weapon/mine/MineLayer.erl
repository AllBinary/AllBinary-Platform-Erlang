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
% package org.allbinary.game.ag.layer.weapon.mine
% import org.allbinary.ag.weapon.media.audio.DropWeaponSound
% import org.allbinary.animation.FeaturedAnimationInterfaceFactoryInterfaceFactory
% import org.allbinary.game.layer.weapon.SimpleWeaponLayer
% import org.allbinary.game.multiplayer.layer.RemoteInfo
% import org.allbinary.graphics.PointFactory
% import org.allbinary.graphics.GameRectangle
% import org.allbinary.layer.AllBinaryLayer
% import org.allbinary.media.audio.SecondaryPlayerQueueFactory
% import org.allbinary.physics.movement.NoMovementFactory
% import org.allbinary.view.ViewPositionBase
% import org.allbinary.view.event.ViewPositionEventHandler

-module('MineLayer').
-allbinary_package('org.allbinary.game.ag.layer.weapon.mine').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['SimpleWeaponLayer']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('SimpleWeaponLayer', Function, Arguments).

static_init() ->
    erlang:put({?MODULE, 'NAME'}, "MineLayer"),
    ok.

init_fields(This) ->
    erlang:put({This, viewPositionEventHandler}, 'ViewPositionEventHandler':getInstance()),
    ok.


new(ViewPosition) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, ViewPosition),
    This.

'$init'(This, ViewPosition) ->
        'SimpleWeaponLayer':'$init'(This, erlang:get(allbinary_java:static_key('MineLayer', 'NAME')), erlang:get(allbinary_java:static_key('RemoteInfo', 'REMOTE_INFO')), (-1), (fun(Target_N66032) -> (erlang:get({Target_N66032, '$class'})):getMovmentInstance(Target_N66032) end)('NoMovementFactory':getInstance()), (fun(Target_N66056) -> (erlang:get({Target_N66056, '$class'})):getInstance(Target_N66056, 0) end)((fun(Target_N66063) -> (erlang:get({Target_N66063, '$class'})):get(Target_N66063, erlang:get({'MineWeaponResources':getInstance(), 'RESOURCE'})) end)('FeaturedAnimationInterfaceFactoryInterfaceFactory':getInstance())), 'SimpleWeaponLayer':createDestroyed(), 'GameRectangle':new(erlang:get({'PointFactory':getInstance(), 'ZERO_ZERO'}), 10, 10), ViewPosition),
        init_fields(This).

initXYZ(This, X, Y, Z) when is_integer(X), is_integer(Y), is_integer(Z) ->
        (erlang:get({This, '$class'})):setPosition(This, (X + 5), (Y + 5), Z),
        (fun(Target_N66378) -> (erlang:get({Target_N66378, '$class'})):addListener(Target_N66378, This) end)(erlang:get({This, viewPositionEventHandler})),
        (fun(Target_N66419) -> (erlang:get({Target_N66419, '$class'})):add(Target_N66419, 'DropWeaponSound':getInstance()) end)('SecondaryPlayerQueueFactory':getInstance());
initXYZ(This, Argument1, Argument2, Argument3) ->
    'SimpleWeaponLayer':initXYZ(This, Argument1, Argument2, Argument3).

damage(This, Damage, DamageType) when is_integer(Damage), is_integer(DamageType) ->
        erlang:put({This, totalDamage}, ((erlang:get({This, '$class'})):getInitDamage(This) + 1));
damage(This, Argument1, Argument2) ->
    'SimpleWeaponLayer':damage(This, Argument1, Argument2).

getDamage(This, DamageType) when is_integer(DamageType) ->
        'SimpleWeaponLayer':getDamage(This, DamageType),
        (erlang:get({This, '$class'})):getInitDamage(This);
getDamage(This, Argument1) ->
    'SimpleWeaponLayer':getDamage(This, Argument1).

setDestroyed(This, Destroyed) when is_boolean(Destroyed) ->
        'SimpleWeaponLayer':setDestroyed(This, Destroyed),
        case (erlang:get({This, '$class'})):isDestroyed(This) of
            true ->
            (fun(Target_N66788) -> (erlang:get({Target_N66788, '$class'})):removeListener(Target_N66788, This) end)(erlang:get({This, viewPositionEventHandler}));
            false -> ok
        end;
setDestroyed(This, Argument1) ->
    'SimpleWeaponLayer':setDestroyed(This, Argument1).

