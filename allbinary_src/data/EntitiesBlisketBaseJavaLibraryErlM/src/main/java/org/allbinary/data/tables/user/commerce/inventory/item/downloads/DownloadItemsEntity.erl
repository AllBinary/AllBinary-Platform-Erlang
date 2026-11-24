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
    put({This, logUtil}, 'LogUtil':getInstance()),
    put({This, basicItemData}, 'BasicItemData':getInstance()),
    put({This, tableName}, "downloaditems"),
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
            case (fun(Target_N66379) -> (get({Target_N66379, '$class'})):contains(Target_N66379, get({'LogConfigTypeFactory':getInstance(), 'SQLLOGGING'})) end)(get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (get({get({This, logUtil}), '$class'})):putF(get({This, logUtil}), get({get({This, commonStrings}), 'SUCCESS'}), This, get(allbinary_java:static_key('AbSqlBean', 'INSERT')));
                false -> ok
            end
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            case (fun(Target_N66509) -> (get({Target_N66509, '$class'})):contains(Target_N66509, get({'LogConfigTypeFactory':getInstance(), 'SQLLOGGING'})) end)(get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (get({get({This, logUtil}), '$class'})):put(get({This, logUtil}), get({get({This, commonStrings}), 'FAILURE'}), This, get(allbinary_java:static_key('AbSqlBean', 'INSERT')), E);
                false -> ok
            end
        end.

delete(This, Value) when (is_list(Value) orelse Value =:= undefined) ->
        try
            'AbSqlBean':deleteWhere(This, get(allbinary_java:static_key('DownloadItemData', 'ID')), Value),
            case (fun(Target_N66752) -> (get({Target_N66752, '$class'})):contains(Target_N66752, get({'LogConfigTypeFactory':getInstance(), 'SQLLOGGING'})) end)(get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (get({get({This, logUtil}), '$class'})):putF(get({This, logUtil}), get({get({This, commonStrings}), 'SUCCESS'}), This, get({get({This, commonStrings}), delete}));
                false -> ok
            end
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            case (fun(Target_N66893) -> (get({Target_N66893, '$class'})):contains(Target_N66893, get({'LogConfigTypeFactory':getInstance(), 'SQLLOGGING'})) end)(get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (get({get({This, logUtil}), '$class'})):put(get({This, logUtil}), get({get({This, commonStrings}), 'FAILURE'}), This, get({get({This, commonStrings}), delete}), E);
                false -> ok
            end
        end;
delete(This, Argument1) ->
    'AbSqlBean':delete(This, Argument1).

update(This, UpdatedValues) ->
        'AbSqlBean':updateWhere(This, get(allbinary_java:static_key('DownloadItemData', 'ID')), (get({UpdatedValues, '$class'})):get(UpdatedValues, get(allbinary_java:static_key('DownloadItemData', 'ID'))), UpdatedValues).

getForItem(This, Id) when (is_list(Id) orelse Id =:= undefined) ->
        ReturnVector = 'BasicArrayListD':new(),
        KeysAndValues = (fun(Target_N67278) -> (get({Target_N67278, '$class'})):createHashMap(Target_N67278) end)('StdUtil':getInstance()),
        (get({KeysAndValues, '$class'})):put(KeysAndValues, get({get({This, basicItemData}), 'ID'}), Id),
        Vector = 'AbSqlBean':getRows(This, KeysAndValues),
        Size = (get({Vector, '$class'})):size(Vector),
        lists:foreach(fun(Index) ->
            HashMap = (get({Vector, '$class'})):get(Vector, Index),
            (get({ReturnVector, '$class'})):add(ReturnVector, 'DownloadableItem':new(HashMap))
        end, lists:seq(0, Size - 1)),
        case (fun(Target_N67649) -> (get({Target_N67649, '$class'})):contains(Target_N67649, get({'LogConfigTypeFactory':getInstance(), 'SQLLOGGING'})) end)(get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
            true ->
            (get({get({This, logUtil}), '$class'})):putF(get({This, logUtil}), allbinary_java:string_concat(["Found: ", Size]), This, "getForItem");
            false -> ok
        end,
        ReturnVector;
getForItem(This, Argument1) ->
    'AbSqlBean':getForItem(This, Argument1).

getForItem(This, Id, DownloadItemId) when (is_list(Id) orelse Id =:= undefined), (is_list(DownloadItemId) orelse DownloadItemId =:= undefined) ->
        ReturnVector = 'BasicArrayListD':new(),
        KeysAndValues = (fun(Target_N67870) -> (get({Target_N67870, '$class'})):createHashMap(Target_N67870) end)('StdUtil':getInstance()),
        (get({KeysAndValues, '$class'})):put(KeysAndValues, get({get({This, basicItemData}), 'ID'}), Id),
        (get({KeysAndValues, '$class'})):put(KeysAndValues, get(allbinary_java:static_key('DownloadItemData', 'ID')), DownloadItemId),
        Vector = 'AbSqlBean':getRows(This, KeysAndValues),
        Size = (get({Vector, '$class'})):size(Vector),
        lists:foreach(fun(Index) ->
            HashMap = (get({Vector, '$class'})):get(Vector, Index),
            (get({ReturnVector, '$class'})):add(ReturnVector, 'DownloadableItem':new(HashMap))
        end, lists:seq(0, Size - 1)),
        case (fun(Target_N68288) -> (get({Target_N68288, '$class'})):contains(Target_N68288, get({'LogConfigTypeFactory':getInstance(), 'SQLLOGGING'})) end)(get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
            true ->
            (get({get({This, logUtil}), '$class'})):putF(get({This, logUtil}), allbinary_java:string_concat(["Found: ", Size]), This, "getForItem");
            false -> ok
        end,
        ReturnVector;
getForItem(This, Argument1, Argument2) ->
    'AbSqlBean':getForItem(This, Argument1, Argument2).

createTableStatement(This) ->
        StringBuffer = 'StringMaker':new(),
        (fun(Target_N68518) -> (get({Target_N68518, '$class'})):append(Target_N68518, get({get({This, sqlTypeStrings}), 'MAX_CHAR_COLUMN_NOT_NULL'})) end)((fun(Target_N68525) -> (get({Target_N68525, '$class'})):append(Target_N68525, get(allbinary_java:static_key('DownloadItemData', 'LICENSE_FILE'))) end)((fun(Target_N68532) -> (get({Target_N68532, '$class'})):append(Target_N68532, get({get({This, sqlTypeStrings}), 'MAX_CHAR_COLUMN_NOT_NULL'})) end)((fun(Target_N68539) -> (get({Target_N68539, '$class'})):append(Target_N68539, get(allbinary_java:static_key('DownloadItemData', 'PLATFORM'))) end)((fun(Target_N68546) -> (get({Target_N68546, '$class'})):append(Target_N68546, get({get({This, sqlTypeStrings}), 'MAX_CHAR_COLUMN_NOT_NULL'})) end)((fun(Target_N68553) -> (get({Target_N68553, '$class'})):append(Target_N68553, get(allbinary_java:static_key('DownloadItemData', 'SYSTEM'))) end)((fun(Target_N68560) -> (get({Target_N68560, '$class'})):append(Target_N68560, get({get({This, sqlTypeStrings}), 'BLOB_NOT_NULL'})) end)((fun(Target_N68567) -> (get({Target_N68567, '$class'})):append(Target_N68567, get(allbinary_java:static_key('DownloadItemData', 'CHANGES'))) end)((fun(Target_N68574) -> (get({Target_N68574, '$class'})):append(Target_N68574, get({get({This, sqlTypeStrings}), 'MAX_CHAR_COLUMN_NOT_NULL'})) end)((fun(Target_N68581) -> (get({Target_N68581, '$class'})):append(Target_N68581, get(allbinary_java:static_key('DownloadItemData', 'VERSION'))) end)((fun(Target_N68588) -> (get({Target_N68588, '$class'})):append(Target_N68588, get({get({This, sqlTypeStrings}), 'MAX_CHAR_COLUMN_NOT_NULL'})) end)((fun(Target_N68595) -> (get({Target_N68595, '$class'})):append(Target_N68595, get(allbinary_java:static_key('DownloadItemData', 'SPECIAL_NAME'))) end)((fun(Target_N68602) -> (get({Target_N68602, '$class'})):append(Target_N68602, get({get({This, sqlTypeStrings}), 'MAX_CHAR_COLUMN_NOT_NULL'})) end)((fun(Target_N68609) -> (get({Target_N68609, '$class'})):append(Target_N68609, get({'EntryData':getInstance(), 'ENABLE'})) end)((fun(Target_N68616) -> (get({Target_N68616, '$class'})):append(Target_N68616, get({get({This, sqlTypeStrings}), 'MAX_BIG_INT_UNSIGNED_NOT_NULL'})) end)((fun(Target_N68623) -> (get({Target_N68623, '$class'})):append(Target_N68623, get({get({This, basicItemData}), 'ID'})) end)((fun(Target_N68630) -> (get({Target_N68630, '$class'})):append(Target_N68630, get({get({This, sqlTypeStrings}), 'MAX_BIG_INT_UNSIGNED_NOT_NULL'})) end)((fun(Target_N68637) -> (get({Target_N68637, '$class'})):append(Target_N68637, get(allbinary_java:static_key('DownloadItemData', 'ID'))) end)((fun(Target_N68644) -> (get({Target_N68644, '$class'})):append(Target_N68644, get({get({This, sqlStrings}), 'START'})) end)((fun(Target_N68651) -> (get({Target_N68651, '$class'})):append(Target_N68651, get({This, tableName})) end)((get({StringBuffer, '$class'})):append(StringBuffer, get({get({This, sqlStrings}), 'CREATE_TABLE'})))))))))))))))))))))),
        (fun(Target_N69130) -> (get({Target_N69130, '$class'})):append(Target_N69130, get({get({This, sqlStrings}), 'END'})) end)((fun(Target_N69137) -> (get({Target_N69137, '$class'})):append(Target_N69137, get(allbinary_java:static_key('DownloadItemData', 'ID'))) end)((fun(Target_N69144) -> (get({Target_N69144, '$class'})):append(Target_N69144, get({get({This, sqlStrings}), 'PRIMARY_KEY'})) end)((fun(Target_N69151) -> (get({Target_N69151, '$class'})):append(Target_N69151, get({get({This, sqlTypeStrings}), 'MAX_BIG_INT_UNSIGNED_NOT_NULL'})) end)((fun(Target_N69158) -> (get({Target_N69158, '$class'})):append(Target_N69158, get({'EntryData':getInstance(), 'LASTMODIFIED'})) end)((fun(Target_N69165) -> (get({Target_N69165, '$class'})):append(Target_N69165, get({get({This, sqlTypeStrings}), 'MAX_BIG_INT_UNSIGNED_NOT_NULL'})) end)((fun(Target_N69172) -> (get({Target_N69172, '$class'})):append(Target_N69172, get({'EntryData':getInstance(), 'TIMECREATED'})) end)((fun(Target_N69179) -> (get({Target_N69179, '$class'})):append(Target_N69179, get({get({This, sqlTypeStrings}), 'MAX_BIG_INT_UNSIGNED_NOT_NULL'})) end)((fun(Target_N69186) -> (get({Target_N69186, '$class'})):append(Target_N69186, get(allbinary_java:static_key('DownloadItemData', 'RETRIES'))) end)((fun(Target_N69193) -> (get({Target_N69193, '$class'})):append(Target_N69193, get({get({This, sqlTypeStrings}), 'MAX_BIG_INT_UNSIGNED_NOT_NULL'})) end)((fun(Target_N69200) -> (get({Target_N69200, '$class'})):append(Target_N69200, get(allbinary_java:static_key('DownloadItemData', 'VALID_TIME'))) end)((fun(Target_N69207) -> (get({Target_N69207, '$class'})):append(Target_N69207, get({get({This, sqlTypeStrings}), 'MAX_BIG_INT_UNSIGNED_NOT_NULL'})) end)((fun(Target_N69214) -> (get({Target_N69214, '$class'})):append(Target_N69214, get(allbinary_java:static_key('DownloadItemData', 'SIZE'))) end)((fun(Target_N69221) -> (get({Target_N69221, '$class'})):append(Target_N69221, get({get({This, sqlTypeStrings}), 'MAX_CHAR_COLUMN_NOT_NULL'})) end)((get({StringBuffer, '$class'})):append(StringBuffer, get(allbinary_java:static_key('DownloadItemData', 'FILE'))))))))))))))))),
        (get({StringBuffer, '$class'})):toString(StringBuffer).

createTable(This) ->
        'AbSqlBean':createTable(This, (get({This, '$class'})):createTableStatement(This)).

dropTable(This) ->
        'AbSqlBean':dropTable(This).

