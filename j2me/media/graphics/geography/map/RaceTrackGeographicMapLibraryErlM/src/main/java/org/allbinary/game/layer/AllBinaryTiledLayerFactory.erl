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
% import javax.microedition.lcdui.game.TiledLayer
% import org.allbinary.graphics.color.BasicColorFactory
% import org.allbinary.logic.math.SmallIntegerSingletonFactory
% import org.allbinary.media.graphics.geography.map.racetrack.AllBinaryTiledLayerFactoryInterface
% import org.allbinary.media.graphics.geography.map.racetrack.RaceTrackData
% import org.allbinary.media.graphics.geography.map.racetrack.RaceTrackInfo
% import org.allbinary.media.graphics.geography.map.racetrack.TiledLayerFactory

-module('AllBinaryTiledLayerFactory').
-allbinary_package('org.allbinary.game.layer').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
% implements AllBinaryTiledLayerFactoryInterface
-allbinary_implements(['AllBinaryTiledLayerFactoryInterface']).

init_fields(This) ->
    ok.

new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    init_fields(This).


% throws Exception
getInstance(This, RaceTrackInfo, RaceTrackData) ->
        erlang:put({local, ?MODULE, 'N65868', allbinaryTiledLayer}, undefined),
        TiledLayer = (fun(Target_N65921) -> (erlang:get({Target_N65921, '$class'})):getInstance(Target_N65921, RaceTrackData) end)('TiledLayerFactory':new()),
        erlang:put({local, ?MODULE, 'N65868', allbinaryTiledLayer}, 'AllBinaryJ2METiledLayer':new((erlang:get({RaceTrackData, '$class'})):getId(RaceTrackData), TiledLayer, (erlang:get({RaceTrackData, '$class'})):getMapArray(RaceTrackData), (fun(Target_N66036) -> (erlang:get({Target_N66036, '$class'})):intValue(Target_N66036) end)(erlang:get({'BasicColorFactory':getInstance(), 'RED'})))),
        (fun(Target_N66075) -> (erlang:get({Target_N66075, '$class'})):setCells(Target_N66075, (erlang:get({RaceTrackData, '$class'})):getMapArray(RaceTrackData)) end)(erlang:get({local, ?MODULE, 'N65868', allbinaryTiledLayer})),
        erlang:get({local, ?MODULE, 'N65868', allbinaryTiledLayer}).

% throws Exception
getMiniInstance(This, RaceTrackData) ->
        SmallIntegerSingletonFactory = 'SmallIntegerSingletonFactory':getInstance(),
        TiledLayer = (fun(Target_N66294) -> (erlang:get({Target_N66294, '$class'})):getMiniInstance(Target_N66294, RaceTrackData) end)('TiledLayerFactory':new()),
        AllbinaryTiledLayer = 'AllBinaryJ2METiledLayer':new((erlang:get({SmallIntegerSingletonFactory, '$class'})):getAt(SmallIntegerSingletonFactory, (((fun(Target_N66397) -> (erlang:get({Target_N66397, '$class'})):intValue(Target_N66397) end)((erlang:get({RaceTrackData, '$class'})):getId(RaceTrackData)) + 100) + 1)), TiledLayer, (erlang:get({RaceTrackData, '$class'})):getMapArray(RaceTrackData), (fun(Target_N66457) -> (erlang:get({Target_N66457, '$class'})):intValue(Target_N66457) end)(erlang:get({'BasicColorFactory':getInstance(), 'RED'}))),
        (erlang:get({AllbinaryTiledLayer, '$class'})):setCells(AllbinaryTiledLayer, (erlang:get({RaceTrackData, '$class'})):getMapArray(RaceTrackData)),
        AllbinaryTiledLayer.

