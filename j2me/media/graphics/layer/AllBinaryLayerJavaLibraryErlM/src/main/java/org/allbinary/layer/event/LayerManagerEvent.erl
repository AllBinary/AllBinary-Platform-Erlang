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
% package org.allbinary.layer.event
% import org.allbinary.layer.AllBinaryLayer
% import org.allbinary.layer.LayerManager
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.logic.util.event.AllBinaryEventObject

-module('LayerManagerEvent').
-allbinary_package('org.allbinary.layer.event').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['AllBinaryEventObject']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('AllBinaryEventObject', Function, Arguments).

init_fields(This) ->
    erlang:put({This, layerInterface}, erlang:get(allbinary_java:static_key('AllBinaryLayer', 'NULL_ALLBINARY_LAYER'))),
    allbinary_java:init_field(This, crud, undefined),
    ok.


new(LayerManager, Crud) when (is_list(Crud) orelse Crud =:= undefined) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, LayerManager, Crud),
    This.

'$init'(This, LayerManager, Crud) when (is_list(Crud) orelse Crud =:= undefined) ->
        'AllBinaryEventObject':'$init'(This, LayerManager),
        init_fields(This),
        erlang:put({This, crud}, Crud).

getLayerInterface(This) ->
        erlang:get({This, layerInterface}).

setLayerInterface(This, LayerInterface) ->
        erlang:put({This, layerInterface}, LayerInterface).

toString(This) ->
        StringBuffer = 'StringMaker':new(),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, "LayerManagerEvent: \n"),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, "LayerInterface: "),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, (fun(Target_N66139) -> (erlang:get({Target_N66139, '$class'})):toString(Target_N66139) end)((erlang:get({This, '$class'})):getLayerInterface(This))),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, "\nCRUD: "),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({This, crud})),
        (erlang:get({StringBuffer, '$class'})):toString(StringBuffer).

