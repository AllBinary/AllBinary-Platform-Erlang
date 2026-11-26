% 
% AllBinary Open License Version 1 
% Copyright (c) 2025 AllBinary 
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
% package org.allbinary.game.layer.building
% import org.allbinary.game.combat.damage.DamageFloaters
% import org.allbinary.game.combat.damage.PtsDamageFloaters
% import org.allbinary.game.configuration.feature.Features
% import org.allbinary.game.configuration.feature.GameFeatureFactory
% import org.allbinary.game.graphics.hud.BasicHudFactory
% import org.allbinary.game.health.HealthBar
% import org.allbinary.game.health.HealthBarTwodAnimation
% import org.allbinary.game.tracking.TrackingEvent
% import org.allbinary.graphics.paint.NullPaintable
% import org.allbinary.graphics.paint.Paintable
% import org.allbinary.layer.AllBinaryLayer
% import org.allbinary.logic.StdUtil
% import org.allbinary.util.ABHashtable

-module('BuildingPropertiesFactory').
-allbinary_package('org.allbinary.game.layer.building').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

static_init() ->
    erlang:put({?MODULE, instance}, 'BuildingPropertiesFactory':new()),
    ok.

init_fields(This) ->
    erlang:put({This, damageFloatersPaintableInterface}, 'NullPaintable':getInstance()),
    ok.

new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    init_fields(This).


getInstance() ->
        erlang:get(allbinary_java:static_key('BuildingPropertiesFactory', instance)).

getEfficiencyPerLevel(This, BuildingLayer) ->
        (allbinary_java:divide(10000, (erlang:get({BuildingLayer, '$class'})):getMaxLevel(BuildingLayer)) + (10000 rem (erlang:get({BuildingLayer, '$class'})):getMaxLevel(BuildingLayer))).

getDamageFloaters(This, BuildingLayer) ->
        erlang:put({local, ?MODULE, 'N66258', damageFloaters}, 'DamageFloaters':getInstance()),
        case (fun(Target_N66312) -> (erlang:get({Target_N66312, '$class'})):isFeature(Target_N66312, erlang:get({'GameFeatureFactory':getInstance(), 'DAMAGE_FLOATERS'})) end)('Features':getInstance()) of
            true ->
            erlang:put({local, ?MODULE, 'N66258', damageFloaters}, 'PtsDamageFloaters':new(BuildingLayer)),
            erlang:put({This, damageFloatersPaintableInterface}, erlang:get({local, ?MODULE, 'N66258', damageFloaters}));
            false ->
            erlang:put({local, ?MODULE, 'N66258', damageFloaters}, 'DamageFloaters':new())
        end,
        erlang:get({local, ?MODULE, 'N66258', damageFloaters}).

% throws Exception
getHealthBar(This, BuildingLayer) ->
        erlang:put({local, ?MODULE, 'N66536', healthBar}, 'NullPaintable':getInstance()),
        case (fun(Target_N66590) -> (erlang:get({Target_N66590, '$class'})):isFeature(Target_N66590, erlang:get({'GameFeatureFactory':getInstance(), 'HEALTH_BARS'})) end)('Features':getInstance()) of
            true ->
            erlang:put({local, ?MODULE, 'N66536', healthBar}, 'HealthBar':new(BuildingLayer, (erlang:get({BuildingLayer, '$class'})):getHealthInterface(BuildingLayer), 'HealthBarTwodAnimation':new(BuildingLayer, erlang:get({'BasicHudFactory':getInstance(), 'BOTTOMLEFT'})), (-1)));
            false -> ok
        end,
        erlang:get({local, ?MODULE, 'N66536', healthBar}).

getHashtable(This) ->
        (fun(Target_N66856) -> (erlang:get({Target_N66856, '$class'})):createHashtable(Target_N66856) end)('StdUtil':getInstance()).

getTrackingEvent(This, BuildingLayer) ->
        'TrackingEvent':new(BuildingLayer).

