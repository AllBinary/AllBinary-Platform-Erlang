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
% package org.allbinary.game.ag.layer.pickup.life
% import org.allbinary.animation.FeaturedAnimationInterfaceFactoryInterfaceFactory
% import org.allbinary.game.layer.pickup.CountedPickedUpLayerInterfaceFactory
% import org.allbinary.game.layer.pickup.IconLayerFactory
% import org.allbinary.game.layer.pickup.PickedUpLayerInterfaceFactory
% import org.allbinary.game.layer.pickup.PickedUpLayerInterfaceFactoryInterface
% import org.allbinary.game.layer.pickup.PickedUpLayerTypeFactory
% import org.allbinary.game.layer.pickup.PickupProcessorInterface
% import org.allbinary.layer.AllBinaryLayer

-module('LifePickedUpLayerInterfaceFactory').
-allbinary_package('org.allbinary.game.ag.layer.pickup.life').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
% implements PickupProcessorInterface
-allbinary_super(['PickedUpLayerInterfaceFactory']).
-allbinary_implements(['PickupProcessorInterface']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('PickedUpLayerInterfaceFactory', Function, Arguments).

static_init() ->
    erlang:put({?MODULE, pickedUpLayerInterfaceFactoryInterface}, erlang:get(allbinary_java:static_key('CountedPickedUpLayerInterfaceFactory', 'NULL_COUNTED_PICKUP_LAYER_FACTORY'))),
    ok.

init_fields(This) ->
    erlang:put({This, pool}, 'LifeLayerCircularStaticPool':new('LifeLayerFactory':new(), 1)),
    ok.


% throws Exception
init() ->
        erlang:put(allbinary_java:static_key('LifePickedUpLayerInterfaceFactory', pickedUpLayerInterfaceFactoryInterface), 'LifePickedUpLayerInterfaceFactory':new()).

new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
        'PickedUpLayerInterfaceFactory':'$init'(This, erlang:get({'PickedUpLayerTypeFactory':getInstance(), 'LIFE'}), 'IconLayerFactory':getInstance((fun(Target_N66123) -> (erlang:get({Target_N66123, '$class'})):getInstance(Target_N66123, 0) end)((fun(Target_N66130) -> (erlang:get({Target_N66130, '$class'})):get(Target_N66130, erlang:get({'LifeResources':getInstance(), 'RESOURCE'})) end)('FeaturedAnimationInterfaceFactoryInterfaceFactory':getInstance())), 10, 10), (fun(Target_N66199) -> (erlang:get({Target_N66199, '$class'})):getInstance(Target_N66199, 0) end)((fun(Target_N66206) -> (erlang:get({Target_N66206, '$class'})):get(Target_N66206, erlang:get({'LifeResources':getInstance(), 'RESOURCE'})) end)('FeaturedAnimationInterfaceFactoryInterfaceFactory':getInstance()))),
        init_fields(This).

getTotal(This) ->
        1.

getInstance() ->
        erlang:get(allbinary_java:static_key('LifePickedUpLayerInterfaceFactory', pickedUpLayerInterfaceFactoryInterface)).

% throws Exception
process(This, SourceLayerInterface) ->
        (fun(Target_N66391) -> (erlang:get({Target_N66391, '$class'})):visit(Target_N66391, SourceLayerInterface) end)(erlang:get({This, pool})).

