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
% import org.allbinary.game.ag.life.Life
% import org.allbinary.game.ag.life.LifeInterfaceCompositeInterface
% import org.allbinary.layer.AllBinaryLayer
% import org.allbinary.layer.AllBinaryLayerCircularPool
% import org.allbinary.layer.AllBinaryLayerFactoryInterface

-module('LifeLayerCircularStaticPool').
-allbinary_package('org.allbinary.game.ag.layer.pickup.life').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['AllBinaryLayerCircularPool']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('AllBinaryLayerCircularPool', Function, Arguments).

init_fields(This) ->
    ok.


new(AllbinaryLayerFactoryInterface, Total) when is_integer(Total) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, AllbinaryLayerFactoryInterface, Total),
    This.

'$init'(This, AllbinaryLayerFactoryInterface, Total) when is_integer(Total) ->
    'AllBinaryLayerCircularPool':'$init'(This),
    init_fields(This),
        'AllBinaryLayerCircularPool':initAllBinaryLayerCircularPool(This, AllbinaryLayerFactoryInterface, Total).

% throws Exception
visit(This, SourceLayerInterface) ->
        LifeLayer = (erlang:get({This, '$class'})):getNextInstance(This),
        LifeInterfaceCompositeInterface = SourceLayerInterface,
        LifeInterface = (erlang:get({LifeInterfaceCompositeInterface, '$class'})):getLifeInterface(LifeInterfaceCompositeInterface),
        (erlang:get({LifeLayer, '$class'})):visit(LifeLayer, LifeInterface).

