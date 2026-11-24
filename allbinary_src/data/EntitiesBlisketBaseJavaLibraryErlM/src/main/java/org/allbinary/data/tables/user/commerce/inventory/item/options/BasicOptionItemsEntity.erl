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
% package org.allbinary.data.tables.user.commerce.inventory.item.options
% import java.util.HashMap
% import org.allbinary.util.BasicArrayList
% import org.allbinary.util.BasicArrayListD
% import org.allbinary.business.entry.EntryData
% import org.allbinary.business.init.db.InventoryDbInitInfo
% import org.allbinary.business.user.commerce.inventory.item.BasicItemData
% import org.allbinary.business.user.commerce.inventory.item.option.BasicOptionItemData
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.logic.communication.sql.AbSqlBean
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory
% import org.allbinary.logic.communication.log.config.type.LogConfigTypes

-module('BasicOptionItemsEntity').
-allbinary_package('org.allbinary.data.tables.user.commerce.inventory.item.options').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
% implements BasicOptionItemsEntityInterface
-allbinary_super(['AbSqlBean']).
-allbinary_implements(['BasicOptionItemsEntityInterface']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('AbSqlBean', Function, Arguments).

init_fields(This) ->
    put({This, logUtil}, 'LogUtil':getInstance()),
    put({This, basicItemData}, 'BasicItemData':getInstance()),
    put({This, tableName}, "basicoptionitems"),
    ok.


new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
        'AbSqlBean':'$init'(This, 'InventoryDbInitInfo':new()),
        init_fields(This),
        (get({This, '$class'})):setTableName(This, get({This, tableName})).

insert(This, Values) ->
        try
            'AbSqlBean':insert(This, Values),
            case (fun(Target_N66304) -> (get({Target_N66304, '$class'})):contains(Target_N66304, get({'LogConfigTypeFactory':getInstance(), 'SQLLOGGING'})) end)(get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (get({get({This, logUtil}), '$class'})):putF(get({This, logUtil}), get({get({This, commonStrings}), 'SUCCESS'}), This, get(allbinary_java:static_key('AbSqlBean', 'INSERT')));
                false -> ok
            end
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            case (fun(Target_N66434) -> (get({Target_N66434, '$class'})):contains(Target_N66434, get({'LogConfigTypeFactory':getInstance(), 'SQLLOGGING'})) end)(get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (get({get({This, logUtil}), '$class'})):put(get({This, logUtil}), get({get({This, commonStrings}), 'FAILURE'}), This, get(allbinary_java:static_key('AbSqlBean', 'INSERT')), E);
                false -> ok
            end
        end.

delete(This, Value) when (is_list(Value) orelse Value =:= undefined) ->
        try
            'AbSqlBean':deleteWhere(This, get({get({This, basicItemData}), 'ID'}), Value),
            case (fun(Target_N66677) -> (get({Target_N66677, '$class'})):contains(Target_N66677, get({'LogConfigTypeFactory':getInstance(), 'SQLLOGGING'})) end)(get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (get({get({This, logUtil}), '$class'})):putF(get({This, logUtil}), get({get({This, commonStrings}), 'SUCCESS'}), This, get({get({This, commonStrings}), delete}));
                false -> ok
            end
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            case (fun(Target_N66818) -> (get({Target_N66818, '$class'})):contains(Target_N66818, get({'LogConfigTypeFactory':getInstance(), 'SQLLOGGING'})) end)(get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (get({get({This, logUtil}), '$class'})):put(get({This, logUtil}), get({get({This, commonStrings}), 'FAILURE'}), This, get({get({This, commonStrings}), delete}), E);
                false -> ok
            end
        end;
delete(This, Argument1) ->
    'AbSqlBean':delete(This, Argument1).

createTableStatement(This) ->
        StringBuffer = 'StringMaker':new(),
        (fun(Target_N67061) -> (get({Target_N67061, '$class'})):append(Target_N67061, get({get({This, sqlTypeStrings}), 'MAX_BIG_INT_UNSIGNED_NOT_NULL'})) end)((fun(Target_N67068) -> (get({Target_N67068, '$class'})):append(Target_N67068, get({get({This, basicItemData}), 'ID'})) end)((fun(Target_N67075) -> (get({Target_N67075, '$class'})):append(Target_N67075, get({get({This, sqlStrings}), 'START'})) end)((fun(Target_N67082) -> (get({Target_N67082, '$class'})):append(Target_N67082, get({This, tableName})) end)((get({StringBuffer, '$class'})):append(StringBuffer, get({get({This, sqlStrings}), 'CREATE_TABLE'})))))),
        (fun(Target_N67209) -> (get({Target_N67209, '$class'})):append(Target_N67209, get({get({This, sqlTypeStrings}), 'MAX_CHAR_COLUMN_NOT_NULL'})) end)((fun(Target_N67216) -> (get({Target_N67216, '$class'})):append(Target_N67216, get(allbinary_java:static_key('BasicOptionItemData', 'DEFAULT_OPTION_VALUE'))) end)((fun(Target_N67223) -> (get({Target_N67223, '$class'})):append(Target_N67223, get({get({This, sqlTypeStrings}), 'MAX_BIG_INT_UNSIGNED_NOT_NULL'})) end)((fun(Target_N67230) -> (get({Target_N67230, '$class'})):append(Target_N67230, get(allbinary_java:static_key('BasicOptionItemData', 'DEFAULT_OPTION_ITEM'))) end)((fun(Target_N67237) -> (get({Target_N67237, '$class'})):append(Target_N67237, get({get({This, sqlTypeStrings}), 'MAX_CHAR_COLUMN_NOT_NULL'})) end)((get({StringBuffer, '$class'})):append(StringBuffer, get(allbinary_java:static_key('BasicOptionItemData', 'OPTION_ONE_TITLE')))))))),
        (fun(Target_N67396) -> (get({Target_N67396, '$class'})):append(Target_N67396, get({get({This, sqlStrings}), 'END'})) end)((fun(Target_N67403) -> (get({Target_N67403, '$class'})):append(Target_N67403, get({get({This, basicItemData}), 'ID'})) end)((fun(Target_N67410) -> (get({Target_N67410, '$class'})):append(Target_N67410, get({get({This, sqlStrings}), 'PRIMARY_KEY'})) end)((fun(Target_N67417) -> (get({Target_N67417, '$class'})):append(Target_N67417, get({get({This, sqlTypeStrings}), 'MAX_BIG_INT_UNSIGNED_NOT_NULL'})) end)((fun(Target_N67424) -> (get({Target_N67424, '$class'})):append(Target_N67424, get({'EntryData':getInstance(), 'LASTMODIFIED'})) end)((fun(Target_N67431) -> (get({Target_N67431, '$class'})):append(Target_N67431, get({get({This, sqlTypeStrings}), 'MAX_BIG_INT_UNSIGNED_NOT_NULL'})) end)((fun(Target_N67438) -> (get({Target_N67438, '$class'})):append(Target_N67438, get({'EntryData':getInstance(), 'TIMECREATED'})) end)((fun(Target_N67445) -> (get({Target_N67445, '$class'})):append(Target_N67445, get({get({This, sqlTypeStrings}), 'MAX_CHAR_COLUMN_NOT_NULL'})) end)((fun(Target_N67452) -> (get({Target_N67452, '$class'})):append(Target_N67452, get(allbinary_java:static_key('BasicOptionItemData', 'OPTION_ONE_NINE_VALUE'))) end)((fun(Target_N67459) -> (get({Target_N67459, '$class'})):append(Target_N67459, get({get({This, sqlTypeStrings}), 'MAX_BIG_INT_UNSIGNED_NOT_NULL'})) end)((fun(Target_N67466) -> (get({Target_N67466, '$class'})):append(Target_N67466, get(allbinary_java:static_key('BasicOptionItemData', 'OPTION_ONE_NINE_ITEM'))) end)((fun(Target_N67473) -> (get({Target_N67473, '$class'})):append(Target_N67473, get({get({This, sqlTypeStrings}), 'MAX_CHAR_COLUMN_NOT_NULL'})) end)((fun(Target_N67480) -> (get({Target_N67480, '$class'})):append(Target_N67480, get(allbinary_java:static_key('BasicOptionItemData', 'OPTION_ONE_EIGHT_VALUE'))) end)((fun(Target_N67487) -> (get({Target_N67487, '$class'})):append(Target_N67487, get({get({This, sqlTypeStrings}), 'MAX_BIG_INT_UNSIGNED_NOT_NULL'})) end)((fun(Target_N67494) -> (get({Target_N67494, '$class'})):append(Target_N67494, get(allbinary_java:static_key('BasicOptionItemData', 'OPTION_ONE_EIGHT_ITEM'))) end)((fun(Target_N67501) -> (get({Target_N67501, '$class'})):append(Target_N67501, get({get({This, sqlTypeStrings}), 'MAX_CHAR_COLUMN_NOT_NULL'})) end)((fun(Target_N67508) -> (get({Target_N67508, '$class'})):append(Target_N67508, get(allbinary_java:static_key('BasicOptionItemData', 'OPTION_ONE_SEVEN_VALUE'))) end)((fun(Target_N67515) -> (get({Target_N67515, '$class'})):append(Target_N67515, get({get({This, sqlTypeStrings}), 'MAX_BIG_INT_UNSIGNED_NOT_NULL'})) end)((fun(Target_N67522) -> (get({Target_N67522, '$class'})):append(Target_N67522, get(allbinary_java:static_key('BasicOptionItemData', 'OPTION_ONE_SEVEN_ITEM'))) end)((fun(Target_N67529) -> (get({Target_N67529, '$class'})):append(Target_N67529, get({get({This, sqlTypeStrings}), 'MAX_CHAR_COLUMN_NOT_NULL'})) end)((fun(Target_N67536) -> (get({Target_N67536, '$class'})):append(Target_N67536, get(allbinary_java:static_key('BasicOptionItemData', 'OPTION_ONE_SIX_VALUE'))) end)((fun(Target_N67543) -> (get({Target_N67543, '$class'})):append(Target_N67543, get({get({This, sqlTypeStrings}), 'MAX_BIG_INT_UNSIGNED_NOT_NULL'})) end)((fun(Target_N67550) -> (get({Target_N67550, '$class'})):append(Target_N67550, get(allbinary_java:static_key('BasicOptionItemData', 'OPTION_ONE_SIX_ITEM'))) end)((fun(Target_N67557) -> (get({Target_N67557, '$class'})):append(Target_N67557, get({get({This, sqlTypeStrings}), 'MAX_CHAR_COLUMN_NOT_NULL'})) end)((fun(Target_N67564) -> (get({Target_N67564, '$class'})):append(Target_N67564, get(allbinary_java:static_key('BasicOptionItemData', 'OPTION_ONE_FIVE_VALUE'))) end)((fun(Target_N67571) -> (get({Target_N67571, '$class'})):append(Target_N67571, get({get({This, sqlTypeStrings}), 'MAX_BIG_INT_UNSIGNED_NOT_NULL'})) end)((fun(Target_N67578) -> (get({Target_N67578, '$class'})):append(Target_N67578, get(allbinary_java:static_key('BasicOptionItemData', 'OPTION_ONE_FIVE_ITEM'))) end)((fun(Target_N67585) -> (get({Target_N67585, '$class'})):append(Target_N67585, get({get({This, sqlTypeStrings}), 'MAX_CHAR_COLUMN_NOT_NULL'})) end)((fun(Target_N67592) -> (get({Target_N67592, '$class'})):append(Target_N67592, get(allbinary_java:static_key('BasicOptionItemData', 'OPTION_ONE_FOUR_VALUE'))) end)((fun(Target_N67599) -> (get({Target_N67599, '$class'})):append(Target_N67599, get({get({This, sqlTypeStrings}), 'MAX_BIG_INT_UNSIGNED_NOT_NULL'})) end)((fun(Target_N67606) -> (get({Target_N67606, '$class'})):append(Target_N67606, get(allbinary_java:static_key('BasicOptionItemData', 'OPTION_ONE_FOUR_ITEM'))) end)((fun(Target_N67613) -> (get({Target_N67613, '$class'})):append(Target_N67613, get({get({This, sqlTypeStrings}), 'MAX_CHAR_COLUMN_NOT_NULL'})) end)((fun(Target_N67620) -> (get({Target_N67620, '$class'})):append(Target_N67620, get(allbinary_java:static_key('BasicOptionItemData', 'OPTION_ONE_THREE_VALUE'))) end)((fun(Target_N67627) -> (get({Target_N67627, '$class'})):append(Target_N67627, get({get({This, sqlTypeStrings}), 'MAX_BIG_INT_UNSIGNED_NOT_NULL'})) end)((fun(Target_N67634) -> (get({Target_N67634, '$class'})):append(Target_N67634, get(allbinary_java:static_key('BasicOptionItemData', 'OPTION_ONE_THREE_ITEM'))) end)((fun(Target_N67641) -> (get({Target_N67641, '$class'})):append(Target_N67641, get({get({This, sqlTypeStrings}), 'MAX_CHAR_COLUMN_NOT_NULL'})) end)((fun(Target_N67648) -> (get({Target_N67648, '$class'})):append(Target_N67648, get(allbinary_java:static_key('BasicOptionItemData', 'OPTION_ONE_TWO_VALUE'))) end)((fun(Target_N67655) -> (get({Target_N67655, '$class'})):append(Target_N67655, get({get({This, sqlTypeStrings}), 'MAX_BIG_INT_UNSIGNED_NOT_NULL'})) end)((fun(Target_N67662) -> (get({Target_N67662, '$class'})):append(Target_N67662, get(allbinary_java:static_key('BasicOptionItemData', 'OPTION_ONE_TWO_ITEM'))) end)((fun(Target_N67669) -> (get({Target_N67669, '$class'})):append(Target_N67669, get({get({This, sqlTypeStrings}), 'MAX_CHAR_COLUMN_NOT_NULL'})) end)((fun(Target_N67676) -> (get({Target_N67676, '$class'})):append(Target_N67676, get(allbinary_java:static_key('BasicOptionItemData', 'OPTION_ONE_ONE_VALUE'))) end)((fun(Target_N67683) -> (get({Target_N67683, '$class'})):append(Target_N67683, get({get({This, sqlTypeStrings}), 'MAX_BIG_INT_UNSIGNED_NOT_NULL'})) end)((get({StringBuffer, '$class'})):append(StringBuffer, get(allbinary_java:static_key('BasicOptionItemData', 'OPTION_ONE_ONE_ITEM'))))))))))))))))))))))))))))))))))))))))))))),
        (get({StringBuffer, '$class'})):toString(StringBuffer).

createTable(This) ->
        'AbSqlBean':createTable(This, (get({This, '$class'})):createTableStatement(This)).

update(This, UpdatedValues) ->
        'AbSqlBean':updateWhere(This, get({get({This, basicItemData}), 'ID'}), (get({UpdatedValues, '$class'})):get(UpdatedValues, get({get({This, basicItemData}), 'ID'})), UpdatedValues).

dropTable(This) ->
        'AbSqlBean':dropTable(This).

