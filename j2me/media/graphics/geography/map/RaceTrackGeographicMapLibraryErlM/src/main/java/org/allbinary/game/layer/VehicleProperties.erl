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
% import org.allbinary.game.physics.velocity.VelocityProperties

-module('VehicleProperties').
-allbinary_package('org.allbinary.game.layer').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

init_fields(This) ->
    allbinary_java:init_field(This, 'velocityProperties_pVehicleProperties', undefined),
    allbinary_java:init_field(This, 'vehicleFrictionProperties_pVehicleProperties', undefined),
    ok.


new(VelocityProperties, VehicleFrictionProperties) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, VelocityProperties, VehicleFrictionProperties),
    This.

'$init'(This, VelocityProperties, VehicleFrictionProperties) ->
    init_fields(This),
        erlang:put({This, 'velocityProperties_pVehicleProperties'}, VelocityProperties),
        erlang:put({This, 'vehicleFrictionProperties_pVehicleProperties'}, VehicleFrictionProperties).

getVehicleFrictionProperties(This) ->
        erlang:get({This, 'vehicleFrictionProperties_pVehicleProperties'}).

setVehicleFrictionProperties(This, VehicleFrictionProperties) ->
        erlang:put({This, 'vehicleFrictionProperties_pVehicleProperties'}, VehicleFrictionProperties).

getVelocityProperties(This) ->
        erlang:get({This, 'velocityProperties_pVehicleProperties'}).

