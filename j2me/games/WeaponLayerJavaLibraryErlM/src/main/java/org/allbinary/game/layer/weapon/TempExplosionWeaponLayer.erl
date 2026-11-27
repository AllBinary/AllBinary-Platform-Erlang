% Generated Code Do Not Modify
% package org.allbinary.game.layer.weapon
% import org.allbinary.animation.Animation
% import org.allbinary.game.combat.weapon.WeaponProperties
% import org.allbinary.game.multiplayer.layer.RemoteInfo
% import org.allbinary.graphics.GameRectangle
% import org.allbinary.layer.AllBinaryLayerManager
% import org.allbinary.physics.movement.Movement
% import org.allbinary.time.GameTickTimeDelayHelperFactory
% import org.allbinary.time.TimeDelayHelper
% import org.allbinary.view.ViewPositionBase

-module('TempExplosionWeaponLayer').
-allbinary_package('org.allbinary.game.layer.weapon').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['SimpleWeaponLayer']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('SimpleWeaponLayer', Function, Arguments).

init_fields(This) ->
    erlang:put({This, weaponProperties}, 'WeaponProperties':new((-1), (-1), 0, 1000, 0)),
    erlang:put({This, timeDelayHelper}, 'TimeDelayHelper':new(0)),
    ok.


new(Name, Movement, AnimationInterface, Rectangle, ViewPosition, TimeDelay) when (is_list(Name) orelse Name =:= undefined), is_integer(TimeDelay) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Name, Movement, AnimationInterface, Rectangle, ViewPosition, TimeDelay),
    This.

'$init'(This, Name, Movement, AnimationInterface, Rectangle, ViewPosition, TimeDelay) when (is_list(Name) orelse Name =:= undefined), is_integer(TimeDelay) ->
        'SimpleWeaponLayer':'$init'(This, Name, erlang:get(allbinary_java:static_key('RemoteInfo', 'REMOTE_INFO')), (-1), Movement, AnimationInterface, 'SimpleWeaponLayer':createDestroyed(), Rectangle, ViewPosition),
        init_fields(This),
        erlang:put({erlang:get({This, timeDelayHelper}), delay}, TimeDelay).

% throws Exception
processTick(This, AllBinaryLayerManager) ->
        case (fun(Target_N66303) -> (erlang:get({Target_N66303, '$class'})):isTime(Target_N66303, erlang:get({'GameTickTimeDelayHelperFactory':getInstance(), startTime})) end)(erlang:get({This, timeDelayHelper})) of
            true ->
            (fun(Target_N66357) -> (erlang:get({Target_N66357, '$class'})):collide(Target_N66357, This, This) end)((erlang:get({This, '$class'})):getCollidableInferface(This)),
            erlang:put({This, totalDamage}, ((erlang:get({This, '$class'})):getInitDamage(This) + 1));
            false -> ok
        end,
        'SimpleWeaponLayer':processTick(This, AllBinaryLayerManager).

