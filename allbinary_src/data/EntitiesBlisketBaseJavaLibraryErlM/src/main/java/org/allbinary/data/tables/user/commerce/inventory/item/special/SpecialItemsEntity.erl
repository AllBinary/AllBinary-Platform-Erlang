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
% package org.allbinary.data.tables.user.commerce.inventory.item.special
% import java.util.HashMap
% import org.allbinary.util.BasicArrayList
% import org.allbinary.util.BasicArrayListD
% import org.allbinary.business.entry.EntryData
% import org.allbinary.business.init.db.InventoryDbInitInfo
% import org.allbinary.business.user.commerce.inventory.item.BasicItemData
% import org.allbinary.business.user.commerce.inventory.item.special.SpecialItemData
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.logic.communication.sql.AbSqlBean
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory
% import org.allbinary.logic.communication.log.config.type.LogConfigTypes

-module('SpecialItemsEntity').
-allbinary_package('org.allbinary.data.tables.user.commerce.inventory.item.special').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
% implements SpecialItemsEntityInterface
-allbinary_super(['AbSqlBean']).
-allbinary_implements(['SpecialItemsEntityInterface']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('AbSqlBean', Function, Arguments).

init_fields(This) ->
    erlang:put({This, logUtil}, 'LogUtil':getInstance()),
    erlang:put({This, basicItemData}, 'BasicItemData':getInstance()),
    erlang:put({This, tableName}, "specialitems"),
    ok.


new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
        'AbSqlBean':'$init'(This, 'InventoryDbInitInfo':new()),
        init_fields(This),
        (erlang:get({This, '$class'})):setTableName(This, erlang:get({This, tableName})).

insert(This, Values) ->
        try
            'AbSqlBean':insert(This, Values),
            case (fun(Target_N66304) -> (erlang:get({Target_N66304, '$class'})):contains(Target_N66304, erlang:get({'LogConfigTypeFactory':getInstance(), 'SQLLOGGING'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N66363) -> (erlang:get({Target_N66363, '$class'})):putF(Target_N66363, erlang:get({erlang:get({This, commonStrings}), 'SUCCESS'}), This, erlang:get(allbinary_java:static_key('AbSqlBean', 'INSERT'))) end)(erlang:get({This, logUtil}));
                false -> ok
            end
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            case (fun(Target_N66434) -> (erlang:get({Target_N66434, '$class'})):contains(Target_N66434, erlang:get({'LogConfigTypeFactory':getInstance(), 'SQLLOGGING'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N66493) -> (erlang:get({Target_N66493, '$class'})):put(Target_N66493, erlang:get({erlang:get({This, commonStrings}), 'FAILURE'}), This, erlang:get(allbinary_java:static_key('AbSqlBean', 'INSERT')), E) end)(erlang:get({This, logUtil}));
                false -> ok
            end
        end.

delete(This, Value) when (is_list(Value) orelse Value =:= undefined) ->
        try
            'AbSqlBean':deleteWhere(This, erlang:get({erlang:get({This, basicItemData}), 'ID'}), Value),
            case (fun(Target_N66677) -> (erlang:get({Target_N66677, '$class'})):contains(Target_N66677, erlang:get({'LogConfigTypeFactory':getInstance(), 'SQLLOGGING'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N66736) -> (erlang:get({Target_N66736, '$class'})):putF(Target_N66736, erlang:get({erlang:get({This, commonStrings}), 'SUCCESS'}), This, erlang:get({erlang:get({This, commonStrings}), delete})) end)(erlang:get({This, logUtil}));
                false -> ok
            end
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            case (fun(Target_N66818) -> (erlang:get({Target_N66818, '$class'})):contains(Target_N66818, erlang:get({'LogConfigTypeFactory':getInstance(), 'SQLLOGGING'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N66877) -> (erlang:get({Target_N66877, '$class'})):put(Target_N66877, erlang:get({erlang:get({This, commonStrings}), 'FAILURE'}), This, erlang:get({erlang:get({This, commonStrings}), delete}), E) end)(erlang:get({This, logUtil}));
                false -> ok
            end
        end;
delete(This, Argument1) ->
    'AbSqlBean':delete(This, Argument1).

createTableStatement(This) ->
        StringBuffer = 'StringMaker':new(),
        (fun(Target_N67061) -> (erlang:get({Target_N67061, '$class'})):append(Target_N67061, erlang:get({erlang:get({This, sqlStrings}), 'END'})) end)((fun(Target_N67068) -> (erlang:get({Target_N67068, '$class'})):append(Target_N67068, erlang:get({erlang:get({This, basicItemData}), 'ID'})) end)((fun(Target_N67075) -> (erlang:get({Target_N67075, '$class'})):append(Target_N67075, erlang:get({erlang:get({This, sqlStrings}), 'PRIMARY_KEY'})) end)((fun(Target_N67082) -> (erlang:get({Target_N67082, '$class'})):append(Target_N67082, erlang:get({erlang:get({This, sqlTypeStrings}), 'MAX_BIG_INT_UNSIGNED_NOT_NULL'})) end)((fun(Target_N67089) -> (erlang:get({Target_N67089, '$class'})):append(Target_N67089, erlang:get({'EntryData':getInstance(), 'LASTMODIFIED'})) end)((fun(Target_N67096) -> (erlang:get({Target_N67096, '$class'})):append(Target_N67096, erlang:get({erlang:get({This, sqlTypeStrings}), 'MAX_BIG_INT_UNSIGNED_NOT_NULL'})) end)((fun(Target_N67103) -> (erlang:get({Target_N67103, '$class'})):append(Target_N67103, erlang:get({'EntryData':getInstance(), 'TIMECREATED'})) end)((fun(Target_N67110) -> (erlang:get({Target_N67110, '$class'})):append(Target_N67110, " DECIMAL (11,2) NOT NULL,") end)((fun(Target_N67117) -> (erlang:get({Target_N67117, '$class'})):append(Target_N67117, erlang:get({erlang:get({This, basicItemData}), 'PRICE'})) end)((fun(Target_N67124) -> (erlang:get({Target_N67124, '$class'})):append(Target_N67124, erlang:get({erlang:get({This, sqlTypeStrings}), 'MAX_BIG_INT_UNSIGNED_NOT_NULL'})) end)((fun(Target_N67131) -> (erlang:get({Target_N67131, '$class'})):append(Target_N67131, erlang:get(allbinary_java:static_key('SpecialItemData', 'END_TIME'))) end)((fun(Target_N67138) -> (erlang:get({Target_N67138, '$class'})):append(Target_N67138, erlang:get({erlang:get({This, sqlTypeStrings}), 'MAX_BIG_INT_UNSIGNED_NOT_NULL'})) end)((fun(Target_N67145) -> (erlang:get({Target_N67145, '$class'})):append(Target_N67145, erlang:get(allbinary_java:static_key('SpecialItemData', 'START_TIME'))) end)((fun(Target_N67152) -> (erlang:get({Target_N67152, '$class'})):append(Target_N67152, erlang:get({erlang:get({This, sqlTypeStrings}), 'MAX_CHAR_COLUMN_NOT_NULL'})) end)((fun(Target_N67159) -> (erlang:get({Target_N67159, '$class'})):append(Target_N67159, erlang:get({'EntryData':getInstance(), 'ENABLE'})) end)((fun(Target_N67166) -> (erlang:get({Target_N67166, '$class'})):append(Target_N67166, erlang:get({erlang:get({This, sqlTypeStrings}), 'MAX_BIG_INT_UNSIGNED_NOT_NULL'})) end)((fun(Target_N67173) -> (erlang:get({Target_N67173, '$class'})):append(Target_N67173, erlang:get({erlang:get({This, basicItemData}), 'NUMBER'})) end)((fun(Target_N67180) -> (erlang:get({Target_N67180, '$class'})):append(Target_N67180, erlang:get({erlang:get({This, sqlTypeStrings}), 'MAX_BIG_INT_UNSIGNED_NOT_NULL'})) end)((fun(Target_N67187) -> (erlang:get({Target_N67187, '$class'})):append(Target_N67187, erlang:get({erlang:get({This, basicItemData}), 'ID'})) end)((fun(Target_N67194) -> (erlang:get({Target_N67194, '$class'})):append(Target_N67194, erlang:get({erlang:get({This, sqlStrings}), 'START'})) end)((fun(Target_N67201) -> (erlang:get({Target_N67201, '$class'})):append(Target_N67201, erlang:get({This, tableName})) end)((erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({erlang:get({This, sqlStrings}), 'CREATE_TABLE'}))))))))))))))))))))))),
        (erlang:get({StringBuffer, '$class'})):toString(StringBuffer).

createTable(This) ->
        'AbSqlBean':createTable(This, (erlang:get({This, '$class'})):createTableStatement(This)).

update(This, UpdatedValues) ->
        'AbSqlBean':updateWhere(This, erlang:get({erlang:get({This, basicItemData}), 'ID'}), (erlang:get({UpdatedValues, '$class'})):get(UpdatedValues, erlang:get({erlang:get({This, basicItemData}), 'ID'})), UpdatedValues).

dropTable(This) ->
        'AbSqlBean':dropTable(This).

