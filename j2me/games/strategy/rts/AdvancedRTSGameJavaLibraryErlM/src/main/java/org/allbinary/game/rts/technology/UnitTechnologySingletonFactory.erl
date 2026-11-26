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
% package org.allbinary.game.rts.technology

-module('UnitTechnologySingletonFactory').
-allbinary_package('org.allbinary.game.rts.technology').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

static_init() ->
    erlang:put({?MODULE, instance}, 'UnitTechnologySingletonFactory':new()),
    ok.

init_fields(This) ->
    allbinary_java:init_field(This, damage, 0),
    allbinary_java:init_field(This, health, 0),
    allbinary_java:init_field(This, reload, 0),
    allbinary_java:init_field(This, repair, 0),
    allbinary_java:init_field(This, speed, 0),
    ok.


getInstance() ->
        erlang:get(allbinary_java:static_key('UnitTechnologySingletonFactory', instance)).

new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    init_fields(This),
        ok.

init(This) ->
        (erlang:get({This, '$class'})):setDamage(This, 0),
        (erlang:get({This, '$class'})):setHealth(This, 0),
        (erlang:get({This, '$class'})):setReload(This, 0),
        (erlang:get({This, '$class'})):setRepair(This, 0),
        (erlang:get({This, '$class'})):setSpeed(This, 0).

getDamage(This) ->
        erlang:get({This, damage}).

setDamage(This, Damage) when is_integer(Damage) ->
        erlang:put({This, damage}, Damage).

getHealth(This) ->
        erlang:get({This, health}).

setHealth(This, Health) when is_integer(Health) ->
        erlang:put({This, health}, Health).

getReload(This) ->
        erlang:get({This, reload}).

setReload(This, Reload) when is_integer(Reload) ->
        erlang:put({This, reload}, Reload).

getRepair(This) ->
        erlang:get({This, repair}).

setRepair(This, Repair) when is_integer(Repair) ->
        erlang:put({This, repair}, Repair).

getSpeed(This) ->
        erlang:get({This, speed}).

setSpeed(This, Speed) when is_integer(Speed) ->
        erlang:put({This, speed}, Speed).

