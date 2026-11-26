% 
% AllBinary Open License Version 1 
% Copyright (c) 2002 AllBinary 
%  
% By agreeing to this license you and any business entity you represent are 
% legally bound to the AllBinary Open License Version 1 legal agreement. 
%  
% You may obtain the AllBinary Open License Version 1 legal agreement from 
% AllBinary or the root directory of AllBinary's AllBinary Platform repository. 
%  
% Created By: Travis Berthelot  
% Generated Code Do Not Modify
% package org.allbinary.game.layer
% import org.allbinary.game.layer.waypoint.WorkWaypoint
% import org.allbinary.logic.math.SmallIntegerSingletonFactory
% import org.allbinary.media.graphics.geography.map.racetrack.BaseRaceTrackGeographicMap
% import org.allbinary.util.ABHashtable

-module('AdvancedRTSLayerUtil').
-allbinary_package('org.allbinary.game.layer').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

static_init() ->
    erlang:put({?MODULE, instance}, 'AdvancedRTSLayerUtil':new()),
    ok.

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


getInstance() ->
        erlang:get(allbinary_java:static_key('AdvancedRTSLayerUtil', instance)).

createFakeRTSLayerHashtable(This, BaseRaceTrackGeographicMap) ->
        Hashtable = (fun(Target_N65848) -> (erlang:get({Target_N65848, '$class'})):createFakeRTSLayerHashtable(Target_N65848, BaseRaceTrackGeographicMap) end)('RTSLayerUtil':getInstance()),
        (erlang:get({Hashtable, '$class'})):put(Hashtable, erlang:get(allbinary_java:static_key('WorkWaypoint', 'ID')), (fun(Target_N65954) -> (erlang:get({Target_N65954, '$class'})):getAt(Target_N65954, 50) end)('SmallIntegerSingletonFactory':getInstance())),
        Hashtable.

