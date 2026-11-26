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
% package org.allbinary.game.layer.drop
% import org.allbinary.layer.AllBinaryLayer
% import org.allbinary.layer.AllBinaryLayerManager
% import org.allbinary.layer.BasicLayerProcessor
% import org.allbinary.util.BasicArrayList

-module('DropLayerProcessor').
-allbinary_package('org.allbinary.game.layer.drop').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['BasicLayerProcessor']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('BasicLayerProcessor', Function, Arguments).

static_init() ->
    erlang:put({?MODULE, 'LAYER_PROCESSOR'}, 'DropLayerProcessor':new()),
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
    'BasicLayerProcessor':'$init'(This),
    init_fields(This),
        ok.

getInstance() ->
        erlang:get(allbinary_java:static_key('DropLayerProcessor', 'LAYER_PROCESSOR')).

% throws Exception
process(This, AllBinaryLayerManager) ->
        List = (erlang:get({This, '$class'})):getList(This),
        Size = (erlang:get({List, '$class'})):size(List),
        erlang:put({local, ?MODULE, 'N65821', layerInterface}, undefined),
        erlang:put({local, ?MODULE, 'N65821', dropLayerInterface}, undefined),
        lists:foreach(fun(Index) ->
            erlang:put({local, ?MODULE, 'N65821', layerInterface}, array:get(Index, erlang:get({List, objectArray}))),
            erlang:put({local, ?MODULE, 'N65821', dropLayerInterface}, erlang:get({local, ?MODULE, 'N65821', layerInterface})),
            erlang:put({local, ?MODULE, 'N65821', layerInterface}, (fun(Target_N66098) -> (erlang:get({Target_N66098, '$class'})):getDroppedLayer(Target_N66098) end)(erlang:get({local, ?MODULE, 'N65821', dropLayerInterface}))),
            (erlang:get({AllBinaryLayerManager, '$class'})):append(AllBinaryLayerManager, erlang:get({local, ?MODULE, 'N65821', layerInterface}))
        end, lists:seq(0, Size - 1)),
        (erlang:get({List, '$class'})):clear(List).

