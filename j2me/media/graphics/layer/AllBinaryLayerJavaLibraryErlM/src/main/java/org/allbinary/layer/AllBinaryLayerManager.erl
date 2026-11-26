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
% import org.allbinary.layer.event.LayerManagerEvent
% import org.allbinary.layer.event.LayerManagerEventHandler

-module('AllBinaryLayerManager').
-allbinary_package('org.allbinary.layer').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['LayerManager']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('LayerManager', Function, Arguments).

init_fields(This) ->
    erlang:put({This, layerManagerEventHandler}, 'LayerManagerEventHandler':getInstance()),
    erlang:put({This, createLayerManagerEvent}, 'LayerManagerEvent':new(This, erlang:get({erlang:get({This, layerManagerEventHandler}), 'CREATE'}))),
    erlang:put({This, deleteLayerManagerEvent}, 'LayerManagerEvent':new(This, erlang:get({erlang:get({This, layerManagerEventHandler}), 'DELETE'}))),
    erlang:put({This, basicLayerProcessorArray}, array:new(0, {default, undefined})),
    ok.


new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
        'LayerManager':'$init'(This, 'LayerManagerNoDebug':getInstance()),
        init_fields(This).

getLayerProcessorArray(This) ->
        erlang:get({This, basicLayerProcessorArray}).

setLayerProcessorArray(This, LayerProcessorArray) when (is_tuple(LayerProcessorArray) orelse LayerProcessorArray =:= undefined) ->
        erlang:put({This, basicLayerProcessorArray}, LayerProcessorArray);
setLayerProcessorArray(This, Argument1) ->
    'LayerManager':setLayerProcessorArray(This, Argument1).

log(This) ->
        Size = array:size(erlang:get({This, basicLayerProcessorArray})),
        lists:foreach(fun(Index) ->
            LayerProcessorInterface = array:get(Index, erlang:get({This, basicLayerProcessorArray}))
        end, lists:seq(0, Size - 1)).

% throws Exception
append(This, LayerInterface) ->
        case (not (erlang:get({This, '$class'})):contains(This, LayerInterface)) of
            true ->
            (erlang:get({This, '$class'})):appendProcessors(This, LayerInterface),
            'LayerManager':append(This, LayerInterface);
            false -> ok
        end.

% throws Exception
appendAt(This, LayerInterface, Index) when is_integer(Index) ->
        case (not (erlang:get({This, '$class'})):contains(This, LayerInterface)) of
            true ->
            (erlang:get({This, '$class'})):appendProcessors(This, LayerInterface),
            'LayerManager':appendAt(This, LayerInterface, Index);
            false -> ok
        end;
appendAt(This, Argument1, Argument2) ->
    'LayerManager':appendAt(This, Argument1, Argument2).

% throws Exception
appendProcessors(This, LayerInterface) ->
        (fun(Target_N66658) -> (erlang:get({Target_N66658, '$class'})):setLayerInterface(Target_N66658, LayerInterface) end)(erlang:get({This, createLayerManagerEvent})),
        (fun(Target_N66696) -> (erlang:get({Target_N66696, '$class'})):fireEvent(Target_N66696, erlang:get({This, createLayerManagerEvent})) end)(erlang:get({This, layerManagerEventHandler})),
        erlang:put({local, ?MODULE, 'N66647', layerProcessorInterface}, undefined),
        erlang:put({local, ?MODULE, 'N66647', index}, array:size(erlang:get({This, basicLayerProcessorArray}))),
        (fun Loop() -> case (begin erlang:put({local, ?MODULE, 'N66647', index}, erlang:get({local, ?MODULE, 'N66647', index}) - 1), erlang:get({local, ?MODULE, 'N66647', index}) end >= 0) of true ->
            erlang:put({local, ?MODULE, 'N66647', layerProcessorInterface}, array:get(erlang:get({local, ?MODULE, 'N66647', index}), erlang:get({This, basicLayerProcessorArray}))),
            case (fun(Target_N66808) -> (erlang:get({Target_N66808, '$class'})):isProcessorLayer(Target_N66808, LayerInterface) end)(erlang:get({local, ?MODULE, 'N66647', layerProcessorInterface})) of
                true ->
                (fun(Target_N66843) -> (erlang:get({Target_N66843, '$class'})):append(Target_N66843, LayerInterface) end)((fun(Target_N66850) -> (erlang:get({Target_N66850, '$class'})):getLayerManager(Target_N66850) end)(erlang:get({local, ?MODULE, 'N66647', layerProcessorInterface})));
                false -> ok
            end,
            Loop();
        false -> ok end end)().

% throws Exception
remove(This, LayerInterface) ->
        (fun(Target_N67026) -> (erlang:get({Target_N67026, '$class'})):setLayerInterface(Target_N67026, LayerInterface) end)(erlang:get({This, deleteLayerManagerEvent})),
        (fun(Target_N67064) -> (erlang:get({Target_N67064, '$class'})):fireDeleteEvent(Target_N67064, erlang:get({This, deleteLayerManagerEvent})) end)(erlang:get({This, layerManagerEventHandler})),
        erlang:put({local, ?MODULE, 'N67015', layerProcessorInterface}, undefined),
        erlang:put({local, ?MODULE, 'N67015', index}, array:size(erlang:get({This, basicLayerProcessorArray}))),
        (fun Loop() -> case (begin erlang:put({local, ?MODULE, 'N67015', index}, erlang:get({local, ?MODULE, 'N67015', index}) - 1), erlang:get({local, ?MODULE, 'N67015', index}) end >= 0) of true ->
            erlang:put({local, ?MODULE, 'N67015', layerProcessorInterface}, array:get(erlang:get({local, ?MODULE, 'N67015', index}), erlang:get({This, basicLayerProcessorArray}))),
            (fun(Target_N67176) -> (erlang:get({Target_N67176, '$class'})):remove(Target_N67176, LayerInterface) end)((fun(Target_N67183) -> (erlang:get({Target_N67183, '$class'})):getLayerManager(Target_N67183) end)(erlang:get({local, ?MODULE, 'N67015', layerProcessorInterface}))),
            Loop();
        false -> ok end end)(),
        'LayerManager':remove(This, LayerInterface).

% throws Exception
process(This) ->
        erlang:put({local, ?MODULE, 'N67378', layerProcessorInterface}, undefined),
        Size = array:size(erlang:get({This, basicLayerProcessorArray})),
        lists:foreach(fun(Index) ->
            erlang:put({local, ?MODULE, 'N67378', layerProcessorInterface}, array:get(Index, erlang:get({This, basicLayerProcessorArray}))),
            (fun(Target_N67506) -> (erlang:get({Target_N67506, '$class'})):process(Target_N67506, This) end)(erlang:get({local, ?MODULE, 'N67378', layerProcessorInterface}))
        end, lists:seq(0, Size - 1)).

% throws Exception
cleanup(This) ->
        erlang:put({local, ?MODULE, 'N67631', layerProcessorInterface}, undefined),
        Size = array:size(erlang:get({This, basicLayerProcessorArray})),
        lists:foreach(fun(Index) ->
            erlang:put({local, ?MODULE, 'N67631', layerProcessorInterface}, array:get(Index, erlang:get({This, basicLayerProcessorArray}))),
            (fun(Target_N67763) -> (erlang:get({Target_N67763, '$class'})):cleanup(Target_N67763) end)((fun(Target_N67770) -> (erlang:get({Target_N67770, '$class'})):getLayerManager(Target_N67770) end)(erlang:get({local, ?MODULE, 'N67631', layerProcessorInterface})))
        end, lists:seq(0, Size - 1)),
        'LayerManager':cleanup(This).

