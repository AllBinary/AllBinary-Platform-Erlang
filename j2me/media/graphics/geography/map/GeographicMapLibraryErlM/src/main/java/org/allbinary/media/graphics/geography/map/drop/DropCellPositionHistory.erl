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
% package org.allbinary.media.graphics.geography.map.drop
% import org.allbinary.util.BasicArrayList
% import org.allbinary.util.BasicArrayListD
% import org.allbinary.graphics.CellPosition
% import org.allbinary.graphics.CellPositionFactory
% import org.allbinary.layer.AllBinaryLayer

-module('DropCellPositionHistory').
-allbinary_package('org.allbinary.media.graphics.geography.map.drop').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

static_init() ->
    erlang:put({?MODULE, 'SINGLETON'}, 'DropCellPositionHistory':new()),
    ok.

init_fields(This) ->
    erlang:put({This, 'cellPositionFactory_pDropCellPositionHistory'}, 'CellPositionFactory':getInstance()),
    erlang:put({This, 'positionList_pDropCellPositionHistory'}, 'BasicArrayListD':new()),
    erlang:put({This, 'layerList_pDropCellPositionHistory'}, 'BasicArrayListD':new()),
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
        erlang:get(allbinary_java:static_key('DropCellPositionHistory', 'SINGLETON')).

add(This, CellPosition, LayerInterface) ->
        (fun(Target_N65976) -> (erlang:get({Target_N65976, '$class'})):add(Target_N65976, CellPosition) end)(erlang:get({This, 'positionList_pDropCellPositionHistory'})),
        (fun(Target_N66010) -> (erlang:get({Target_N66010, '$class'})):add(Target_N66010, LayerInterface) end)(erlang:get({This, 'layerList_pDropCellPositionHistory'})).

addAll(This, List, LayerInterface) ->
        lists:foreach(fun(Index) ->
            (erlang:get({This, '$class'})):add(This, (erlang:get({List, '$class'})):get(List, Index), LayerInterface)
        end, allbinary_java:seq(((erlang:get({List, '$class'})):size(List) - 1), 0, -1)).

remove(This, CellPosition) ->
        Index = (fun(Target_N66360) -> (erlang:get({Target_N66360, '$class'})):indexOf(Target_N66360, CellPosition) end)(erlang:get({This, 'positionList_pDropCellPositionHistory'})),
        case (Index >= 0) of
            true ->
            (fun(Target_N66430) -> (erlang:get({Target_N66430, '$class'})):removeAt(Target_N66430, Index) end)(erlang:get({This, 'positionList_pDropCellPositionHistory'})),
            (fun(Target_N66464) -> (erlang:get({Target_N66464, '$class'})):removeAt(Target_N66464, Index) end)(erlang:get({This, 'layerList_pDropCellPositionHistory'}));
            false -> ok
        end.

removeAll(This, LayerInterface) ->
        erlang:put({local, ?MODULE, 'N66542', index}, 0),
        (fun Loop() -> case (erlang:get({local, ?MODULE, 'N66542', index}) =/= (-1)) of true ->
            erlang:put({local, ?MODULE, 'N66542', index}, (fun(Target_N66600) -> (erlang:get({Target_N66600, '$class'})):indexOf(Target_N66600, LayerInterface) end)(erlang:get({This, 'layerList_pDropCellPositionHistory'}))),
            case (erlang:get({local, ?MODULE, 'N66542', index}) >= 0) of
                true ->
                (fun(Target_N66660) -> (erlang:get({Target_N66660, '$class'})):removeAt(Target_N66660, erlang:get({local, ?MODULE, 'N66542', index})) end)(erlang:get({This, 'positionList_pDropCellPositionHistory'})),
                (fun(Target_N66694) -> (erlang:get({Target_N66694, '$class'})):removeAt(Target_N66694, erlang:get({local, ?MODULE, 'N66542', index})) end)(erlang:get({This, 'layerList_pDropCellPositionHistory'}));
                false -> ok
            end,
            Loop();
        false -> ok end end)().

clear(This) ->
        (fun(Target_N66808) -> (erlang:get({Target_N66808, '$class'})):clear(Target_N66808) end)(erlang:get({This, 'positionList_pDropCellPositionHistory'})),
        (fun(Target_N66831) -> (erlang:get({Target_N66831, '$class'})):clear(Target_N66831) end)(erlang:get({This, 'layerList_pDropCellPositionHistory'})).

isCellPositionWithDrop(This, CellPosition) ->
        (fun(Target_N66879) -> (erlang:get({Target_N66879, '$class'})):contains(Target_N66879, CellPosition) end)(erlang:get({This, 'positionList_pDropCellPositionHistory'})).

anyCellPositionWithDrop(This, List) ->
        try
        lists:foreach(fun(Index) ->
            case (erlang:get({This, '$class'})):isCellPositionWithDrop(This, (erlang:get({List, '$class'})):get(List, Index)) of
                true ->
                throw({'$return', true});
                false -> ok
            end
        end, allbinary_java:seq(((erlang:get({List, '$class'})):size(List) - 1), 0, -1)),
        false
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

getCellPositionWithDrop(This, List) ->
        try
        erlang:put({local, ?MODULE, 'N67179', cellPosition}, undefined),
        lists:foreach(fun(Index) ->
            erlang:put({local, ?MODULE, 'N67179', cellPosition}, (erlang:get({List, '$class'})):get(List, Index)),
            case (erlang:get({This, '$class'})):isCellPositionWithDrop(This, erlang:get({local, ?MODULE, 'N67179', cellPosition})) of
                true ->
                throw({'$return', erlang:get({local, ?MODULE, 'N67179', cellPosition})});
                false -> ok
            end
        end, allbinary_java:seq(((erlang:get({List, '$class'})):size(List) - 1), 0, -1)),
        erlang:get({erlang:get({This, 'cellPositionFactory_pDropCellPositionHistory'}), 'NONE'})
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

getLayerInterface(This, CellPosition) ->
        try
        Index = (fun(Target_N67497) -> (erlang:get({Target_N67497, '$class'})):indexOf(Target_N67497, CellPosition) end)(erlang:get({This, 'positionList_pDropCellPositionHistory'})),
        case (Index >= 0) of
            true ->
            throw({'$return', (fun(Target_N67597) -> (erlang:get({Target_N67597, '$class'})):get(Target_N67597, Index) end)(erlang:get({This, 'layerList_pDropCellPositionHistory'}))});
            false ->
            throw({'$return', erlang:get(allbinary_java:static_key('AllBinaryLayer', 'NULL_ALLBINARY_LAYER'))})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

