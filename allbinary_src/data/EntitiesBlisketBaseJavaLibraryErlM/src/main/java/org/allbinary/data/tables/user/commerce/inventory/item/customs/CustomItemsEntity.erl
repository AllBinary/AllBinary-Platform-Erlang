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
% package org.allbinary.data.tables.user.commerce.inventory.item.customs
% import java.util.HashMap
% import org.allbinary.util.BasicArrayList
% import org.allbinary.util.BasicArrayListD
% import org.allbinary.business.DynamicObjectData
% import org.allbinary.business.entry.EntryData
% import org.allbinary.business.init.db.InventoryDbInitInfo
% import org.allbinary.business.user.commerce.inventory.item.BasicItemData
% import org.allbinary.business.user.commerce.inventory.item.custom.CustomItemData
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.logic.communication.sql.AbSqlBean
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory
% import org.allbinary.logic.communication.log.config.type.LogConfigTypes

-module('CustomItemsEntity').
-allbinary_package('org.allbinary.data.tables.user.commerce.inventory.item.customs').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
% implements CustomItemsEntityInterface
-allbinary_super(['AbSqlBean']).
-allbinary_implements(['CustomItemsEntityInterface']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('AbSqlBean', Function, Arguments).

init_fields(This) ->
    erlang:put({This, logUtil}, 'LogUtil':getInstance()),
    erlang:put({This, basicItemData}, 'BasicItemData':getInstance()),
    erlang:put({This, tableName}, "customitems"),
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
            case (fun(Target_N66329) -> (erlang:get({Target_N66329, '$class'})):contains(Target_N66329, erlang:get({'LogConfigTypeFactory':getInstance(), 'SQLLOGGING'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N66388) -> (erlang:get({Target_N66388, '$class'})):putF(Target_N66388, erlang:get({erlang:get({This, commonStrings}), 'SUCCESS'}), This, erlang:get(allbinary_java:static_key('AbSqlBean', 'INSERT'))) end)(erlang:get({This, logUtil}));
                false -> ok
            end
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            case (fun(Target_N66459) -> (erlang:get({Target_N66459, '$class'})):contains(Target_N66459, erlang:get({'LogConfigTypeFactory':getInstance(), 'SQLLOGGING'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N66518) -> (erlang:get({Target_N66518, '$class'})):put(Target_N66518, erlang:get({erlang:get({This, commonStrings}), 'FAILURE'}), This, erlang:get(allbinary_java:static_key('AbSqlBean', 'INSERT')), E) end)(erlang:get({This, logUtil}));
                false -> ok
            end
        end.

delete(This, Value) when (is_list(Value) orelse Value =:= undefined) ->
        try
            'AbSqlBean':deleteWhere(This, erlang:get({erlang:get({This, basicItemData}), 'ID'}), Value),
            case (fun(Target_N66702) -> (erlang:get({Target_N66702, '$class'})):contains(Target_N66702, erlang:get({'LogConfigTypeFactory':getInstance(), 'SQLLOGGING'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N66761) -> (erlang:get({Target_N66761, '$class'})):putF(Target_N66761, erlang:get({erlang:get({This, commonStrings}), 'SUCCESS'}), This, erlang:get({erlang:get({This, commonStrings}), delete})) end)(erlang:get({This, logUtil}));
                false -> ok
            end
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            case (fun(Target_N66843) -> (erlang:get({Target_N66843, '$class'})):contains(Target_N66843, erlang:get({'LogConfigTypeFactory':getInstance(), 'SQLLOGGING'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N66902) -> (erlang:get({Target_N66902, '$class'})):put(Target_N66902, erlang:get({erlang:get({This, commonStrings}), 'FAILURE'}), This, erlang:get({erlang:get({This, commonStrings}), delete}), E) end)(erlang:get({This, logUtil}));
                false -> ok
            end
        end;
delete(This, Argument1) ->
    'AbSqlBean':delete(This, Argument1).

createTableStatement(This) ->
        StringBuffer = 'StringMaker':new(),
        (fun(Target_N67086) -> (erlang:get({Target_N67086, '$class'})):append(Target_N67086, erlang:get({erlang:get({This, sqlStrings}), 'END'})) end)((fun(Target_N67093) -> (erlang:get({Target_N67093, '$class'})):append(Target_N67093, erlang:get({erlang:get({This, basicItemData}), 'ID'})) end)((fun(Target_N67100) -> (erlang:get({Target_N67100, '$class'})):append(Target_N67100, erlang:get({erlang:get({This, sqlStrings}), 'PRIMARY_KEY'})) end)((fun(Target_N67107) -> (erlang:get({Target_N67107, '$class'})):append(Target_N67107, erlang:get({erlang:get({This, sqlTypeStrings}), 'MAX_BIG_INT_UNSIGNED_NOT_NULL'})) end)((fun(Target_N67114) -> (erlang:get({Target_N67114, '$class'})):append(Target_N67114, erlang:get({'EntryData':getInstance(), 'LASTMODIFIED'})) end)((fun(Target_N67121) -> (erlang:get({Target_N67121, '$class'})):append(Target_N67121, erlang:get({erlang:get({This, sqlTypeStrings}), 'MAX_BIG_INT_UNSIGNED_NOT_NULL'})) end)((fun(Target_N67128) -> (erlang:get({Target_N67128, '$class'})):append(Target_N67128, erlang:get({'EntryData':getInstance(), 'TIMECREATED'})) end)((fun(Target_N67135) -> (erlang:get({Target_N67135, '$class'})):append(Target_N67135, erlang:get({erlang:get({This, sqlTypeStrings}), 'MAX_CHAR_COLUMN_NOT_NULL'})) end)((fun(Target_N67142) -> (erlang:get({Target_N67142, '$class'})):append(Target_N67142, erlang:get(allbinary_java:static_key('CustomItemData', 'PACKAGE'))) end)((fun(Target_N67149) -> (erlang:get({Target_N67149, '$class'})):append(Target_N67149, erlang:get({erlang:get({This, sqlTypeStrings}), 'MAX_CHAR_COLUMN_NOT_NULL'})) end)((fun(Target_N67156) -> (erlang:get({Target_N67156, '$class'})):append(Target_N67156, erlang:get(allbinary_java:static_key('DynamicObjectData', 'NAME'))) end)((fun(Target_N67163) -> (erlang:get({Target_N67163, '$class'})):append(Target_N67163, erlang:get({erlang:get({This, sqlTypeStrings}), 'MAX_BIG_INT_UNSIGNED_NOT_NULL'})) end)((fun(Target_N67170) -> (erlang:get({Target_N67170, '$class'})):append(Target_N67170, erlang:get({erlang:get({This, basicItemData}), 'ID'})) end)((fun(Target_N67177) -> (erlang:get({Target_N67177, '$class'})):append(Target_N67177, erlang:get({erlang:get({This, sqlStrings}), 'START'})) end)((fun(Target_N67184) -> (erlang:get({Target_N67184, '$class'})):append(Target_N67184, erlang:get({This, tableName})) end)((erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({erlang:get({This, sqlStrings}), 'CREATE_TABLE'}))))))))))))))))),
        (erlang:get({StringBuffer, '$class'})):toString(StringBuffer).

createTable(This) ->
        'AbSqlBean':createTable(This, (erlang:get({This, '$class'})):createTableStatement(This)).

update(This, UpdatedValues) ->
        'AbSqlBean':updateWhere(This, erlang:get({erlang:get({This, basicItemData}), 'ID'}), (erlang:get({UpdatedValues, '$class'})):get(UpdatedValues, erlang:get({erlang:get({This, basicItemData}), 'ID'})), UpdatedValues).

dropTable(This) ->
        'AbSqlBean':dropTable(This).

