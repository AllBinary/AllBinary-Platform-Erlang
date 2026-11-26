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
% package org.allbinary.game.combat.weapon

-module('SimpleWeaponProperties').
-allbinary_package('org.allbinary.game.combat.weapon').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

init_fields(This) ->
    allbinary_java:init_field(This, damage, 0),
    allbinary_java:init_field(This, dissipation, 0),
    allbinary_java:init_field(This, range, 0),
    ok.

new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    init_fields(This).


set(This, SimpleWeaponProperties) ->
        (erlang:get({This, '$class'})):setDamage(This, (erlang:get({SimpleWeaponProperties, '$class'})):getDamage(SimpleWeaponProperties)),
        (erlang:get({This, '$class'})):setDissipation(This, (erlang:get({SimpleWeaponProperties, '$class'})):getDissipation(SimpleWeaponProperties)),
        (erlang:get({This, '$class'})):setRange(This, (erlang:get({SimpleWeaponProperties, '$class'})):getRange(SimpleWeaponProperties)).

setDamage(This, Damage) when is_integer(Damage) ->
        erlang:put({This, damage}, Damage).

getDamage(This) ->
        erlang:get({This, damage}).

setDissipation(This, Dissipation) when is_integer(Dissipation) ->
        erlang:put({This, dissipation}, Dissipation).

getDissipation(This) ->
        erlang:get({This, dissipation}).

getRange(This) ->
        erlang:get({This, range}).

setRange(This, Range) when is_integer(Range) ->
        erlang:put({This, range}, Range).

