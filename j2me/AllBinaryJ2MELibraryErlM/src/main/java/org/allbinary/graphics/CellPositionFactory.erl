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
% package org.allbinary.graphics
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.string.CommonStrings

-module('CellPositionFactory').
-allbinary_package('org.allbinary.graphics').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

static_init() ->
    erlang:put({?MODULE, 'SINGLETON'}, 'CellPositionFactory':new()),
    ok.

init_fields(This) ->
    erlang:put({This, logUtil}, 'LogUtil':getInstance()),
    erlang:put({This, 'NONE'}, 'CellPosition':new((-1), (-1), (-1), (-1))),
    erlang:put({This, cellPositionArray}, array:new(0, {default, array:new(0, {default, undefined})})),
    allbinary_java:init_field(This, columns, 0),
    allbinary_java:init_field(This, rows, 0),
    ok.


getInstance() ->
        erlang:get(allbinary_java:static_key('CellPositionFactory', 'SINGLETON')).

new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    init_fields(This),
        ok.

init(This, Columns, Rows) when is_integer(Columns), is_integer(Rows) ->
        CommonStrings = 'CommonStrings':getInstance(),
        StringBuffer = 'StringMaker':new(),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, "Init: columns: "),
        (erlang:get({StringBuffer, '$class'})):appendint(StringBuffer, Columns),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, " rows: "),
        (erlang:get({StringBuffer, '$class'})):appendint(StringBuffer, Rows),
        (fun(Target_N66267) -> (erlang:get({Target_N66267, '$class'})):putF(Target_N66267, (erlang:get({StringBuffer, '$class'})):toString(StringBuffer), This, erlang:get({CommonStrings, 'INIT'})) end)(erlang:get({This, logUtil})),
        erlang:put({This, cellPositionArray}, array:new(Columns, {default, array:new(Rows, {default, undefined})})),
        erlang:put({This, columns}, Columns),
        erlang:put({This, rows}, Rows),
        lists:foreach(fun(Column) ->
            lists:foreach(fun(Row) ->
                (erlang:get({This, '$class'})):createInstance(This, Column, Row)
            end, lists:seq(0, Rows - 1))
        end, lists:seq(0, Columns - 1)).

getInstanceColRow(This, I_column, I_row) when is_integer(I_column), is_integer(I_row) ->
        try
        try
            throw({'$return', array:get(I_row, array:get(I_column, erlang:get({This, cellPositionArray})))})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            CommonStrings = 'CommonStrings':getInstance(),
            (fun(Target_N66796) -> (erlang:get({Target_N66796, '$class'})):put(Target_N66796, (fun(Target_N66816) -> (erlang:get({Target_N66816, '$class'})):toString(Target_N66816) end)((fun(Target_N66823) -> (erlang:get({Target_N66823, '$class'})):appendint(Target_N66823, I_row) end)((fun(Target_N66830) -> (erlang:get({Target_N66830, '$class'})):append(Target_N66830, " row: ") end)((fun(Target_N66837) -> (erlang:get({Target_N66837, '$class'})):appendint(Target_N66837, I_column) end)((fun(Target_N66844) -> (erlang:get({Target_N66844, '$class'})):append(Target_N66844, " col: ") end)((fun(Target_N66851) -> (erlang:get({Target_N66851, '$class'})):appendint(Target_N66851, (erlang:get({This, '$class'})):getRows(This)) end)((fun(Target_N66858) -> (erlang:get({Target_N66858, '$class'})):append(Target_N66858, " rows: ") end)((fun(Target_N66865) -> (erlang:get({Target_N66865, '$class'})):appendint(Target_N66865, (erlang:get({This, '$class'})):getColumns(This)) end)((fun(Target_N66872) -> (erlang:get({Target_N66872, '$class'})):append(Target_N66872, "columns: ") end)('StringMaker':new()))))))))), This, erlang:get({CommonStrings, 'GET_INSTANCE'}), E) end)(erlang:get({This, logUtil})),
            throw({'$return', erlang:get({This, 'NONE'})})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

createInstance(This, I_column, I_row) when is_integer(I_column), is_integer(I_row) ->
        erlang:put({local, ?MODULE, 'N67096', cellPositionCanBeNull}, array:get(I_row, array:get(I_column, erlang:get({This, cellPositionArray})))),
        case (erlang:get({local, ?MODULE, 'N67096', cellPositionCanBeNull}) =:= undefined) of
            true ->
            erlang:put({local, ?MODULE, 'N67096', cellPositionCanBeNull}, 'CellPosition':new(I_column, I_row, erlang:get({This, columns}), erlang:get({This, rows}))),
            erlang:put({This, cellPositionArray}, array:set(I_column, array:set(I_row, erlang:get({local, ?MODULE, 'N67096', cellPositionCanBeNull}), array:get(I_column, erlang:get({This, cellPositionArray}))), erlang:get({This, cellPositionArray})));
            false -> ok
        end,
        erlang:get({local, ?MODULE, 'N67096', cellPositionCanBeNull}).

getColumns(This) ->
        erlang:get({This, columns}).

getRows(This) ->
        erlang:get({This, rows}).

