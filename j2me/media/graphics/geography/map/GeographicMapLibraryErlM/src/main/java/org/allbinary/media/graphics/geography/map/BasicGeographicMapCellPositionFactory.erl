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
% package org.allbinary.media.graphics.geography.map
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.game.layer.AllBinaryTiledLayer
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.string.CommonSeps

-module('BasicGeographicMapCellPositionFactory').
-allbinary_package('org.allbinary.media.graphics.geography.map').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

init_fields(This) ->
    erlang:put({This, logUtil}, 'LogUtil':getInstance()),
    allbinary_java:init_field(This, geographicMapCellPositionArray, undefined),
    allbinary_java:init_field(This, geographicMapInterface, undefined),
    allbinary_java:init_field(This, geographicMapCellPositionFactoryInterface, undefined),
    allbinary_java:init_field(This, 'columns_pBasicGeographicMapCellPositionFactory', 0),
    allbinary_java:init_field(This, 'rows_pBasicGeographicMapCellPositionFactory', 0),
    allbinary_java:init_field(This, 'tiledLayer_pBasicGeographicMapCellPositionFactory', undefined),
    ok.


new(GeographicMapInterface) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, GeographicMapInterface),
    This.

'$init'(This, GeographicMapInterface) ->
    init_fields(This),
        erlang:put({This, geographicMapInterface}, GeographicMapInterface),
        erlang:put({This, geographicMapCellPositionFactoryInterface}, (fun(Target_N66023) -> (erlang:get({Target_N66023, '$class'})):getGeographicMapCellPositionFactoryInterface(Target_N66023) end)(erlang:get({This, geographicMapInterface}))),
        erlang:put({This, 'tiledLayer_pBasicGeographicMapCellPositionFactory'}, (fun(Target_N66062) -> (erlang:get({Target_N66062, '$class'})):getAllBinaryTiledLayer(Target_N66062) end)(erlang:get({This, geographicMapInterface}))),
        erlang:put({This, 'columns_pBasicGeographicMapCellPositionFactory'}, (fun(Target_N66101) -> (erlang:get({Target_N66101, '$class'})):getColumns(Target_N66101) end)(erlang:get({This, 'tiledLayer_pBasicGeographicMapCellPositionFactory'}))),
        erlang:put({This, 'rows_pBasicGeographicMapCellPositionFactory'}, (fun(Target_N66140) -> (erlang:get({Target_N66140, '$class'})):getRows(Target_N66140) end)(erlang:get({This, 'tiledLayer_pBasicGeographicMapCellPositionFactory'}))),
        erlang:put({This, geographicMapCellPositionArray}, array:new(erlang:get({This, 'rows_pBasicGeographicMapCellPositionFactory'}), {default, array:new(erlang:get({This, 'columns_pBasicGeographicMapCellPositionFactory'}), {default, undefined})})),
        (erlang:get({This, '$class'})):init(This).

% throws Exception
init(This) ->
        TiledLayer = erlang:get({This, 'tiledLayer_pBasicGeographicMapCellPositionFactory'}),
        Columns = (erlang:get({This, '$class'})):getColumns(This),
        Rows = (erlang:get({This, '$class'})):getRows(This),
        Width = (erlang:get({TiledLayer, '$class'})):getCellWidth(TiledLayer),
        Height = (erlang:get({TiledLayer, '$class'})):getCellHeight(TiledLayer),
        lists:foreach(fun(Column) ->
            lists:foreach(fun(Row) ->
                (erlang:get({This, '$class'})):createInstance(This, Column, Row, Width, Height)
            end, allbinary_java:seq(0, Rows - 1))
        end, allbinary_java:seq(0, Columns - 1)).

