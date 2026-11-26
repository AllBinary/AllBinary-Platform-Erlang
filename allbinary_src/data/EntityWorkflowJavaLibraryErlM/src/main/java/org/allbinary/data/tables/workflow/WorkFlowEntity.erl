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
    erlang:put({This, logUtil}, 'LogUtil':getInstance()),
    erlang:put({This, abeClientInformation}, 'ServiceClientInformationInterfaceFactory':getInstance()),
    erlang:put({This, tableName}, "workflows"),
    erlang:put({This, 'METHOD_GET'}, "get()"),
    erlang:put({This, 'METHOD_UPDATE'}, "update"),
    ok.


new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
        'AbSqlBean':'$init'(This, 'UserDbInitInfo':new()),
        init_fields(This),
        (erlang:get({This, '$class'})):setTableName(This, erlang:get({This, tableName})).

insert(This, Values) ->
        try
            'AbSqlBean':insert(This, Values),
            case (fun(Target_N66580) -> (erlang:get({Target_N66580, '$class'})):contains(Target_N66580, erlang:get({'LogConfigTypeFactory':getInstance(), 'SQLLOGGING'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N66639) -> (erlang:get({Target_N66639, '$class'})):putF(Target_N66639, erlang:get({erlang:get({This, commonStrings}), 'SUCCESS'}), This, erlang:get(allbinary_java:static_key('AbSqlBean', 'INSERT'))) end)(erlang:get({This, logUtil}));
                false -> ok
            end
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            case (fun(Target_N66710) -> (erlang:get({Target_N66710, '$class'})):contains(Target_N66710, erlang:get({'LogConfigTypeFactory':getInstance(), 'SQLLOGGING'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N66769) -> (erlang:get({Target_N66769, '$class'})):put(Target_N66769, erlang:get({erlang:get({This, commonStrings}), 'FAILURE'}), This, erlang:get(allbinary_java:static_key('AbSqlBean', 'INSERT')), E) end)(erlang:get({This, logUtil}));
                false -> ok
            end
        end.

delete(This, Name, StoreName) when (is_list(Name) orelse Name =:= undefined), (is_list(StoreName) orelse StoreName =:= undefined) ->
        try
            KeysAndValues = (fun(Target_N66933) -> (erlang:get({Target_N66933, '$class'})):createHashMap(Target_N66933) end)('StdUtil':getInstance()),
            (erlang:get({KeysAndValues, '$class'})):put(KeysAndValues, erlang:get({'WorkFlowData':getInstance(), 'NAME'}), Name),
            (erlang:get({KeysAndValues, '$class'})):put(KeysAndValues, erlang:get({'StoreFrontData':getInstance(), 'NAME'}), StoreName),
            'AbSqlBean':deleteWhere(This, KeysAndValues),
            case (fun(Target_N67112) -> (erlang:get({Target_N67112, '$class'})):contains(Target_N67112, erlang:get({'LogConfigTypeFactory':getInstance(), 'SQLLOGGING'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N67171) -> (erlang:get({Target_N67171, '$class'})):putF(Target_N67171, erlang:get({erlang:get({This, commonStrings}), 'SUCCESS'}), This, erlang:get({erlang:get({This, commonStrings}), delete})) end)(erlang:get({This, logUtil}));
                false -> ok
            end
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            case (fun(Target_N67253) -> (erlang:get({Target_N67253, '$class'})):contains(Target_N67253, erlang:get({'LogConfigTypeFactory':getInstance(), 'SQLLOGGING'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N67312) -> (erlang:get({Target_N67312, '$class'})):put(Target_N67312, erlang:get({erlang:get({This, commonStrings}), 'FAILURE'}), This, erlang:get({erlang:get({This, commonStrings}), delete}), E) end)(erlang:get({This, logUtil}));
                false -> ok
            end
        end;
delete(This, Argument1, Argument2) ->
    'AbSqlBean':delete(This, Argument1, Argument2).

% throws Exception, LicensingException
get(This, Name, StoreName) when (is_list(Name) orelse Name =:= undefined), (is_list(StoreName) orelse StoreName =:= undefined) ->
        try
        try
            KeysAndValues = (fun(Target_N67511) -> (erlang:get({Target_N67511, '$class'})):createHashMap(Target_N67511) end)('StdUtil':getInstance()),
            (erlang:get({KeysAndValues, '$class'})):put(KeysAndValues, erlang:get({'WorkFlowData':getInstance(), 'NAME'}), Name),
            (erlang:get({KeysAndValues, '$class'})):put(KeysAndValues, erlang:get({'StoreFrontData':getInstance(), 'NAME'}), StoreName),
            HashMap = 'AbSqlBean':getRow(This, KeysAndValues),
            throw({'$return', (fun(Target_N67723) -> (erlang:get({Target_N67723, '$class'})):getInstance(Target_N67723, erlang:get({This, abeClientInformation}), HashMap) end)('DbWorkFlowFactory':getInstance())})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            case (fun(Target_N67794) -> (erlang:get({Target_N67794, '$class'})):contains(Target_N67794, erlang:get({'LogConfigTypeFactory':getInstance(), 'SQLLOGGING'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N67853) -> (erlang:get({Target_N67853, '$class'})):put(Target_N67853, erlang:get({erlang:get({This, commonStrings}), 'FAILURE'}), This, erlang:get({This, 'METHOD_GET'}), E) end)(erlang:get({This, logUtil}));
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
            KeysAndValues = (fun(Target_N68275) -> (erlang:get({Target_N68275, '$class'})):createHashMap(Target_N68275) end)('StdUtil':getInstance()),
            (erlang:get({KeysAndValues, '$class'})):put(KeysAndValues, erlang:get({'StoreFrontData':getInstance(), 'NAME'}), StoreName),
            HashMapVector = 'AbSqlBean':getRows(This, KeysAndValues),
            Size = (erlang:get({HashMapVector, '$class'})):size(HashMapVector),
            lists:foreach(fun(I) ->
                WorkFlowHashMap = (erlang:get({HashMapVector, '$class'})):get(HashMapVector, I),
                case (WorkFlowHashMap =/= undefined) of
                    true ->
                    (erlang:get({WorkFlowsVector, '$class'})):add(WorkFlowsVector, (fun(Target_N68576) -> (erlang:get({Target_N68576, '$class'})):getInstance(Target_N68576, erlang:get({This, abeClientInformation}), WorkFlowHashMap) end)('DbWorkFlowFactory':getInstance()));
                    false -> ok
                end
            end, lists:seq(0, Size - 1)),
            throw({'$return', WorkFlowsVector})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            case (fun(Target_N68718) -> (erlang:get({Target_N68718, '$class'})):contains(Target_N68718, erlang:get({'LogConfigTypeFactory':getInstance(), 'SQLLOGGING'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N68777) -> (erlang:get({Target_N68777, '$class'})):put(Target_N68777, erlang:get({erlang:get({This, commonStrings}), 'FAILURE'}), This, erlang:get({This, 'METHOD_GET'}), E) end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            throw({'$return', undefined})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end;
get(This, Argument1) ->
    'AbSqlBean':get(This, Argument1).

update(This, UpdatedValues) ->
        try
            WherekeysAndValues = (fun(Target_N68942) -> (erlang:get({Target_N68942, '$class'})):createHashMap(Target_N68942) end)('StdUtil':getInstance()),
            (erlang:get({WherekeysAndValues, '$class'})):put(WherekeysAndValues, erlang:get({'WorkFlowData':getInstance(), 'NAME'}), (erlang:get({UpdatedValues, '$class'})):get(UpdatedValues, erlang:get({'WorkFlowData':getInstance(), 'NAME'}))),
            (erlang:get({WherekeysAndValues, '$class'})):put(WherekeysAndValues, erlang:get({'StoreFrontData':getInstance(), 'NAME'}), (erlang:get({UpdatedValues, '$class'})):get(UpdatedValues, erlang:get({'StoreFrontData':getInstance(), 'NAME'}))),
            'AbSqlBean':updateWhere(This, WherekeysAndValues, UpdatedValues)
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            case (fun(Target_N69235) -> (erlang:get({Target_N69235, '$class'})):contains(Target_N69235, erlang:get({'LogConfigTypeFactory':getInstance(), 'SQLLOGGING'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N69294) -> (erlang:get({Target_N69294, '$class'})):put(Target_N69294, erlang:get({erlang:get({This, commonStrings}), 'FAILURE'}), This, erlang:get({This, 'METHOD_UPDATE'}), E) end)(erlang:get({This, logUtil}));
                false -> ok
            end
        end.

createTableStatement(This) ->
        WorkFlowData = 'WorkFlowData':getInstance(),
        StringBuffer = 'StringMaker':new(),
        (fun(Target_N69524) -> (erlang:get({Target_N69524, '$class'})):append(Target_N69524, erlang:get({erlang:get({This, sqlStrings}), 'END'})) end)((fun(Target_N69531) -> (erlang:get({Target_N69531, '$class'})):append(Target_N69531, erlang:get({WorkFlowData, 'NAME'})) end)((fun(Target_N69538) -> (erlang:get({Target_N69538, '$class'})):append(Target_N69538, erlang:get({erlang:get({This, sqlStrings}), 'PRIMARY_KEY'})) end)((fun(Target_N69545) -> (erlang:get({Target_N69545, '$class'})):append(Target_N69545, erlang:get({erlang:get({This, sqlTypeStrings}), 'MAX_BIG_INT_UNSIGNED_NOT_NULL'})) end)((fun(Target_N69552) -> (erlang:get({Target_N69552, '$class'})):append(Target_N69552, erlang:get({'EntryData':getInstance(), 'LASTMODIFIED'})) end)((fun(Target_N69559) -> (erlang:get({Target_N69559, '$class'})):append(Target_N69559, erlang:get({erlang:get({This, sqlTypeStrings}), 'MAX_BIG_INT_UNSIGNED_NOT_NULL'})) end)((fun(Target_N69566) -> (erlang:get({Target_N69566, '$class'})):append(Target_N69566, erlang:get({'EntryData':getInstance(), 'TIMECREATED'})) end)((fun(Target_N69573) -> (erlang:get({Target_N69573, '$class'})):append(Target_N69573, erlang:get({erlang:get({This, sqlTypeStrings}), 'BLOB_NOT_NULL'})) end)((fun(Target_N69580) -> (erlang:get({Target_N69580, '$class'})):append(Target_N69580, erlang:get({WorkFlowData, 'DATA'})) end)((fun(Target_N69587) -> (erlang:get({Target_N69587, '$class'})):append(Target_N69587, erlang:get({erlang:get({This, sqlTypeStrings}), 'MAX_CHAR_COLUMN_NOT_NULL'})) end)((fun(Target_N69594) -> (erlang:get({Target_N69594, '$class'})):append(Target_N69594, erlang:get(allbinary_java:static_key('DynamicObjectData', 'NAME'))) end)((fun(Target_N69601) -> (erlang:get({Target_N69601, '$class'})):append(Target_N69601, erlang:get({erlang:get({This, sqlTypeStrings}), 'MAX_CHAR_COLUMN_NOT_NULL'})) end)((fun(Target_N69608) -> (erlang:get({Target_N69608, '$class'})):append(Target_N69608, erlang:get({'StoreFrontData':getInstance(), 'NAME'})) end)((fun(Target_N69615) -> (erlang:get({Target_N69615, '$class'})):append(Target_N69615, erlang:get({erlang:get({This, sqlTypeStrings}), 'MAX_CHAR_COLUMN_NOT_NULL'})) end)((fun(Target_N69622) -> (erlang:get({Target_N69622, '$class'})):append(Target_N69622, erlang:get({WorkFlowData, 'NAME'})) end)((fun(Target_N69629) -> (erlang:get({Target_N69629, '$class'})):append(Target_N69629, erlang:get({erlang:get({This, sqlStrings}), 'START'})) end)((fun(Target_N69636) -> (erlang:get({Target_N69636, '$class'})):append(Target_N69636, erlang:get({This, tableName})) end)((erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({erlang:get({This, sqlStrings}), 'CREATE_TABLE'}))))))))))))))))))),
        (erlang:get({StringBuffer, '$class'})):toString(StringBuffer).

createTable(This) ->
        'AbSqlBean':createTable(This, (erlang:get({This, '$class'})):createTableStatement(This)).

dropTable(This) ->
        'AbSqlBean':dropTable(This).

