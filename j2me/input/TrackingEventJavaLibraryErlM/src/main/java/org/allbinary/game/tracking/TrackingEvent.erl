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
% package org.allbinary.game.tracking
% import org.allbinary.layer.AllBinaryLayer
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.logic.util.event.AllBinaryEventObject

-module('TrackingEvent').
-allbinary_package('org.allbinary.game.tracking').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['AllBinaryEventObject']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('AllBinaryEventObject', Function, Arguments).

init_fields(This) ->
    erlang:put({This, layerInterface}, erlang:get(allbinary_java:static_key('AllBinaryLayer', 'NULL_ALLBINARY_LAYER'))),
    ok.


new(AllBinaryLayerInterface) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, AllBinaryLayerInterface),
    This.

'$init'(This, AllBinaryLayerInterface) ->
        'AllBinaryEventObject':'$init'(This, AllBinaryLayerInterface),
        init_fields(This),
        case (AllBinaryLayerInterface =/= 'TrackingEventHandler':getInstance()) of
            true ->
            (erlang:get({This, '$class'})):setLayerInterface(This, AllBinaryLayerInterface);
            false -> ok
        end.

init(This, AnyType) ->
        (erlang:get({This, '$class'})):setSource(This, AnyType).

getLayerInterface(This) ->
        erlang:get({This, layerInterface}).

setLayerInterface(This, LayerInterface) ->
        erlang:put({This, layerInterface}, LayerInterface).

setLayerInterfaceForCircularStaticPool(This, LayerInterface) ->
        erlang:put({This, layerInterface}, LayerInterface).

toString(This) ->
        StringBuffer = 'StringMaker':new(),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, "TrackingEvent: \n"),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, "LayerInterface: "),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, (fun(Target_N66249) -> (erlang:get({Target_N66249, '$class'})):toString(Target_N66249) end)(erlang:get({This, layerInterface}))),
        (erlang:get({StringBuffer, '$class'})):toString(StringBuffer).

