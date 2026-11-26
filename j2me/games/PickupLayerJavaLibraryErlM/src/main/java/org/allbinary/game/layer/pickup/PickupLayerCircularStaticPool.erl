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
% import org.allbinary.layer.AllBinaryLayerCircularPool

-module('PickupLayerCircularStaticPool').
-allbinary_package('org.allbinary.game.layer.pickup').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['AllBinaryLayerCircularPool']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('AllBinaryLayerCircularPool', Function, Arguments).

static_init() ->
    erlang:put({?MODULE, 'SINGLETON'}, 'PickupLayerCircularStaticPool':new()),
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
    'AllBinaryLayerCircularPool':'$init'(This),
    init_fields(This),
        ok.

getInstance() ->
        erlang:get(allbinary_java:static_key('PickupLayerCircularStaticPool', 'SINGLETON')).

% throws Exception
getInstanceXYZ(This, PickedUpLayerInterfaceFactoryInterface, X, Y, Z) when is_integer(X), is_integer(Y), is_integer(Z) ->
        PickupLayer = (erlang:get({This, '$class'})):getNextInstance(This),
        (erlang:get({PickupLayer, '$class'})):initXYZ(PickupLayer, X, Y, Z),
        (erlang:get({PickupLayer, '$class'})):init(PickupLayer, PickedUpLayerInterfaceFactoryInterface, (erlang:get({PickedUpLayerInterfaceFactoryInterface, '$class'})):getAnimationInterface(PickedUpLayerInterfaceFactoryInterface)),
        PickupLayer;
getInstanceXYZ(This, Argument1, Argument2, Argument3, Argument4) ->
    'AllBinaryLayerCircularPool':getInstanceXYZ(This, Argument1, Argument2, Argument3, Argument4).

