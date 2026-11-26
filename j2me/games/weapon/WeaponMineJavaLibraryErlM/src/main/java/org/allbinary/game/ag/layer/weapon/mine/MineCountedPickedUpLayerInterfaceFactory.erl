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
% package org.allbinary.game.ag.layer.weapon.mine
% import org.allbinary.animation.FeaturedAnimationInterfaceFactoryInterfaceFactory
% import org.allbinary.game.combat.weapon.WeaponProperties
% import org.allbinary.game.layer.pickup.CountedPickedUpLayerInterfaceFactory
% import org.allbinary.game.layer.pickup.IconLayerFactory
% import org.allbinary.game.layer.pickup.PickedUpLayerInterfaceFactoryInterface
% import org.allbinary.game.layer.pickup.PickedUpLayerTypeFactory
% import org.allbinary.game.layer.weapon.WeaponLayerCircularPool
% import org.allbinary.game.score.ScoreableInterface
% import org.allbinary.layer.AllBinaryLayer
% import org.allbinary.logic.math.SmallIntegerSingletonFactory
% import org.allbinary.util.ABHashtable

-module('MineCountedPickedUpLayerInterfaceFactory').
-allbinary_package('org.allbinary.game.ag.layer.weapon.mine').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['CountedPickedUpLayerInterfaceFactory']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('CountedPickedUpLayerInterfaceFactory', Function, Arguments).

static_init() ->
    erlang:put({?MODULE, pickedUpLayerInterfaceFactoryInterface}, erlang:get(allbinary_java:static_key('CountedPickedUpLayerInterfaceFactory', 'NULL_COUNTED_PICKUP_LAYER_FACTORY'))),
    ok.

init_fields(This) ->
    erlang:put({This, weaponLayerCircularStaticPool}, 'MineLayerCircularStaticPool':getInstance()),
    erlang:put({This, weaponProperties}, 'WeaponProperties':new((-1), (-1), 0, 8000, 10)),
    erlang:put({This, smallIntegerSingletonFactory}, 'SmallIntegerSingletonFactory':getInstance()),
    ok.


% throws Exception
init() ->
        erlang:put(allbinary_java:static_key('MineCountedPickedUpLayerInterfaceFactory', pickedUpLayerInterfaceFactoryInterface), 'MineCountedPickedUpLayerInterfaceFactory':new()).

new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
        'CountedPickedUpLayerInterfaceFactory':'$init'(This, erlang:get({'PickedUpLayerTypeFactory':getInstance(), 'MINE'}), 'IconLayerFactory':getInstance((fun(Target_N66186) -> (erlang:get({Target_N66186, '$class'})):getInstance(Target_N66186, 0) end)((fun(Target_N66193) -> (erlang:get({Target_N66193, '$class'})):get(Target_N66193, erlang:get({'MineWeaponResources':getInstance(), 'DROP_ICON_RESOURCE'})) end)('FeaturedAnimationInterfaceFactoryInterfaceFactory':getInstance())), 10, 10), (fun(Target_N66262) -> (erlang:get({Target_N66262, '$class'})):getInstance(Target_N66262, 0) end)((fun(Target_N66269) -> (erlang:get({Target_N66269, '$class'})):get(Target_N66269, erlang:get({'MineWeaponResources':getInstance(), 'DROP_RESOURCE'})) end)('FeaturedAnimationInterfaceFactoryInterfaceFactory':getInstance()))),
        init_fields(This).

getInstance() ->
        erlang:get(allbinary_java:static_key('MineCountedPickedUpLayerInterfaceFactory', pickedUpLayerInterfaceFactoryInterface)).

getTotal(This) ->
        3.

% throws Exception
getNextInstance(This, Hashtable, X, Y, Z) when is_integer(X), is_integer(Y), is_integer(Z) ->
        SourceLayerInterface = (erlang:get({Hashtable, '$class'})):get(Hashtable, (fun(Target_N66640) -> (erlang:get({Target_N66640, '$class'})):getAt(Target_N66640, 0) end)(erlang:get({This, smallIntegerSingletonFactory}))),
        Angle = (erlang:get({Hashtable, '$class'})):get(Hashtable, (fun(Target_N66743) -> (erlang:get({Target_N66743, '$class'})):getAt(Target_N66743, 1) end)(erlang:get({This, smallIntegerSingletonFactory}))),
        ScoreableInterface = SourceLayerInterface,
        (fun(Target_N66866) -> (erlang:get({Target_N66866, '$class'})):getInstanceWeaponLayer(Target_N66866, SourceLayerInterface, X, Y, Z, trunc((erlang:get({Angle, '$class'})):intValue(Angle)), 0, erlang:get({This, weaponProperties}), ScoreableInterface) end)(erlang:get({This, weaponLayerCircularStaticPool}));
getNextInstance(This, Argument1, Argument2, Argument3, Argument4) ->
    'CountedPickedUpLayerInterfaceFactory':getNextInstance(This, Argument1, Argument2, Argument3, Argument4).

