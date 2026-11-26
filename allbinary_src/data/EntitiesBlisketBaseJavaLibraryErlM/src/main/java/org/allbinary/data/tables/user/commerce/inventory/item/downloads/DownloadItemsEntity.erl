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
% package org.allbinary.data.tables.user.commerce.inventory.item.downloads
% import java.util.HashMap
% import org.allbinary.util.BasicArrayList
% import org.allbinary.util.BasicArrayListD
% import org.allbinary.business.entry.EntryData
% import org.allbinary.business.init.db.InventoryDbInitInfo
% import org.allbinary.business.user.commerce.inventory.item.BasicItemData
% import org.allbinary.business.user.commerce.inventory.item.download.DownloadItemData
% import org.allbinary.business.user.commerce.inventory.item.download.DownloadableItem
% import org.allbinary.logic.StdUtil
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.logic.communication.sql.AbSqlBean
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory
% import org.allbinary.logic.communication.log.config.type.LogConfigTypes

-module('DownloadItemsEntity').
-allbinary_package('org.allbinary.data.tables.user.commerce.inventory.item.downloads').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
% implements DownloadItemsEntityInterface
-allbinary_super(['AbSqlBean']).
-allbinary_implements(['DownloadItemsEntityInterface']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('AbSqlBean', Function, Arguments).

init_fields(This) ->
    erlang:put({This, logUtil}, 'LogUtil':getInstance()),
    erlang:put({This, basicItemData}, 'BasicItemData':getInstance()),
    erlang:put({This, tableName}, "downloaditems"),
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
            case (fun(Target_N66379) -> (erlang:get({Target_N66379, '$class'})):contains(Target_N66379, erlang:get({'LogConfigTypeFactory':getInstance(), 'SQLLOGGING'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N66438) -> (erlang:get({Target_N66438, '$class'})):putF(Target_N66438, erlang:get({erlang:get({This, commonStrings}), 'SUCCESS'}), This, erlang:get(allbinary_java:static_key('AbSqlBean', 'INSERT'))) end)(erlang:get({This, logUtil}));
                false -> ok
            end
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            case (fun(Target_N66509) -> (erlang:get({Target_N66509, '$class'})):contains(Target_N66509, erlang:get({'LogConfigTypeFactory':getInstance(), 'SQLLOGGING'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N66568) -> (erlang:get({Target_N66568, '$class'})):put(Target_N66568, erlang:get({erlang:get({This, commonStrings}), 'FAILURE'}), This, erlang:get(allbinary_java:static_key('AbSqlBean', 'INSERT')), E) end)(erlang:get({This, logUtil}));
                false -> ok
            end
        end.

delete(This, Value) when (is_list(Value) orelse Value =:= undefined) ->
        try
            'AbSqlBean':deleteWhere(This, erlang:get(allbinary_java:static_key('DownloadItemData', 'ID')), Value),
            case (fun(Target_N66752) -> (erlang:get({Target_N66752, '$class'})):contains(Target_N66752, erlang:get({'LogConfigTypeFactory':getInstance(), 'SQLLOGGING'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N66811) -> (erlang:get({Target_N66811, '$class'})):putF(Target_N66811, erlang:get({erlang:get({This, commonStrings}), 'SUCCESS'}), This, erlang:get({erlang:get({This, commonStrings}), delete})) end)(erlang:get({This, logUtil}));
                false -> ok
            end
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            case (fun(Target_N66893) -> (erlang:get({Target_N66893, '$class'})):contains(Target_N66893, erlang:get({'LogConfigTypeFactory':getInstance(), 'SQLLOGGING'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N66952) -> (erlang:get({Target_N66952, '$class'})):put(Target_N66952, erlang:get({erlang:get({This, commonStrings}), 'FAILURE'}), This, erlang:get({erlang:get({This, commonStrings}), delete}), E) end)(erlang:get({This, logUtil}));
                false -> ok
            end
        end;
delete(This, Argument1) ->
    'AbSqlBean':delete(This, Argument1).

update(This, UpdatedValues) ->
        'AbSqlBean':updateWhere(This, erlang:get(allbinary_java:static_key('DownloadItemData', 'ID')), (erlang:get({UpdatedValues, '$class'})):get(UpdatedValues, erlang:get(allbinary_java:static_key('DownloadItemData', 'ID'))), UpdatedValues).

getForItem(This, Id) when (is_list(Id) orelse Id =:= undefined) ->
        ReturnVector = 'BasicArrayListD':new(),
        KeysAndValues = (fun(Target_N67278) -> (erlang:get({Target_N67278, '$class'})):createHashMap(Target_N67278) end)('StdUtil':getInstance()),
        (erlang:get({KeysAndValues, '$class'})):put(KeysAndValues, erlang:get({erlang:get({This, basicItemData}), 'ID'}), Id),
        Vector = 'AbSqlBean':getRows(This, KeysAndValues),
        Size = (erlang:get({Vector, '$class'})):size(Vector),
        lists:foreach(fun(Index) ->
            HashMap = (erlang:get({Vector, '$class'})):get(Vector, Index),
            (erlang:get({ReturnVector, '$class'})):add(ReturnVector, 'DownloadableItem':new(HashMap))
        end, lists:seq(0, Size - 1)),
        case (fun(Target_N67649) -> (erlang:get({Target_N67649, '$class'})):contains(Target_N67649, erlang:get({'LogConfigTypeFactory':getInstance(), 'SQLLOGGING'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
            true ->
            (fun(Target_N67708) -> (erlang:get({Target_N67708, '$class'})):putF(Target_N67708, allbinary_java:string_concat(["Found: ", Size]), This, "getForItem") end)(erlang:get({This, logUtil}));
            false -> ok
        end,
        ReturnVector;
getForItem(This, Argument1) ->
    'AbSqlBean':getForItem(This, Argument1).

getForItem(This, Id, DownloadItemId) when (is_list(Id) orelse Id =:= undefined), (is_list(DownloadItemId) orelse DownloadItemId =:= undefined) ->
        ReturnVector = 'BasicArrayListD':new(),
        KeysAndValues = (fun(Target_N67870) -> (erlang:get({Target_N67870, '$class'})):createHashMap(Target_N67870) end)('StdUtil':getInstance()),
        (erlang:get({KeysAndValues, '$class'})):put(KeysAndValues, erlang:get({erlang:get({This, basicItemData}), 'ID'}), Id),
        (erlang:get({KeysAndValues, '$class'})):put(KeysAndValues, erlang:get(allbinary_java:static_key('DownloadItemData', 'ID')), DownloadItemId),
        Vector = 'AbSqlBean':getRows(This, KeysAndValues),
        Size = (erlang:get({Vector, '$class'})):size(Vector),
        lists:foreach(fun(Index) ->
            HashMap = (erlang:get({Vector, '$class'})):get(Vector, Index),
            (erlang:get({ReturnVector, '$class'})):add(ReturnVector, 'DownloadableItem':new(HashMap))
        end, lists:seq(0, Size - 1)),
        case (fun(Target_N68288) -> (erlang:get({Target_N68288, '$class'})):contains(Target_N68288, erlang:get({'LogConfigTypeFactory':getInstance(), 'SQLLOGGING'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
            true ->
            (fun(Target_N68347) -> (erlang:get({Target_N68347, '$class'})):putF(Target_N68347, allbinary_java:string_concat(["Found: ", Size]), This, "getForItem") end)(erlang:get({This, logUtil}));
            false -> ok
        end,
        ReturnVector;
getForItem(This, Argument1, Argument2) ->
    'AbSqlBean':getForItem(This, Argument1, Argument2).

createTableStatement(This) ->
        StringBuffer = 'StringMaker':new(),
        (fun(Target_N68518) -> (erlang:get({Target_N68518, '$class'})):append(Target_N68518, erlang:get({erlang:get({This, sqlTypeStrings}), 'MAX_CHAR_COLUMN_NOT_NULL'})) end)((fun(Target_N68525) -> (erlang:get({Target_N68525, '$class'})):append(Target_N68525, erlang:get(allbinary_java:static_key('DownloadItemData', 'LICENSE_FILE'))) end)((fun(Target_N68532) -> (erlang:get({Target_N68532, '$class'})):append(Target_N68532, erlang:get({erlang:get({This, sqlTypeStrings}), 'MAX_CHAR_COLUMN_NOT_NULL'})) end)((fun(Target_N68539) -> (erlang:get({Target_N68539, '$class'})):append(Target_N68539, erlang:get(allbinary_java:static_key('DownloadItemData', 'PLATFORM'))) end)((fun(Target_N68546) -> (erlang:get({Target_N68546, '$class'})):append(Target_N68546, erlang:get({erlang:get({This, sqlTypeStrings}), 'MAX_CHAR_COLUMN_NOT_NULL'})) end)((fun(Target_N68553) -> (erlang:get({Target_N68553, '$class'})):append(Target_N68553, erlang:get(allbinary_java:static_key('DownloadItemData', 'SYSTEM'))) end)((fun(Target_N68560) -> (erlang:get({Target_N68560, '$class'})):append(Target_N68560, erlang:get({erlang:get({This, sqlTypeStrings}), 'BLOB_NOT_NULL'})) end)((fun(Target_N68567) -> (erlang:get({Target_N68567, '$class'})):append(Target_N68567, erlang:get(allbinary_java:static_key('DownloadItemData', 'CHANGES'))) end)((fun(Target_N68574) -> (erlang:get({Target_N68574, '$class'})):append(Target_N68574, erlang:get({erlang:get({This, sqlTypeStrings}), 'MAX_CHAR_COLUMN_NOT_NULL'})) end)((fun(Target_N68581) -> (erlang:get({Target_N68581, '$class'})):append(Target_N68581, erlang:get(allbinary_java:static_key('DownloadItemData', 'VERSION'))) end)((fun(Target_N68588) -> (erlang:get({Target_N68588, '$class'})):append(Target_N68588, erlang:get({erlang:get({This, sqlTypeStrings}), 'MAX_CHAR_COLUMN_NOT_NULL'})) end)((fun(Target_N68595) -> (erlang:get({Target_N68595, '$class'})):append(Target_N68595, erlang:get(allbinary_java:static_key('DownloadItemData', 'SPECIAL_NAME'))) end)((fun(Target_N68602) -> (erlang:get({Target_N68602, '$class'})):append(Target_N68602, erlang:get({erlang:get({This, sqlTypeStrings}), 'MAX_CHAR_COLUMN_NOT_NULL'})) end)((fun(Target_N68609) -> (erlang:get({Target_N68609, '$class'})):append(Target_N68609, erlang:get({'EntryData':getInstance(), 'ENABLE'})) end)((fun(Target_N68616) -> (erlang:get({Target_N68616, '$class'})):append(Target_N68616, erlang:get({erlang:get({This, sqlTypeStrings}), 'MAX_BIG_INT_UNSIGNED_NOT_NULL'})) end)((fun(Target_N68623) -> (erlang:get({Target_N68623, '$class'})):append(Target_N68623, erlang:get({erlang:get({This, basicItemData}), 'ID'})) end)((fun(Target_N68630) -> (erlang:get({Target_N68630, '$class'})):append(Target_N68630, erlang:get({erlang:get({This, sqlTypeStrings}), 'MAX_BIG_INT_UNSIGNED_NOT_NULL'})) end)((fun(Target_N68637) -> (erlang:get({Target_N68637, '$class'})):append(Target_N68637, erlang:get(allbinary_java:static_key('DownloadItemData', 'ID'))) end)((fun(Target_N68644) -> (erlang:get({Target_N68644, '$class'})):append(Target_N68644, erlang:get({erlang:get({This, sqlStrings}), 'START'})) end)((fun(Target_N68651) -> (erlang:get({Target_N68651, '$class'})):append(Target_N68651, erlang:get({This, tableName})) end)((erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({erlang:get({This, sqlStrings}), 'CREATE_TABLE'})))))))))))))))))))))),
        (fun(Target_N69130) -> (erlang:get({Target_N69130, '$class'})):append(Target_N69130, erlang:get({erlang:get({This, sqlStrings}), 'END'})) end)((fun(Target_N69137) -> (erlang:get({Target_N69137, '$class'})):append(Target_N69137, erlang:get(allbinary_java:static_key('DownloadItemData', 'ID'))) end)((fun(Target_N69144) -> (erlang:get({Target_N69144, '$class'})):append(Target_N69144, erlang:get({erlang:get({This, sqlStrings}), 'PRIMARY_KEY'})) end)((fun(Target_N69151) -> (erlang:get({Target_N69151, '$class'})):append(Target_N69151, erlang:get({erlang:get({This, sqlTypeStrings}), 'MAX_BIG_INT_UNSIGNED_NOT_NULL'})) end)((fun(Target_N69158) -> (erlang:get({Target_N69158, '$class'})):append(Target_N69158, erlang:get({'EntryData':getInstance(), 'LASTMODIFIED'})) end)((fun(Target_N69165) -> (erlang:get({Target_N69165, '$class'})):append(Target_N69165, erlang:get({erlang:get({This, sqlTypeStrings}), 'MAX_BIG_INT_UNSIGNED_NOT_NULL'})) end)((fun(Target_N69172) -> (erlang:get({Target_N69172, '$class'})):append(Target_N69172, erlang:get({'EntryData':getInstance(), 'TIMECREATED'})) end)((fun(Target_N69179) -> (erlang:get({Target_N69179, '$class'})):append(Target_N69179, erlang:get({erlang:get({This, sqlTypeStrings}), 'MAX_BIG_INT_UNSIGNED_NOT_NULL'})) end)((fun(Target_N69186) -> (erlang:get({Target_N69186, '$class'})):append(Target_N69186, erlang:get(allbinary_java:static_key('DownloadItemData', 'RETRIES'))) end)((fun(Target_N69193) -> (erlang:get({Target_N69193, '$class'})):append(Target_N69193, erlang:get({erlang:get({This, sqlTypeStrings}), 'MAX_BIG_INT_UNSIGNED_NOT_NULL'})) end)((fun(Target_N69200) -> (erlang:get({Target_N69200, '$class'})):append(Target_N69200, erlang:get(allbinary_java:static_key('DownloadItemData', 'VALID_TIME'))) end)((fun(Target_N69207) -> (erlang:get({Target_N69207, '$class'})):append(Target_N69207, erlang:get({erlang:get({This, sqlTypeStrings}), 'MAX_BIG_INT_UNSIGNED_NOT_NULL'})) end)((fun(Target_N69214) -> (erlang:get({Target_N69214, '$class'})):append(Target_N69214, erlang:get(allbinary_java:static_key('DownloadItemData', 'SIZE'))) end)((fun(Target_N69221) -> (erlang:get({Target_N69221, '$class'})):append(Target_N69221, erlang:get({erlang:get({This, sqlTypeStrings}), 'MAX_CHAR_COLUMN_NOT_NULL'})) end)((erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get(allbinary_java:static_key('DownloadItemData', 'FILE'))))))))))))))))),
        (erlang:get({StringBuffer, '$class'})):toString(StringBuffer).

createTable(This) ->
        'AbSqlBean':createTable(This, (erlang:get({This, '$class'})):createTableStatement(This)).

dropTable(This) ->
        'AbSqlBean':dropTable(This).

