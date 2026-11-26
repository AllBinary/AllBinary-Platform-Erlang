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
% package org.allbinary.layer
% import org.allbinary.string.CommonStrings

-module('LayerProcessor').
-allbinary_package('org.allbinary.layer').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
% implements LayerProcessorInterface
-allbinary_implements(['LayerProcessorInterface']).

init_fields(This) ->
    erlang:put({This, commonStrings}, 'CommonStrings':getInstance()),
    allbinary_java:init_field(This, layerManager, undefined),
    ok.


new(LayerManager) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, LayerManager),
    This.

'$init'(This, LayerManager) ->
    init_fields(This),
        erlang:put({This, layerManager}, LayerManager).

% throws Exception
processAt(This, AllBinaryLayerManager, LayerInterface, Index) when is_integer(Index) ->
        erlang:error({'Exception', erlang:get({erlang:get({This, commonStrings}), 'NOT_IMPLEMENTED'})}).

% throws Exception
isProcessorLayer(This, LayerInterface) ->
        erlang:error({'Exception', erlang:get({erlang:get({This, commonStrings}), 'NOT_IMPLEMENTED'})}).

getLayerManager(This) ->
        erlang:get({This, layerManager}).

% throws Exception
process(This, AllBinaryLayerManager) ->
        LayerManager = (erlang:get({This, '$class'})):getLayerManager(This),
        Size = (erlang:get({LayerManager, '$class'})):getSize(LayerManager),
        lists:foreach(fun(Index) ->
            (erlang:get({This, '$class'})):processAt(This, AllBinaryLayerManager, (erlang:get({LayerManager, '$class'})):getLayerAt(LayerManager, Index), Index)
        end, lists:seq(0, Size - 1)).

