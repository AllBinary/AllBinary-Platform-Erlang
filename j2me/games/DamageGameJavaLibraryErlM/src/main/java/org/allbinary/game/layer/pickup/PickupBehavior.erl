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
% package org.allbinary.game.layer.pickup
% import org.allbinary.game.health.HealthInterfaceCompositeInterface
% import org.allbinary.game.layer.CollidableCompositeLayer
% import org.allbinary.game.layer.special.CollidableDestroyableDamageableLayer
% import org.allbinary.game.part.CountedLayerInterfaceFactoryPart
% import org.allbinary.game.part.PartInterface
% import org.allbinary.logic.NullUtil
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.logic.communication.log.PreLogUtil
% import org.allbinary.string.CommonStrings

-module('PickupBehavior').
-allbinary_package('org.allbinary.game.layer.pickup').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
% implements PickupBehaviorInterface
-allbinary_implements(['PickupBehaviorInterface']).

static_init() ->
    erlang:put({?MODULE, 'NULL_PICKUP_BEHAVIOR'}, erlang:get({'NullUtil':getInstance(), 'NULL_OBJECT'})),
    ok.

init_fields(This) ->
    erlang:put({This, logUtil}, 'LogUtil':getInstance()),
    allbinary_java:init_field(This, countedIndex, 0),
    allbinary_java:init_field(This, ownerLayerInterface, undefined),
    ok.


getNullInstance() ->
        case (erlang:get(allbinary_java:static_key('PickupBehavior', 'NULL_PICKUP_BEHAVIOR')) =:= erlang:get({'NullUtil':getInstance(), 'NULL_OBJECT'})) of
            true ->
            erlang:put(allbinary_java:static_key('PickupBehavior', 'NULL_PICKUP_BEHAVIOR'), 'PickupBehavior':new('CollidableCompositeLayer':getNullInstance(), 0));
            false -> ok
        end,
        erlang:get(allbinary_java:static_key('PickupBehavior', 'NULL_PICKUP_BEHAVIOR')).

new(OwnerLayerInterface, CountedIndex) when is_integer(CountedIndex) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, OwnerLayerInterface, CountedIndex),
    This.

'$init'(This, OwnerLayerInterface, CountedIndex) when is_integer(CountedIndex) ->
    init_fields(This),
        erlang:put({This, ownerLayerInterface}, OwnerLayerInterface),
        erlang:put({This, countedIndex}, CountedIndex).

doPickup(This, PickupProcessorInterface) ->
        try
            HealthInterfaceCompositeInterface = erlang:get({This, ownerLayerInterface}),
            case (fun(Target_N66437) -> (erlang:get({Target_N66437, '$class'})):isAlive(Target_N66437) end)((erlang:get({HealthInterfaceCompositeInterface, '$class'})):getHealthInterface(HealthInterfaceCompositeInterface)) of
                true ->
                (erlang:get({PickupProcessorInterface, '$class'})):process(PickupProcessorInterface, erlang:get({This, ownerLayerInterface}));
                false -> ok
            end
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            CommonStrings = 'CommonStrings':getInstance(),
            (fun(Target_N66572) -> (erlang:get({Target_N66572, '$class'})):put(Target_N66572, erlang:get({CommonStrings, 'EXCEPTION'}), This, "doPickup", E) end)(erlang:get({This, logUtil}))
        end.

