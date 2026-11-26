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
% package org.allbinary.game.combat
% import org.allbinary.game.combat.damage.DamageableBaseBehavior
% import org.allbinary.game.combat.destroy.DestroyableBaseBehavior

-module('CombatBaseBehavior').
-allbinary_package('org.allbinary.game.combat').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

static_init() ->
    erlang:put({?MODULE, 'NULL_COMBAT_BEHAVIOR'}, 'CombatBaseBehavior':new('DamageableBaseBehavior':getInstance(), 'DestroyableBaseBehavior':getInstance())),
    ok.

init_fields(This) ->
    allbinary_java:init_field(This, damageableBaseBehavior, undefined),
    allbinary_java:init_field(This, destroyableBaseBehavior, undefined),
    allbinary_java:init_field(This, readyForExplosion, false),
    ok.


new(DamageableBaseBehavior, DestroyableBaseBehavior) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, DamageableBaseBehavior, DestroyableBaseBehavior),
    This.

'$init'(This, DamageableBaseBehavior, DestroyableBaseBehavior) ->
    init_fields(This),
        erlang:put({This, damageableBaseBehavior}, DamageableBaseBehavior),
        erlang:put({This, destroyableBaseBehavior}, DestroyableBaseBehavior).

getDamageableBaseBehavior(This) ->
        erlang:get({This, damageableBaseBehavior}).

getDestroyableBaseBehavior(This) ->
        erlang:get({This, destroyableBaseBehavior}).

isReadyForExplosion(This) ->
        erlang:get({This, readyForExplosion}).

setReadyForExplosion(This, ReadyForExplosion) when is_boolean(ReadyForExplosion) ->
        erlang:put({This, readyForExplosion}, ReadyForExplosion).

