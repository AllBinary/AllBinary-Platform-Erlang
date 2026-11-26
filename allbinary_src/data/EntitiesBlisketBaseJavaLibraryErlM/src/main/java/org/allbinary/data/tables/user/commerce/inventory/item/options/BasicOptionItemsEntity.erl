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
    erlang:put({This, logUtil}, 'LogUtil':getInstance()),
    erlang:put({This, basicItemData}, 'BasicItemData':getInstance()),
    erlang:put({This, tableName}, "basicoptionitems"),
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
        (fun(Target_N67061) -> (erlang:get({Target_N67061, '$class'})):append(Target_N67061, erlang:get({erlang:get({This, sqlTypeStrings}), 'MAX_BIG_INT_UNSIGNED_NOT_NULL'})) end)((fun(Target_N67068) -> (erlang:get({Target_N67068, '$class'})):append(Target_N67068, erlang:get({erlang:get({This, basicItemData}), 'ID'})) end)((fun(Target_N67075) -> (erlang:get({Target_N67075, '$class'})):append(Target_N67075, erlang:get({erlang:get({This, sqlStrings}), 'START'})) end)((fun(Target_N67082) -> (erlang:get({Target_N67082, '$class'})):append(Target_N67082, erlang:get({This, tableName})) end)((erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({erlang:get({This, sqlStrings}), 'CREATE_TABLE'})))))),
        (fun(Target_N67209) -> (erlang:get({Target_N67209, '$class'})):append(Target_N67209, erlang:get({erlang:get({This, sqlTypeStrings}), 'MAX_CHAR_COLUMN_NOT_NULL'})) end)((fun(Target_N67216) -> (erlang:get({Target_N67216, '$class'})):append(Target_N67216, erlang:get(allbinary_java:static_key('BasicOptionItemData', 'DEFAULT_OPTION_VALUE'))) end)((fun(Target_N67223) -> (erlang:get({Target_N67223, '$class'})):append(Target_N67223, erlang:get({erlang:get({This, sqlTypeStrings}), 'MAX_BIG_INT_UNSIGNED_NOT_NULL'})) end)((fun(Target_N67230) -> (erlang:get({Target_N67230, '$class'})):append(Target_N67230, erlang:get(allbinary_java:static_key('BasicOptionItemData', 'DEFAULT_OPTION_ITEM'))) end)((fun(Target_N67237) -> (erlang:get({Target_N67237, '$class'})):append(Target_N67237, erlang:get({erlang:get({This, sqlTypeStrings}), 'MAX_CHAR_COLUMN_NOT_NULL'})) end)((erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get(allbinary_java:static_key('BasicOptionItemData', 'OPTION_ONE_TITLE')))))))),
        (fun(Target_N67396) -> (erlang:get({Target_N67396, '$class'})):append(Target_N67396, erlang:get({erlang:get({This, sqlStrings}), 'END'})) end)((fun(Target_N67403) -> (erlang:get({Target_N67403, '$class'})):append(Target_N67403, erlang:get({erlang:get({This, basicItemData}), 'ID'})) end)((fun(Target_N67410) -> (erlang:get({Target_N67410, '$class'})):append(Target_N67410, erlang:get({erlang:get({This, sqlStrings}), 'PRIMARY_KEY'})) end)((fun(Target_N67417) -> (erlang:get({Target_N67417, '$class'})):append(Target_N67417, erlang:get({erlang:get({This, sqlTypeStrings}), 'MAX_BIG_INT_UNSIGNED_NOT_NULL'})) end)((fun(Target_N67424) -> (erlang:get({Target_N67424, '$class'})):append(Target_N67424, erlang:get({'EntryData':getInstance(), 'LASTMODIFIED'})) end)((fun(Target_N67431) -> (erlang:get({Target_N67431, '$class'})):append(Target_N67431, erlang:get({erlang:get({This, sqlTypeStrings}), 'MAX_BIG_INT_UNSIGNED_NOT_NULL'})) end)((fun(Target_N67438) -> (erlang:get({Target_N67438, '$class'})):append(Target_N67438, erlang:get({'EntryData':getInstance(), 'TIMECREATED'})) end)((fun(Target_N67445) -> (erlang:get({Target_N67445, '$class'})):append(Target_N67445, erlang:get({erlang:get({This, sqlTypeStrings}), 'MAX_CHAR_COLUMN_NOT_NULL'})) end)((fun(Target_N67452) -> (erlang:get({Target_N67452, '$class'})):append(Target_N67452, erlang:get(allbinary_java:static_key('BasicOptionItemData', 'OPTION_ONE_NINE_VALUE'))) end)((fun(Target_N67459) -> (erlang:get({Target_N67459, '$class'})):append(Target_N67459, erlang:get({erlang:get({This, sqlTypeStrings}), 'MAX_BIG_INT_UNSIGNED_NOT_NULL'})) end)((fun(Target_N67466) -> (erlang:get({Target_N67466, '$class'})):append(Target_N67466, erlang:get(allbinary_java:static_key('BasicOptionItemData', 'OPTION_ONE_NINE_ITEM'))) end)((fun(Target_N67473) -> (erlang:get({Target_N67473, '$class'})):append(Target_N67473, erlang:get({erlang:get({This, sqlTypeStrings}), 'MAX_CHAR_COLUMN_NOT_NULL'})) end)((fun(Target_N67480) -> (erlang:get({Target_N67480, '$class'})):append(Target_N67480, erlang:get(allbinary_java:static_key('BasicOptionItemData', 'OPTION_ONE_EIGHT_VALUE'))) end)((fun(Target_N67487) -> (erlang:get({Target_N67487, '$class'})):append(Target_N67487, erlang:get({erlang:get({This, sqlTypeStrings}), 'MAX_BIG_INT_UNSIGNED_NOT_NULL'})) end)((fun(Target_N67494) -> (erlang:get({Target_N67494, '$class'})):append(Target_N67494, erlang:get(allbinary_java:static_key('BasicOptionItemData', 'OPTION_ONE_EIGHT_ITEM'))) end)((fun(Target_N67501) -> (erlang:get({Target_N67501, '$class'})):append(Target_N67501, erlang:get({erlang:get({This, sqlTypeStrings}), 'MAX_CHAR_COLUMN_NOT_NULL'})) end)((fun(Target_N67508) -> (erlang:get({Target_N67508, '$class'})):append(Target_N67508, erlang:get(allbinary_java:static_key('BasicOptionItemData', 'OPTION_ONE_SEVEN_VALUE'))) end)((fun(Target_N67515) -> (erlang:get({Target_N67515, '$class'})):append(Target_N67515, erlang:get({erlang:get({This, sqlTypeStrings}), 'MAX_BIG_INT_UNSIGNED_NOT_NULL'})) end)((fun(Target_N67522) -> (erlang:get({Target_N67522, '$class'})):append(Target_N67522, erlang:get(allbinary_java:static_key('BasicOptionItemData', 'OPTION_ONE_SEVEN_ITEM'))) end)((fun(Target_N67529) -> (erlang:get({Target_N67529, '$class'})):append(Target_N67529, erlang:get({erlang:get({This, sqlTypeStrings}), 'MAX_CHAR_COLUMN_NOT_NULL'})) end)((fun(Target_N67536) -> (erlang:get({Target_N67536, '$class'})):append(Target_N67536, erlang:get(allbinary_java:static_key('BasicOptionItemData', 'OPTION_ONE_SIX_VALUE'))) end)((fun(Target_N67543) -> (erlang:get({Target_N67543, '$class'})):append(Target_N67543, erlang:get({erlang:get({This, sqlTypeStrings}), 'MAX_BIG_INT_UNSIGNED_NOT_NULL'})) end)((fun(Target_N67550) -> (erlang:get({Target_N67550, '$class'})):append(Target_N67550, erlang:get(allbinary_java:static_key('BasicOptionItemData', 'OPTION_ONE_SIX_ITEM'))) end)((fun(Target_N67557) -> (erlang:get({Target_N67557, '$class'})):append(Target_N67557, erlang:get({erlang:get({This, sqlTypeStrings}), 'MAX_CHAR_COLUMN_NOT_NULL'})) end)((fun(Target_N67564) -> (erlang:get({Target_N67564, '$class'})):append(Target_N67564, erlang:get(allbinary_java:static_key('BasicOptionItemData', 'OPTION_ONE_FIVE_VALUE'))) end)((fun(Target_N67571) -> (erlang:get({Target_N67571, '$class'})):append(Target_N67571, erlang:get({erlang:get({This, sqlTypeStrings}), 'MAX_BIG_INT_UNSIGNED_NOT_NULL'})) end)((fun(Target_N67578) -> (erlang:get({Target_N67578, '$class'})):append(Target_N67578, erlang:get(allbinary_java:static_key('BasicOptionItemData', 'OPTION_ONE_FIVE_ITEM'))) end)((fun(Target_N67585) -> (erlang:get({Target_N67585, '$class'})):append(Target_N67585, erlang:get({erlang:get({This, sqlTypeStrings}), 'MAX_CHAR_COLUMN_NOT_NULL'})) end)((fun(Target_N67592) -> (erlang:get({Target_N67592, '$class'})):append(Target_N67592, erlang:get(allbinary_java:static_key('BasicOptionItemData', 'OPTION_ONE_FOUR_VALUE'))) end)((fun(Target_N67599) -> (erlang:get({Target_N67599, '$class'})):append(Target_N67599, erlang:get({erlang:get({This, sqlTypeStrings}), 'MAX_BIG_INT_UNSIGNED_NOT_NULL'})) end)((fun(Target_N67606) -> (erlang:get({Target_N67606, '$class'})):append(Target_N67606, erlang:get(allbinary_java:static_key('BasicOptionItemData', 'OPTION_ONE_FOUR_ITEM'))) end)((fun(Target_N67613) -> (erlang:get({Target_N67613, '$class'})):append(Target_N67613, erlang:get({erlang:get({This, sqlTypeStrings}), 'MAX_CHAR_COLUMN_NOT_NULL'})) end)((fun(Target_N67620) -> (erlang:get({Target_N67620, '$class'})):append(Target_N67620, erlang:get(allbinary_java:static_key('BasicOptionItemData', 'OPTION_ONE_THREE_VALUE'))) end)((fun(Target_N67627) -> (erlang:get({Target_N67627, '$class'})):append(Target_N67627, erlang:get({erlang:get({This, sqlTypeStrings}), 'MAX_BIG_INT_UNSIGNED_NOT_NULL'})) end)((fun(Target_N67634) -> (erlang:get({Target_N67634, '$class'})):append(Target_N67634, erlang:get(allbinary_java:static_key('BasicOptionItemData', 'OPTION_ONE_THREE_ITEM'))) end)((fun(Target_N67641) -> (erlang:get({Target_N67641, '$class'})):append(Target_N67641, erlang:get({erlang:get({This, sqlTypeStrings}), 'MAX_CHAR_COLUMN_NOT_NULL'})) end)((fun(Target_N67648) -> (erlang:get({Target_N67648, '$class'})):append(Target_N67648, erlang:get(allbinary_java:static_key('BasicOptionItemData', 'OPTION_ONE_TWO_VALUE'))) end)((fun(Target_N67655) -> (erlang:get({Target_N67655, '$class'})):append(Target_N67655, erlang:get({erlang:get({This, sqlTypeStrings}), 'MAX_BIG_INT_UNSIGNED_NOT_NULL'})) end)((fun(Target_N67662) -> (erlang:get({Target_N67662, '$class'})):append(Target_N67662, erlang:get(allbinary_java:static_key('BasicOptionItemData', 'OPTION_ONE_TWO_ITEM'))) end)((fun(Target_N67669) -> (erlang:get({Target_N67669, '$class'})):append(Target_N67669, erlang:get({erlang:get({This, sqlTypeStrings}), 'MAX_CHAR_COLUMN_NOT_NULL'})) end)((fun(Target_N67676) -> (erlang:get({Target_N67676, '$class'})):append(Target_N67676, erlang:get(allbinary_java:static_key('BasicOptionItemData', 'OPTION_ONE_ONE_VALUE'))) end)((fun(Target_N67683) -> (erlang:get({Target_N67683, '$class'})):append(Target_N67683, erlang:get({erlang:get({This, sqlTypeStrings}), 'MAX_BIG_INT_UNSIGNED_NOT_NULL'})) end)((erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get(allbinary_java:static_key('BasicOptionItemData', 'OPTION_ONE_ONE_ITEM'))))))))))))))))))))))))))))))))))))))))))))),
        (erlang:get({StringBuffer, '$class'})):toString(StringBuffer).

createTable(This) ->
        'AbSqlBean':createTable(This, (erlang:get({This, '$class'})):createTableStatement(This)).

update(This, UpdatedValues) ->
        'AbSqlBean':updateWhere(This, erlang:get({erlang:get({This, basicItemData}), 'ID'}), (erlang:get({UpdatedValues, '$class'})):get(UpdatedValues, erlang:get({erlang:get({This, basicItemData}), 'ID'})), UpdatedValues).

dropTable(This) ->
        'AbSqlBean':dropTable(This).

