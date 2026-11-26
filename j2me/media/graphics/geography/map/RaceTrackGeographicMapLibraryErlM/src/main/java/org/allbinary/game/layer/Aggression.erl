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
% package org.allbinary.game.layer
% import org.allbinary.logic.math.SmallIntegerSingletonFactory

-module('Aggression').
-allbinary_package('org.allbinary.game.layer').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

init_fields(This) ->
    erlang:put({This, ram}, (fun(Target_N65632) -> (erlang:get({Target_N65632, '$class'})):getAt(Target_N65632, 0) end)('SmallIntegerSingletonFactory':getInstance())),
    erlang:put({This, projectile}, (fun(Target_N65693) -> (erlang:get({Target_N65693, '$class'})):getAt(Target_N65693, 0) end)('SmallIntegerSingletonFactory':getInstance())),
    erlang:put({This, drops}, (fun(Target_N65754) -> (erlang:get({Target_N65754, '$class'})):getAt(Target_N65754, 0) end)('SmallIntegerSingletonFactory':getInstance())),
    ok.


new(Ram, Projectile, Drops) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Ram, Projectile, Drops),
    This.

'$init'(This, Ram, Projectile, Drops) ->
    init_fields(This),
        (erlang:get({This, '$class'})):setRam(This, Ram),
        (erlang:get({This, '$class'})):setProjectile(This, Projectile),
        (erlang:get({This, '$class'})):setDrops(This, Drops).

getRam(This) ->
        erlang:get({This, ram}).

setRam(This, Ram) ->
        erlang:put({This, ram}, Ram).

getProjectile(This) ->
        erlang:get({This, projectile}).

setProjectile(This, Projectile) ->
        erlang:put({This, projectile}, Projectile).

getDrops(This) ->
        erlang:get({This, drops}).

setDrops(This, Drops) ->
        erlang:put({This, drops}, Drops).

