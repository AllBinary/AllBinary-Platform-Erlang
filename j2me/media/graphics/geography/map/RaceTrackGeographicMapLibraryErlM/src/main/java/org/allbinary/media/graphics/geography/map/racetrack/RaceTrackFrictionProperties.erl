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
% package org.allbinary.media.graphics.geography.map.racetrack
% import org.allbinary.game.physics.friction.FrictionData

-module('RaceTrackFrictionProperties').
-allbinary_package('org.allbinary.media.graphics.geography.map.racetrack').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

init_fields(This) ->
    allbinary_java:init_field(This, 'ROAD_FRICTION_NOMINATOR_pRaceTrackFrictionProperties', 0),
    allbinary_java:init_field(This, 'GROUND_FRICTION_NOMINATOR_pRaceTrackFrictionProperties', 0),
    ok.


new(RoadFriction, GroundFriction) when is_integer(RoadFriction), is_integer(GroundFriction) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, RoadFriction, GroundFriction),
    This.

'$init'(This, RoadFriction, GroundFriction) when is_integer(RoadFriction), is_integer(GroundFriction) ->
    init_fields(This),
        erlang:put({This, 'ROAD_FRICTION_NOMINATOR_pRaceTrackFrictionProperties'}, ('FrictionData':getFrictionDenominator() - RoadFriction)),
        erlang:put({This, 'GROUND_FRICTION_NOMINATOR_pRaceTrackFrictionProperties'}, ('FrictionData':getFrictionDenominator() - GroundFriction)).

getRoadFrictionNominator(This) ->
        erlang:get({This, 'ROAD_FRICTION_NOMINATOR_pRaceTrackFrictionProperties'}).

getGroundFrictionNominator(This) ->
        erlang:get({This, 'GROUND_FRICTION_NOMINATOR_pRaceTrackFrictionProperties'}).

