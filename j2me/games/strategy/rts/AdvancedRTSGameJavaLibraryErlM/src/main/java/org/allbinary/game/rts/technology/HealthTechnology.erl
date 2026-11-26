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
% import org.allbinary.game.layer.RTSInterface

-module('HealthTechnology').
-allbinary_package('org.allbinary.game.rts.technology').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
% implements RTSInterface
-allbinary_implements(['RTSInterface']).

init_fields(This) ->
    allbinary_java:init_field(This, level, 0),
    allbinary_java:init_field(This, maxLevel, 0),
    ok.


new(MaxLevel) when is_integer(MaxLevel) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, MaxLevel),
    This.

'$init'(This, MaxLevel) when is_integer(MaxLevel) ->
    init_fields(This),
        erlang:put({This, maxLevel}, MaxLevel).

isCompleted(This) ->
        false.

getPercentComplete(This) ->
        0.

getLevel(This) ->
        erlang:get({This, level}).

getMaxLevel(This) ->
        erlang:get({This, maxLevel}).

getCost(This) ->
        0.

downgrade(This) ->
        ok.

getDowngradeCost(This) ->
        0.

isDowngradeable(This) ->
        false.

getUpgradeCost(This) ->
        ((((erlang:get({This, '$class'})):getLevel(This) * (erlang:get({This, '$class'})):getLevel(This))) * 1000).

isUpgradeable(This) ->
        try
        case ((erlang:get({This, '$class'})):getLevel(This) < (erlang:get({This, '$class'})):getMaxLevel(This)) of
            true ->
            throw({'$return', true});
            false ->
            throw({'$return', false})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

upgrade(This) ->
        erlang:put({This, level}, erlang:get({This, level}) + 1),
        UnitTechnologySingletonFactory = 'UnitTechnologySingletonFactory':getInstance(),
        (erlang:get({UnitTechnologySingletonFactory, '$class'})):setHealth(UnitTechnologySingletonFactory, ((erlang:get({UnitTechnologySingletonFactory, '$class'})):getHealth(UnitTechnologySingletonFactory) + (((erlang:get({This, '$class'})):getLevel(This) * 100)))).

isSelfUpgradeable(This) ->
        false.

