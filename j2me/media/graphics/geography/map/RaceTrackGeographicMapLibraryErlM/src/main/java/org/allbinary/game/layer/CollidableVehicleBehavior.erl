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
% import org.allbinary.game.layer.pickup.PickedUpLayerInterface
% import org.allbinary.logic.communication.log.ForcedLogUtil
% import org.allbinary.game.collision.CollidableInterfaceCompositeInterface
% import org.allbinary.game.collision.CollisionType
% import org.allbinary.game.collision.CollisionTypeFactory
% import org.allbinary.game.layer.special.CollidableDestroyableDamageableBehavior
% import org.allbinary.game.layer.special.CollidableDestroyableDamageableLayer

-module('CollidableVehicleBehavior').
-allbinary_package('org.allbinary.game.layer').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['CollidableDestroyableDamageableBehavior']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('CollidableDestroyableDamageableBehavior', Function, Arguments).

init_fields(This) ->
    erlang:put({This, totalImpactVelocity}, 0),
    allbinary_java:init_field(This, 'halfImpactVelocityX_pCollidableVehicleBehavior', 0),
    allbinary_java:init_field(This, 'halfImpactVelocityY_pCollidableVehicleBehavior', 0),
    ok.


new(Collidable) when is_boolean(Collidable) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Collidable),
    This.

'$init'(This, Collidable) when is_boolean(Collidable) ->
        'CollidableDestroyableDamageableBehavior':'$init'(This, Collidable),
        init_fields(This).

% throws Exception
collide(This, OwnerLayer, CollidableInterfaceCompositeInterface) ->
        CollisionTypeFactory = 'CollisionTypeFactory':getInstance(),
        CollisionType = (fun(Target_N65999) -> (erlang:get({Target_N65999, '$class'})):getCollisionTypeWith(Target_N65999, OwnerLayer) end)((erlang:get({CollidableInterfaceCompositeInterface, '$class'})):getCollidableInferface(CollidableInterfaceCompositeInterface)),
        case (CollisionType =:= erlang:get({CollisionTypeFactory, 'PICKUP'})) of
            true ->
            CollidableDestroyableDamageableLayer = (OwnerLayer),
            (fun(Target_N66275) -> (erlang:get({Target_N66275, '$class'})):doPickupLayer(Target_N66275, CollidableInterfaceCompositeInterface) end)((erlang:get({CollidableDestroyableDamageableLayer, '$class'})):getPickupBehavior(CollidableDestroyableDamageableLayer));
            false ->
            case (CollisionType =:= erlang:get({CollisionTypeFactory, 'COLLISION'})) of
            true ->
            'CollidableDestroyableDamageableBehavior':collide(This, OwnerLayer, CollidableInterfaceCompositeInterface);
            false ->
            (erlang:get({This, '$class'})):collideVehicle(This, OwnerLayer, CollidableInterfaceCompositeInterface)
        end
        end.

collideInterface(This, OwnerLayer, CollidableInterfaceCompositeInterface) ->
        'ForcedLogUtil':log("Don't Use Interface Version It Is Slower", This).