% throws Exception
visit(This, GeographicMapCelPositionFactoryInitVisitorInterface) ->
        TiledLayer = erlang:get({This, 'tiledLayer_pBasicGeographicMapCellPositionFactory'}),
        Columns = (erlang:get({This, '$class'})):getColumns(This),
        Rows = (erlang:get({This, '$class'})):getRows(This),
        try
            erlang:put({local, ?MODULE, 'N66758', cellPosition}, undefined),
            lists:foreach(fun(Column) ->
                lists:foreach(fun(Row) ->
                    erlang:put({local, ?MODULE, 'N66758', cellPosition}, (erlang:get({This, '$class'})):getAt(This, Column, Row)),
                    (erlang:get({GeographicMapCelPositionFactoryInitVisitorInterface, '$class'})):visit(GeographicMapCelPositionFactoryInitVisitorInterface, TiledLayer, erlang:get({local, ?MODULE, 'N66758', cellPosition}))
                end, allbinary_java:seq(0, Rows - 1))
            end, allbinary_java:seq(0, Columns - 1))
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            CommonSeps = 'CommonSeps':getInstance(),
            (fun(Target_N67239) -> (erlang:get({Target_N67239, '$class'})):put(Target_N67239, (fun(Target_N67259) -> (erlang:get({Target_N67259, '$class'})):toString(Target_N67259) end)((fun(Target_N67266) -> (erlang:get({Target_N67266, '$class'})):append(Target_N67266, erlang:get({CommonSeps, 'BRACKET_CLOSE'})) end)((fun(Target_N67273) -> (erlang:get({Target_N67273, '$class'})):appendint(Target_N67273, Columns) end)((fun(Target_N67280) -> (erlang:get({Target_N67280, '$class'})):append(Target_N67280, erlang:get({CommonSeps, 'BRACKET_OPEN'})) end)((fun(Target_N67287) -> (erlang:get({Target_N67287, '$class'})):append(Target_N67287, erlang:get({CommonSeps, 'BRACKET_CLOSE'})) end)((fun(Target_N67294) -> (erlang:get({Target_N67294, '$class'})):appendint(Target_N67294, Rows) end)((fun(Target_N67301) -> (erlang:get({Target_N67301, '$class'})):append(Target_N67301, erlang:get({CommonSeps, 'BRACKET_OPEN'})) end)('StringMaker':new()))))))), This, "visit", E) end)(erlang:get({This, logUtil})),
            erlang:error(E)
        end.

% throws Exception
getAt(This, I_column, I_row) when is_integer(I_column), is_integer(I_row) ->
        array:get(I_column, array:get(I_row, erlang:get({This, geographicMapCellPositionArray}))).

% throws Exception
getInstance(This, AnotherMapGeographicMapCellPosition) ->
        (erlang:get({This, '$class'})):getAt(This, (erlang:get({AnotherMapGeographicMapCellPosition, '$class'})):getColumn(AnotherMapGeographicMapCellPosition), (erlang:get({AnotherMapGeographicMapCellPosition, '$class'})):getRow(AnotherMapGeographicMapCellPosition)).

% throws Exception
createInstance(This, I_column, I_row, Width, Height) when is_integer(I_column), is_integer(I_row), is_integer(Width), is_integer(Height) ->
        erlang:put({local, ?MODULE, 'N67777', cellPositionCanBeNull}, array:get(I_column, array:get(I_row, erlang:get({This, geographicMapCellPositionArray})))),
        case (erlang:get({local, ?MODULE, 'N67777', cellPositionCanBeNull}) =:= undefined) of
            true ->
            erlang:put({local, ?MODULE, 'N67777', cellPositionCanBeNull}, (fun(Target_N67890) -> (erlang:get({Target_N67890, '$class'})):getInstance(Target_N67890, erlang:get({This, geographicMapInterface}), I_column, I_row, erlang:get({This, 'columns_pBasicGeographicMapCellPositionFactory'}), erlang:get({This, 'rows_pBasicGeographicMapCellPositionFactory'}), Width, Height) end)(erlang:get({This, geographicMapCellPositionFactoryInterface}))),
            erlang:put({This, geographicMapCellPositionArray}, array:set(I_row, array:set(I_column, erlang:get({local, ?MODULE, 'N67777', cellPositionCanBeNull}), array:get(I_row, erlang:get({This, geographicMapCellPositionArray}))), erlang:get({This, geographicMapCellPositionArray})));
            false -> ok
        end,
        erlang:get({local, ?MODULE, 'N67777', cellPositionCanBeNull}).

getColumns(This) ->
        erlang:get({This, 'columns_pBasicGeographicMapCellPositionFactory'}).

getRows(This) ->
        erlang:get({This, 'rows_pBasicGeographicMapCellPositionFactory'}).

