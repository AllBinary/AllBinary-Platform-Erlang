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
% import org.allbinary.game.layer.CollidableCompositeLayer
% import org.allbinary.game.layer.special.CollidableDestroyableDamageableLayer
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.logic.string.StringMaker

-module('DamageUtil').
-allbinary_package('org.allbinary.game.combat.damage').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

static_init() ->
    erlang:put({?MODULE, instance}, 'DamageUtil':new()),
    ok.

init_fields(This) ->
    erlang:put({This, logUtil}, 'LogUtil':getInstance()),
    erlang:put({This, 'COLLIDE'}, "collide"),
    ok.


getInstance() ->
        erlang:get(allbinary_java:static_key('DamageUtil', instance)).

new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    init_fields(This),
        ok.

% throws Exception
process(This, DamageableInterface, DamageableInterface2) ->
        (erlang:get({DamageableInterface, '$class'})):damage(DamageableInterface, (erlang:get({DamageableInterface2, '$class'})):getDamage(DamageableInterface2, 0), 0).

% throws Exception
debugDamage(This, CollidableInterfaceCompositeInterface1, CollidableInterfaceCompositeInterface) ->
        CollidableDestroyableDamageableLayer = CollidableInterfaceCompositeInterface,
        Damage = (erlang:get({CollidableDestroyableDamageableLayer, '$class'})):getDamage(CollidableDestroyableDamageableLayer, 0),
        case (Damage > 20000) of
            true ->
            StringBuffer = 'StringMaker':new(),
            (erlang:get({StringBuffer, '$class'})):append(StringBuffer, "Collision "),
            (erlang:get({StringBuffer, '$class'})):append(StringBuffer, (erlang:get({CollidableInterfaceCompositeInterface1, '$class'})):toString(CollidableInterfaceCompositeInterface1)),
            (erlang:get({StringBuffer, '$class'})):append(StringBuffer, " with: "),
            (erlang:get({StringBuffer, '$class'})):append(StringBuffer, (erlang:get({CollidableInterfaceCompositeInterface, '$class'})):toString(CollidableInterfaceCompositeInterface)),
            (erlang:get({StringBuffer, '$class'})):append(StringBuffer, " damage: "),
            (erlang:get({StringBuffer, '$class'})):appendint(StringBuffer, Damage),
            (fun(Target_N66434) -> (erlang:get({Target_N66434, '$class'})):putF(Target_N66434, (erlang:get({StringBuffer, '$class'})):toString(StringBuffer), CollidableInterfaceCompositeInterface1, erlang:get({This, 'COLLIDE'})) end)(erlang:get({This, logUtil}));
            false -> ok
        end.