collideVehicle(This, OwnerLayer, VehiclePropertiesCompositeInterface) ->
        OwnerVehicleLayerInterface = (OwnerLayer),
        OwnerVehicleProperties = (erlang:get({OwnerVehicleLayerInterface, '$class'})):getVehicleProperties(OwnerVehicleLayerInterface),
        VehicleProperties = (erlang:get({VehiclePropertiesCompositeInterface, '$class'})):getVehicleProperties(VehiclePropertiesCompositeInterface),
        ImpactVelocityX = ((fun(Target_N66773) -> (erlang:get({Target_N66773, '$class'})):getUnscaled(Target_N66773) end)((fun(Target_N66780) -> (erlang:get({Target_N66780, '$class'})):getVelocityXBasicDecimalP(Target_N66780) end)((erlang:get({OwnerVehicleProperties, '$class'})):getVelocityProperties(OwnerVehicleProperties))) - (fun(Target_N66805) -> (erlang:get({Target_N66805, '$class'})):getUnscaled(Target_N66805) end)((fun(Target_N66812) -> (erlang:get({Target_N66812, '$class'})):getVelocityXBasicDecimalP(Target_N66812) end)((erlang:get({VehicleProperties, '$class'})):getVelocityProperties(VehicleProperties)))),
        ImpactVelocityY = ((fun(Target_N66876) -> (erlang:get({Target_N66876, '$class'})):getUnscaled(Target_N66876) end)((fun(Target_N66883) -> (erlang:get({Target_N66883, '$class'})):getVelocityYBasicDecimalP(Target_N66883) end)((erlang:get({OwnerVehicleProperties, '$class'})):getVelocityProperties(OwnerVehicleProperties))) - (fun(Target_N66908) -> (erlang:get({Target_N66908, '$class'})):getUnscaled(Target_N66908) end)((fun(Target_N66915) -> (erlang:get({Target_N66915, '$class'})):getVelocityYBasicDecimalP(Target_N66915) end)((erlang:get({VehicleProperties, '$class'})):getVelocityProperties(VehicleProperties)))),
        case (ImpactVelocityX =/= 0) of
            true ->
            erlang:put({This, 'halfImpactVelocityX_pCollidableVehicleBehavior'}, ((ImpactVelocityX bsr 1))),
            (fun(Target_N67029) -> (erlang:get({Target_N67029, '$class'})):addlong(Target_N67029, erlang:get({This, 'halfImpactVelocityX_pCollidableVehicleBehavior'})) end)((fun(Target_N67036) -> (erlang:get({Target_N67036, '$class'})):getVelocityXBasicDecimalP(Target_N67036) end)((erlang:get({OwnerVehicleProperties, '$class'})):getVelocityProperties(OwnerVehicleProperties))),
            (fun(Target_N67079) -> (erlang:get({Target_N67079, '$class'})):addlong(Target_N67079, erlang:get({This, 'halfImpactVelocityX_pCollidableVehicleBehavior'})) end)((fun(Target_N67086) -> (erlang:get({Target_N67086, '$class'})):getVelocityXBasicDecimalP(Target_N67086) end)((erlang:get({VehicleProperties, '$class'})):getVelocityProperties(VehicleProperties)));
            false ->
            ok
        end,
        case (ImpactVelocityY =/= 0) of
            true ->
            erlang:put({This, 'halfImpactVelocityY_pCollidableVehicleBehavior'}, ((ImpactVelocityY bsr 1))),
            (fun(Target_N67209) -> (erlang:get({Target_N67209, '$class'})):addlong(Target_N67209, erlang:get({This, 'halfImpactVelocityY_pCollidableVehicleBehavior'})) end)((fun(Target_N67216) -> (erlang:get({Target_N67216, '$class'})):getVelocityYBasicDecimalP(Target_N67216) end)((erlang:get({OwnerVehicleProperties, '$class'})):getVelocityProperties(OwnerVehicleProperties))),
            (fun(Target_N67259) -> (erlang:get({Target_N67259, '$class'})):addlong(Target_N67259, erlang:get({This, 'halfImpactVelocityY_pCollidableVehicleBehavior'})) end)((fun(Target_N67266) -> (erlang:get({Target_N67266, '$class'})):getVelocityXBasicDecimalP(Target_N67266) end)((erlang:get({VehicleProperties, '$class'})):getVelocityProperties(VehicleProperties)));
            false ->
            ok
        end,
        (erlang:get({This, '$class'})):collideFriction(This, OwnerVehicleLayerInterface),
        (erlang:get({This, '$class'})):collideFriction(This, VehiclePropertiesCompositeInterface),
        erlang:put({This, totalImpactVelocity}, (ImpactVelocityX + ImpactVelocityY)).

collideFriction(This, VehiclePropertiesCompositeInterface) ->
        VehicleFrictionProperties = (fun(Target_N67504) -> (erlang:get({Target_N67504, '$class'})):getVehicleFrictionProperties(Target_N67504) end)((erlang:get({VehiclePropertiesCompositeInterface, '$class'})):getVehicleProperties(VehiclePropertiesCompositeInterface)),
        (fun(Target_N67547) -> (erlang:get({Target_N67547, '$class'})):friction(Target_N67547, (fun(Target_N67580) -> (erlang:get({Target_N67580, '$class'})):getVelocityProperties(Target_N67580) end)((erlang:get({VehiclePropertiesCompositeInterface, '$class'})):getVehicleProperties(VehiclePropertiesCompositeInterface)), (erlang:get({VehicleFrictionProperties, '$class'})):getCrashFrictionNominator(VehicleFrictionProperties)) end)((fun(Target_N67554) -> (erlang:get({Target_N67554, '$class'})):getVehicleFrictionProperties(Target_N67554) end)((erlang:get({VehiclePropertiesCompositeInterface, '$class'})):getVehicleProperties(VehiclePropertiesCompositeInterface))).

