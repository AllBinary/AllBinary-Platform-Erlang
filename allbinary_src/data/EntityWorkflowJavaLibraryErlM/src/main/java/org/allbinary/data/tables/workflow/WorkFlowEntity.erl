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
% package org.allbinary.data.tables.workflow
% import java.util.HashMap
% import org.allbinary.util.BasicArrayList
% import org.allbinary.util.BasicArrayListD
% import org.allbinary.business.DynamicObjectData
% import org.allbinary.business.context.modules.storefront.StoreFrontData
% import org.allbinary.business.entry.EntryData
% import org.allbinary.business.init.db.UserDbInitInfo
% import org.allbinary.logic.StdUtil
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.logic.communication.sql.AbSqlBean
% import org.allbinary.logic.control.workflow.DbWorkFlowFactory
% import org.allbinary.logic.control.workflow.WorkFlowData
% import org.allbinary.logic.control.workflow.WorkFlowInterface
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.logic.system.security.licensing.AbeClientInformationInterface
% import org.allbinary.logic.system.security.licensing.LicensingException
% import org.allbinary.logic.system.security.licensing.ServiceClientInformationInterfaceFactory
% import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory
% import org.allbinary.logic.communication.log.config.type.LogConfigTypes

-module('WorkFlowEntity').
-allbinary_package('org.allbinary.data.tables.workflow').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
% implements WorkFlowEntityInterface
-allbinary_super(['AbSqlBean']).
-allbinary_implements(['WorkFlowEntityInterface']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('AbSqlBean', Function, Arguments).

init_fields(This) ->
    put({This, logUtil}, 'LogUtil':getInstance()),
    put({This, abeClientInformation}, 'ServiceClientInformationInterfaceFactory':getInstance()),
    put({This, tableName}, "workflows"),
    put({This, 'METHOD_GET'}, "get()"),
    put({This, 'METHOD_UPDATE'}, "update"),
    ok.


new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
        'AbSqlBean':'$init'(This, 'UserDbInitInfo':new()),
        init_fields(This),
        (get({This, '$class'})):setTableName(This, get({This, tableName})).

insert(This, Values) ->
        try
            'AbSqlBean':insert(This, Values),
            case (fun(Target_N66580) -> (get({Target_N66580, '$class'})):contains(Target_N66580, get({'LogConfigTypeFactory':getInstance(), 'SQLLOGGING'})) end)(get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (get({get({This, logUtil}), '$class'})):putF(get({This, logUtil}), get({get({This, commonStrings}), 'SUCCESS'}), This, get(allbinary_java:static_key('AbSqlBean', 'INSERT')));
                false -> ok
            end
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            case (fun(Target_N66710) -> (get({Target_N66710, '$class'})):contains(Target_N66710, get({'LogConfigTypeFactory':getInstance(), 'SQLLOGGING'})) end)(get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (get({get({This, logUtil}), '$class'})):put(get({This, logUtil}), get({get({This, commonStrings}), 'FAILURE'}), This, get(allbinary_java:static_key('AbSqlBean', 'INSERT')), E);
                false -> ok
            end
        end.

delete(This, Name, StoreName) when (is_list(Name) orelse Name =:= undefined), (is_list(StoreName) orelse StoreName =:= undefined) ->
        try
            KeysAndValues = (fun(Target_N66933) -> (get({Target_N66933, '$class'})):createHashMap(Target_N66933) end)('StdUtil':getInstance()),
            (get({KeysAndValues, '$class'})):put(KeysAndValues, get({'WorkFlowData':getInstance(), 'NAME'}), Name),
            (get({KeysAndValues, '$class'})):put(KeysAndValues, get({'StoreFrontData':getInstance(), 'NAME'}), StoreName),
            'AbSqlBean':deleteWhere(This, KeysAndValues),
            case (fun(Target_N67112) -> (get({Target_N67112, '$class'})):contains(Target_N67112, get({'LogConfigTypeFactory':getInstance(), 'SQLLOGGING'})) end)(get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (get({get({This, logUtil}), '$class'})):putF(get({This, logUtil}), get({get({This, commonStrings}), 'SUCCESS'}), This, get({get({This, commonStrings}), delete}));
                false -> ok
            end
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            case (fun(Target_N67253) -> (get({Target_N67253, '$class'})):contains(Target_N67253, get({'LogConfigTypeFactory':getInstance(), 'SQLLOGGING'})) end)(get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (get({get({This, logUtil}), '$class'})):put(get({This, logUtil}), get({get({This, commonStrings}), 'FAILURE'}), This, get({get({This, commonStrings}), delete}), E);
                false -> ok
            end
        end;
delete(This, Argument1, Argument2) ->
    'AbSqlBean':delete(This, Argument1, Argument2).

% throws Exception, LicensingException
get(This, Name, StoreName) when (is_list(Name) orelse Name =:= undefined), (is_list(StoreName) orelse StoreName =:= undefined) ->
        try
        try
            KeysAndValues = (fun(Target_N67511) -> (get({Target_N67511, '$class'})):createHashMap(Target_N67511) end)('StdUtil':getInstance()),
            (get({KeysAndValues, '$class'})):put(KeysAndValues, get({'WorkFlowData':getInstance(), 'NAME'}), Name),
            (get({KeysAndValues, '$class'})):put(KeysAndValues, get({'StoreFrontData':getInstance(), 'NAME'}), StoreName),
            HashMap = 'AbSqlBean':getRow(This, KeysAndValues),
            throw({'$return', (fun(Target_N67723) -> (get({Target_N67723, '$class'})):getInstance(Target_N67723, get({This, abeClientInformation}), HashMap) end)('DbWorkFlowFactory':getInstance())})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            case (fun(Target_N67794) -> (get({Target_N67794, '$class'})):contains(Target_N67794, get({'LogConfigTypeFactory':getInstance(), 'SQLLOGGING'})) end)(get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (get({get({This, logUtil}), '$class'})):put(get({This, logUtil}), get({get({This, commonStrings}), 'FAILURE'}), This, get({This, 'METHOD_GET'}), E);
                false -> ok
            end,
            erlang:error(E)
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end;
get(This, Argument1, Argument2) ->
    'AbSqlBean':get(This, Argument1, Argument2).

get(This, StoreName) when (is_list(StoreName) orelse StoreName =:= undefined) ->
        try
        try
            WorkFlowsVector = 'BasicArrayListD':new(),
            KeysAndValues = (fun(Target_N68275) -> (get({Target_N68275, '$class'})):createHashMap(Target_N68275) end)('StdUtil':getInstance()),
            (get({KeysAndValues, '$class'})):put(KeysAndValues, get({'StoreFrontData':getInstance(), 'NAME'}), StoreName),
            HashMapVector = 'AbSqlBean':getRows(This, KeysAndValues),
            Size = (get({HashMapVector, '$class'})):size(HashMapVector),
            lists:foreach(fun(I) ->
                WorkFlowHashMap = (get({HashMapVector, '$class'})):get(HashMapVector, I),
                case (WorkFlowHashMap =/= undefined) of
                    true ->
                    (get({WorkFlowsVector, '$class'})):add(WorkFlowsVector, (fun(Target_N68576) -> (get({Target_N68576, '$class'})):getInstance(Target_N68576, get({This, abeClientInformation}), WorkFlowHashMap) end)('DbWorkFlowFactory':getInstance()));
                    false -> ok
                end
            end, lists:seq(0, Size - 1)),
            throw({'$return', WorkFlowsVector})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            case (fun(Target_N68718) -> (get({Target_N68718, '$class'})):contains(Target_N68718, get({'LogConfigTypeFactory':getInstance(), 'SQLLOGGING'})) end)(get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (get({get({This, logUtil}), '$class'})):put(get({This, logUtil}), get({get({This, commonStrings}), 'FAILURE'}), This, get({This, 'METHOD_GET'}), E);
                false -> ok
            end,
            throw({'$return', undefined})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end;
get(This, Argument1) ->
    'AbSqlBean':get(This, Argument1).

update(This, UpdatedValues) ->
        try
            WherekeysAndValues = (fun(Target_N68942) -> (get({Target_N68942, '$class'})):createHashMap(Target_N68942) end)('StdUtil':getInstance()),
            (get({WherekeysAndValues, '$class'})):put(WherekeysAndValues, get({'WorkFlowData':getInstance(), 'NAME'}), (get({UpdatedValues, '$class'})):get(UpdatedValues, get({'WorkFlowData':getInstance(), 'NAME'}))),
            (get({WherekeysAndValues, '$class'})):put(WherekeysAndValues, get({'StoreFrontData':getInstance(), 'NAME'}), (get({UpdatedValues, '$class'})):get(UpdatedValues, get({'StoreFrontData':getInstance(), 'NAME'}))),
            'AbSqlBean':updateWhere(This, WherekeysAndValues, UpdatedValues)
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            case (fun(Target_N69235) -> (get({Target_N69235, '$class'})):contains(Target_N69235, get({'LogConfigTypeFactory':getInstance(), 'SQLLOGGING'})) end)(get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (get({get({This, logUtil}), '$class'})):put(get({This, logUtil}), get({get({This, commonStrings}), 'FAILURE'}), This, get({This, 'METHOD_UPDATE'}), E);
                false -> ok
            end
        end.

createTableStatement(This) ->
        WorkFlowData = 'WorkFlowData':getInstance(),
        StringBuffer = 'StringMaker':new(),
        (fun(Target_N69524) -> (get({Target_N69524, '$class'})):append(Target_N69524, get({get({This, sqlStrings}), 'END'})) end)((fun(Target_N69531) -> (get({Target_N69531, '$class'})):append(Target_N69531, get({WorkFlowData, 'NAME'})) end)((fun(Target_N69538) -> (get({Target_N69538, '$class'})):append(Target_N69538, get({get({This, sqlStrings}), 'PRIMARY_KEY'})) end)((fun(Target_N69545) -> (get({Target_N69545, '$class'})):append(Target_N69545, get({get({This, sqlTypeStrings}), 'MAX_BIG_INT_UNSIGNED_NOT_NULL'})) end)((fun(Target_N69552) -> (get({Target_N69552, '$class'})):append(Target_N69552, get({'EntryData':getInstance(), 'LASTMODIFIED'})) end)((fun(Target_N69559) -> (get({Target_N69559, '$class'})):append(Target_N69559, get({get({This, sqlTypeStrings}), 'MAX_BIG_INT_UNSIGNED_NOT_NULL'})) end)((fun(Target_N69566) -> (get({Target_N69566, '$class'})):append(Target_N69566, get({'EntryData':getInstance(), 'TIMECREATED'})) end)((fun(Target_N69573) -> (get({Target_N69573, '$class'})):append(Target_N69573, get({get({This, sqlTypeStrings}), 'BLOB_NOT_NULL'})) end)((fun(Target_N69580) -> (get({Target_N69580, '$class'})):append(Target_N69580, get({WorkFlowData, 'DATA'})) end)((fun(Target_N69587) -> (get({Target_N69587, '$class'})):append(Target_N69587, get({get({This, sqlTypeStrings}), 'MAX_CHAR_COLUMN_NOT_NULL'})) end)((fun(Target_N69594) -> (get({Target_N69594, '$class'})):append(Target_N69594, get(allbinary_java:static_key('DynamicObjectData', 'NAME'))) end)((fun(Target_N69601) -> (get({Target_N69601, '$class'})):append(Target_N69601, get({get({This, sqlTypeStrings}), 'MAX_CHAR_COLUMN_NOT_NULL'})) end)((fun(Target_N69608) -> (get({Target_N69608, '$class'})):append(Target_N69608, get({'StoreFrontData':getInstance(), 'NAME'})) end)((fun(Target_N69615) -> (get({Target_N69615, '$class'})):append(Target_N69615, get({get({This, sqlTypeStrings}), 'MAX_CHAR_COLUMN_NOT_NULL'})) end)((fun(Target_N69622) -> (get({Target_N69622, '$class'})):append(Target_N69622, get({WorkFlowData, 'NAME'})) end)((fun(Target_N69629) -> (get({Target_N69629, '$class'})):append(Target_N69629, get({get({This, sqlStrings}), 'START'})) end)((fun(Target_N69636) -> (get({Target_N69636, '$class'})):append(Target_N69636, get({This, tableName})) end)((get({StringBuffer, '$class'})):append(StringBuffer, get({get({This, sqlStrings}), 'CREATE_TABLE'}))))))))))))))))))),
        (get({StringBuffer, '$class'})):toString(StringBuffer).

createTable(This) ->
        'AbSqlBean':createTable(This, (get({This, '$class'})):createTableStatement(This)).

dropTable(This) ->
        'AbSqlBean':dropTable(This).

