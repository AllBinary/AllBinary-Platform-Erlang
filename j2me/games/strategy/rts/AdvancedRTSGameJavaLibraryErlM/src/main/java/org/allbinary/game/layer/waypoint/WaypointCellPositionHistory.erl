% 
% AllBinary Open License Version 1 
% Copyright (c) 2006 AllBinary 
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
% package org.allbinary.game.layer.waypoint
% import org.allbinary.util.BasicArrayList
% import org.allbinary.util.BasicArrayListD
% import org.allbinary.graphics.CellPosition
% import org.allbinary.layer.AllBinaryLayer

-module('WaypointCellPositionHistory').
-allbinary_package('org.allbinary.game.layer.waypoint').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

static_init() ->
    erlang:put({?MODULE, 'SINGLETON'}, 'WaypointCellPositionHistory':new()),
    ok.

init_fields(This) ->
    erlang:put({This, positionList}, 'BasicArrayListD':new()),
    erlang:put({This, layerList}, 'BasicArrayListD':new()),
    ok.

new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    init_fields(This).


getInstance() ->
        erlang:get(allbinary_java:static_key('WaypointCellPositionHistory', 'SINGLETON')).

add(This, CellPosition, LayerInterface) ->
        (fun(Target_N65891) -> (erlang:get({Target_N65891, '$class'})):add(Target_N65891, CellPosition) end)(erlang:get({This, positionList})),
        (fun(Target_N65925) -> (erlang:get({Target_N65925, '$class'})):add(Target_N65925, LayerInterface) end)(erlang:get({This, layerList})).

addList(This, List, LayerInterface) ->
        lists:foreach(fun(Index) ->
            (erlang:get({This, '$class'})):add(This, (erlang:get({List, '$class'})):get(List, Index), LayerInterface)
        end, lists:seq(((erlang:get({List, '$class'})):size(List) - 1), 0, -1)).

remove(This, CellPosition) ->
        Index = (fun(Target_N66247) -> (erlang:get({Target_N66247, '$class'})):indexOf(Target_N66247, CellPosition) end)(erlang:get({This, positionList})),
        case (Index >= 0) of
            true ->
            (fun(Target_N66317) -> (erlang:get({Target_N66317, '$class'})):removeAt(Target_N66317, Index) end)(erlang:get({This, positionList})),
            (fun(Target_N66351) -> (erlang:get({Target_N66351, '$class'})):removeAt(Target_N66351, Index) end)(erlang:get({This, layerList}));
            false -> ok
        end.

removeLayer(This, LayerInterface) ->
        erlang:put({local, ?MODULE, 'N66422', index}, 0),
        (fun Loop() -> case (erlang:get({local, ?MODULE, 'N66422', index}) =/= (-1)) of true ->
            erlang:put({local, ?MODULE, 'N66422', index}, (fun(Target_N66480) -> (erlang:get({Target_N66480, '$class'})):indexOf(Target_N66480, LayerInterface) end)(erlang:get({This, layerList}))),
            case (erlang:get({local, ?MODULE, 'N66422', index}) >= 0) of
                true ->
                (fun(Target_N66540) -> (erlang:get({Target_N66540, '$class'})):removeAt(Target_N66540, erlang:get({local, ?MODULE, 'N66422', index})) end)(erlang:get({This, positionList})),
                (fun(Target_N66574) -> (erlang:get({Target_N66574, '$class'})):removeAt(Target_N66574, erlang:get({local, ?MODULE, 'N66422', index})) end)(erlang:get({This, layerList}));
                false -> ok
            end,
            Loop();
        false -> ok end end)().

clear(This) ->
        (fun(Target_N66681) -> (erlang:get({Target_N66681, '$class'})):clear(Target_N66681) end)(erlang:get({This, positionList})),
        (fun(Target_N66704) -> (erlang:get({Target_N66704, '$class'})):clear(Target_N66704) end)(erlang:get({This, layerList})).

isCellPositionWithDrop(This, CellPosition) ->
        (fun(Target_N66752) -> (erlang:get({Target_N66752, '$class'})):contains(Target_N66752, CellPosition) end)(erlang:get({This, positionList})).

anyCellPositionWithDrop(This, List) ->
        try
        lists:foreach(fun(Index) ->
            case (erlang:get({This, '$class'})):isCellPositionWithDrop(This, (erlang:get({List, '$class'})):get(List, Index)) of
                true ->
                throw({'$return', true});
                false -> ok
            end
        end, lists:seq(((erlang:get({List, '$class'})):size(List) - 1), 0, -1)),
        false
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

getLayerInterface(This, CellPosition) ->
        try
        Index = (fun(Target_N67057) -> (erlang:get({Target_N67057, '$class'})):indexOf(Target_N67057, CellPosition) end)(erlang:get({This, positionList})),
        case (Index >= 0) of
            true ->
            throw({'$return', (fun(Target_N67157) -> (erlang:get({Target_N67157, '$class'})):get(Target_N67157, Index) end)(erlang:get({This, layerList}))});
            false ->
            throw({'$return', erlang:get(allbinary_java:static_key('AllBinaryLayer', 'NULL_ALLBINARY_LAYER'))})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