doPickupLayer(This, PickupLayerInterface) ->
        try
            PickedUpLayerInterfaceFactoryInterface = (erlang:get({PickupLayerInterface, '$class'})):getPickedUpLayerInterfaceFactoryInterface(PickupLayerInterface),
            PickedUpLayerType = (erlang:get({PickedUpLayerInterfaceFactoryInterface, '$class'})):getPickedUpLayerType(PickedUpLayerInterfaceFactoryInterface),
            PickedUpLayerTypeFactory = 'PickedUpLayerTypeFactory':getInstance(),
            case ((((PickedUpLayerType =:= erlang:get({PickedUpLayerTypeFactory, 'BEAM'})) orelse (PickedUpLayerType =:= erlang:get({PickedUpLayerTypeFactory, 'MINE'}))) orelse (PickedUpLayerType =:= erlang:get({PickedUpLayerTypeFactory, 'PROJECTILE'}))) orelse (PickedUpLayerType =:= erlang:get({PickedUpLayerTypeFactory, 'ENHANCEMENT'}))) of
                true ->
                (erlang:get({This, '$class'})):add(This, PickedUpLayerInterfaceFactoryInterface);
                false ->
                case ((erlang:get({PickedUpLayerInterfaceFactoryInterface, '$class'})):getPickedUpLayerType(PickedUpLayerInterfaceFactoryInterface) =:= erlang:get({PickedUpLayerTypeFactory, 'PART'})) of
                true ->
                CollidableDestroyableDamageableLayer = erlang:get({This, ownerLayerInterface}),
                (erlang:get({CollidableDestroyableDamageableLayer, '$class'})):addPart(CollidableDestroyableDamageableLayer, PickedUpLayerInterfaceFactoryInterface);
                false ->
                case (PickedUpLayerType =:= erlang:get({PickedUpLayerTypeFactory, 'NONE'})) of
                true ->
                ok;
                false ->
                PickupProcessorInterface = PickedUpLayerInterfaceFactoryInterface,
                (erlang:get({This, '$class'})):doPickup(This, PickupProcessorInterface)
            end
            end
            end,
            (erlang:get({PickupLayerInterface, '$class'})):setPickedUp(PickupLayerInterface)
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            CommonStrings = 'CommonStrings':getInstance(),
            'PreLogUtil':putOE(erlang:get({CommonStrings, 'EXCEPTION'}), This, "doPickup", E)
        end.

add(This, CountedPickedUpLayerInterfaceFactoryInterface) ->
        PartIndex = ((erlang:get({CountedPickedUpLayerInterfaceFactoryInterface, '$class'})):getId(CountedPickedUpLayerInterfaceFactoryInterface) + erlang:get({This, countedIndex})),
        (erlang:get({This, '$class'})):addAt(This, CountedPickedUpLayerInterfaceFactoryInterface, PartIndex).

addAt(This, CountedPickedUpLayerInterfaceFactoryInterface, PartIndex) when is_integer(PartIndex) ->
        CollidableDestroyableDamageableLayer = erlang:get({This, ownerLayerInterface}),
        CountedLayerInterfaceFactory = array:get(PartIndex, (erlang:get({CollidableDestroyableDamageableLayer, '$class'})):getPartInterfaceArray(CollidableDestroyableDamageableLayer)),
        (erlang:get({CountedLayerInterfaceFactory, '$class'})):setTotal(CountedLayerInterfaceFactory, ((erlang:get({CountedLayerInterfaceFactory, '$class'})):getTotal(CountedLayerInterfaceFactory) + (erlang:get({CountedPickedUpLayerInterfaceFactoryInterface, '$class'})):getTotal(CountedPickedUpLayerInterfaceFactoryInterface))).

