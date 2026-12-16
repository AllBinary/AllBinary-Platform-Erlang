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
% import org.allbinary.game.physics.FrictionProperties
% import org.allbinary.game.physics.friction.FrictionData

-module('VehicleFrictionProperties').
-allbinary_package('org.allbinary.game.layer').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['FrictionProperties']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('FrictionProperties', Function, Arguments).

init_fields(This) ->
    allbinary_java:init_field(This, 'TIRE_FRICTION_NOMINATOR_pVehicleFrictionProperties', 0),
    allbinary_java:init_field(This, 'BRAKE_FRICTION_NOMINATOR_pVehicleFrictionProperties', 0),
    allbinary_java:init_field(This, 'AIR_FRICTION_NOMINATOR_pVehicleFrictionProperties', 0),
    allbinary_java:init_field(This, 'CRASH_FRICTION_NOMINATOR_pVehicleFrictionProperties', 0),
    ok.


new(TireFriction, BrakeFriction, AirFriction, CrashFriction) when is_integer(TireFriction), is_integer(BrakeFriction), is_integer(AirFriction), is_integer(CrashFriction) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, TireFriction, BrakeFriction, AirFriction, CrashFriction),
    This.

'$init'(This, TireFriction, BrakeFriction, AirFriction, CrashFriction) when is_integer(TireFriction), is_integer(BrakeFriction), is_integer(AirFriction), is_integer(CrashFriction) ->
    'FrictionProperties':'$init'(This),
    init_fields(This),
        erlang:put({This, 'TIRE_FRICTION_NOMINATOR_pVehicleFrictionProperties'}, ('FrictionData':getFrictionDenominator() - TireFriction)),
        erlang:put({This, 'BRAKE_FRICTION_NOMINATOR_pVehicleFrictionProperties'}, ('FrictionData':getFrictionDenominator() - BrakeFriction)),
        erlang:put({This, 'AIR_FRICTION_NOMINATOR_pVehicleFrictionProperties'}, ('FrictionData':getFrictionDenominator() - AirFriction)),
        erlang:put({This, 'CRASH_FRICTION_NOMINATOR_pVehicleFrictionProperties'}, ('FrictionData':getFrictionDenominator() - CrashFriction)).

getTireFrictionNominator(This) ->
        erlang:get({This, 'TIRE_FRICTION_NOMINATOR_pVehicleFrictionProperties'}).

getBrakeFrictionNominator(This) ->
        erlang:get({This, 'BRAKE_FRICTION_NOMINATOR_pVehicleFrictionProperties'}).

getAirFrictionNominator(This) ->
        erlang:get({This, 'AIR_FRICTION_NOMINATOR_pVehicleFrictionProperties'}).

getCrashFrictionNominator(This) ->
        erlang:get({This, 'CRASH_FRICTION_NOMINATOR_pVehicleFrictionProperties'}).