getFirstAvailableCountedLayerInterfaceFactory(This, PickedUpLayerTypeArray) when (is_tuple(PickedUpLayerTypeArray) orelse PickedUpLayerTypeArray =:= undefined) ->
        try
        CollidableDestroyableDamageableLayer = erlang:get({This, ownerLayerInterface}),
        PartInterfaceArray = (erlang:get({CollidableDestroyableDamageableLayer, '$class'})):getPartInterfaceArray(CollidableDestroyableDamageableLayer),
        Size = array:size(PartInterfaceArray),
        erlang:put({local, ?MODULE, 'N67926', nextCountedLayerInterfaceFactory}, undefined),
        erlang:put({local, ?MODULE, 'N67926', countedPickedUpLayerInterfaceFactory}, undefined),
        lists:foreach(fun(Index) ->
            erlang:put({local, ?MODULE, 'N67926', nextCountedLayerInterfaceFactory}, array:get(Index, (erlang:get({CollidableDestroyableDamageableLayer, '$class'})):getPartInterfaceArray(CollidableDestroyableDamageableLayer))),
            erlang:put({local, ?MODULE, 'N67926', countedPickedUpLayerInterfaceFactory}, (fun(Target_N68226) -> (erlang:get({Target_N68226, '$class'})):getCountedPickedUpLayerInterfaceFactory(Target_N68226) end)(erlang:get({local, ?MODULE, 'N67926', nextCountedLayerInterfaceFactory}))),
            erlang:put({local, ?MODULE, 'N67926', index2}, array:size(PickedUpLayerTypeArray)),
            (fun Loop() -> case (begin erlang:put({local, ?MODULE, 'N67926', index2}, erlang:get({local, ?MODULE, 'N67926', index2}) - 1), erlang:get({local, ?MODULE, 'N67926', index2}) end >= 0) of true ->
                case ((fun(Target_N68259) -> (erlang:get({Target_N68259, '$class'})):getPickedUpLayerType(Target_N68259) end)(erlang:get({local, ?MODULE, 'N67926', countedPickedUpLayerInterfaceFactory})) =:= array:get(erlang:get({local, ?MODULE, 'N67926', index2}), PickedUpLayerTypeArray)) of
                    true ->
                    case ((fun(Target_N68308) -> (erlang:get({Target_N68308, '$class'})):getTotal(Target_N68308) end)(erlang:get({local, ?MODULE, 'N67926', nextCountedLayerInterfaceFactory})) > 0) of
                        true ->
                        throw({'$return', erlang:get({local, ?MODULE, 'N67926', nextCountedLayerInterfaceFactory})});
                        false -> ok
                    end;
                    false -> ok
                end,
                Loop();
            false -> ok end end)()
        end, lists:seq(erlang:get({This, countedIndex}), Size - 1)),
        erlang:get(allbinary_java:static_key('CountedLayerInterfaceFactoryPart', 'NULL_COUNTED_LAYER_INTERFACE_FACTORY'))
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

% throws Exception
getCountedLayerInterfaceFactoryForSlot(This, SlotIndex) when is_integer(SlotIndex) ->
        try
        erlang:put({local, ?MODULE, 'N68559', currentSlot}, 0),
        CollidableDestroyableDamageableLayer = erlang:get({This, ownerLayerInterface}),
        PartInterfaceArray = (erlang:get({CollidableDestroyableDamageableLayer, '$class'})):getPartInterfaceArray(CollidableDestroyableDamageableLayer),
        Size = array:size(PartInterfaceArray),
        erlang:put({local, ?MODULE, 'N68559', nextCountedLayerInterfaceFactory}, undefined),
        lists:foreach(fun(Index) ->
            erlang:put({local, ?MODULE, 'N68559', nextCountedLayerInterfaceFactory}, array:get(Index, (erlang:get({CollidableDestroyableDamageableLayer, '$class'})):getPartInterfaceArray(CollidableDestroyableDamageableLayer))),
            case ((fun(Target_N68851) -> (erlang:get({Target_N68851, '$class'})):getTotal(Target_N68851) end)(erlang:get({local, ?MODULE, 'N68559', nextCountedLayerInterfaceFactory})) > 0) of
                true ->
                case (erlang:get({local, ?MODULE, 'N68559', currentSlot}) =:= SlotIndex) of
                    true ->
                    throw({'$return', erlang:get({local, ?MODULE, 'N68559', nextCountedLayerInterfaceFactory})});
                    false ->
                    erlang:put({local, ?MODULE, 'N68559', currentSlot}, erlang:get({local, ?MODULE, 'N68559', currentSlot}) + 1)
                end;
                false -> ok
            end
        end, lists:seq(erlang:get({This, countedIndex}), Size - 1)),
        erlang:get(allbinary_java:static_key('CountedLayerInterfaceFactoryPart', 'NULL_COUNTED_LAYER_INTERFACE_FACTORY'))
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

getCountedIndex(This) ->
        erlang:get({This, countedIndex}).

