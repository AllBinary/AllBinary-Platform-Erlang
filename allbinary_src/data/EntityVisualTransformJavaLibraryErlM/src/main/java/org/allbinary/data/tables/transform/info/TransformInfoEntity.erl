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
% package org.allbinary.data.tables.transform.info
% import java.util.HashMap
% import org.allbinary.util.BasicArrayList
% import org.allbinary.util.BasicArrayListD
% import javax.servlet.jsp.PageContext
% import org.allbinary.business.context.modules.storefront.StoreFrontData
% import org.allbinary.business.entry.EntryData
% import org.allbinary.business.init.db.UserDbInitInfo
% import org.allbinary.data.tree.dom.document.DomDocumentHelper
% import org.allbinary.logic.StdUtil
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.logic.communication.sql.AbSqlBean
% import org.allbinary.logic.control.crypt.Encoder
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.logic.system.security.licensing.AbeClientInformationInterface
% import org.allbinary.logic.system.security.licensing.ServiceClientInformationInterfaceFactory
% import org.allbinary.logic.visual.transform.info.TransformInfoData
% import org.allbinary.logic.visual.transform.info.TransformInfoFactoryInterface
% import org.allbinary.logic.visual.transform.info.TransformInfoInterface
% import org.allbinary.logic.visual.transform.info.objectConfig.TransformInfoObjectConfigAndManipulatorFactoryBase
% import org.allbinary.logic.visual.transform.info.objectConfig.generator.TransformInfoObjectConfigGeneratorFactoryInterface
% import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory
% import org.allbinary.logic.communication.log.config.type.LogConfigTypes

-module('TransformInfoEntity').
-allbinary_package('org.allbinary.data.tables.transform.info').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
% implements TransformInfoEntityInterface
-allbinary_super(['AbSqlBean']).
-allbinary_implements(['TransformInfoEntityInterface']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('AbSqlBean', Function, Arguments).

init_fields(This) ->
    erlang:put({This, logUtil}, 'LogUtil':getInstance()),
    erlang:put({This, tableName}, "transforminfo"),
    erlang:put({This, abeClientInformation}, 'ServiceClientInformationInterfaceFactory':getInstance()),
    allbinary_java:init_field(This, transformInfoFactoryInterface, undefined),
    allbinary_java:init_field(This, transformInfoObjectConfigAndManipulatorFactoryInterface, undefined),
    allbinary_java:init_field(This, transformInfoObjectConfigGeneratorFactoryInterface, undefined),
    ok.


new(TransformInfoObjectConfigGeneratorFactoryInterface, TransformInfoObjectConfigAndManipulatorFactoryInterface, TransformInfoFactoryInterface) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, TransformInfoObjectConfigGeneratorFactoryInterface, TransformInfoObjectConfigAndManipulatorFactoryInterface, TransformInfoFactoryInterface),
    This.

'$init'(This, TransformInfoObjectConfigGeneratorFactoryInterface, TransformInfoObjectConfigAndManipulatorFactoryInterface, TransformInfoFactoryInterface) ->
        'AbSqlBean':'$init'(This, 'UserDbInitInfo':new()),
        init_fields(This),
        (erlang:get({This, '$class'})):setTableName(This, erlang:get({This, tableName})),
        erlang:put({This, transformInfoObjectConfigGeneratorFactoryInterface}, TransformInfoObjectConfigGeneratorFactoryInterface),
        erlang:put({This, transformInfoObjectConfigAndManipulatorFactoryInterface}, TransformInfoObjectConfigAndManipulatorFactoryInterface),
        erlang:put({This, transformInfoFactoryInterface}, TransformInfoFactoryInterface).

insert(This, Values) ->
        try
            'AbSqlBean':insert(This, Values),
            case (fun(Target_N66894) -> (erlang:get({Target_N66894, '$class'})):contains(Target_N66894, erlang:get({'LogConfigTypeFactory':getInstance(), 'SQLLOGGING'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N66953) -> (erlang:get({Target_N66953, '$class'})):putF(Target_N66953, erlang:get({erlang:get({This, commonStrings}), 'SUCCESS'}), This, erlang:get(allbinary_java:static_key('AbSqlBean', 'INSERT'))) end)(erlang:get({This, logUtil}));
                false -> ok
            end
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            case (fun(Target_N67024) -> (erlang:get({Target_N67024, '$class'})):contains(Target_N67024, erlang:get({'LogConfigTypeFactory':getInstance(), 'SQLLOGGING'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N67083) -> (erlang:get({Target_N67083, '$class'})):put(Target_N67083, erlang:get({erlang:get({This, commonStrings}), 'FAILURE'}), This, erlang:get(allbinary_java:static_key('AbSqlBean', 'INSERT')), E) end)(erlang:get({This, logUtil}));
                false -> ok
            end
        end.

delete(This, Value) when (is_list(Value) orelse Value =:= undefined) ->
        try
            'AbSqlBean':deleteWhere(This, erlang:get({'TransformInfoData':getInstance(), 'NAME'}), Value),
            case (fun(Target_N67275) -> (erlang:get({Target_N67275, '$class'})):contains(Target_N67275, erlang:get({'LogConfigTypeFactory':getInstance(), 'SQLLOGGING'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N67334) -> (erlang:get({Target_N67334, '$class'})):putF(Target_N67334, erlang:get({erlang:get({This, commonStrings}), 'SUCCESS'}), This, erlang:get({erlang:get({This, commonStrings}), delete})) end)(erlang:get({This, logUtil}));
                false -> ok
            end
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            case (fun(Target_N67416) -> (erlang:get({Target_N67416, '$class'})):contains(Target_N67416, erlang:get({'LogConfigTypeFactory':getInstance(), 'SQLLOGGING'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N67475) -> (erlang:get({Target_N67475, '$class'})):put(Target_N67475, erlang:get({erlang:get({This, commonStrings}), 'FAILURE'}), This, erlang:get({erlang:get({This, commonStrings}), delete}), E) end)(erlang:get({This, logUtil}));
                false -> ok
            end
        end;
delete(This, Argument1) ->
    'AbSqlBean':delete(This, Argument1).

% throws Exception
get(This, Name, PropertiesHashMap, PageContext) when (is_list(Name) orelse Name =:= undefined) ->
        try
        TransformInfoData = 'TransformInfoData':getInstance(),
        KeysAndValues = (fun(Target_N67671) -> (erlang:get({Target_N67671, '$class'})):createHashMap(Target_N67671) end)('StdUtil':getInstance()),
        (erlang:get({KeysAndValues, '$class'})):put(KeysAndValues, erlang:get({TransformInfoData, 'NAME'}), Name),
        HashMap = 'AbSqlBean':getRow(This, KeysAndValues),
        case (HashMap =/= undefined) of
            true ->
            AnyType = (erlang:get({HashMap, '$class'})):get(HashMap, erlang:get({TransformInfoData, 'OBJECTCONFIG'})),
            case (AnyType =/= undefined) of
                true ->
                erlang:put({local, ?MODULE, 'N67609', string}, AnyType),
                (erlang:get({HashMap, '$class'})):put(HashMap, erlang:get({TransformInfoData, 'OBJECTCONFIG'}), allbinary_java:to_string('Encoder':decode(erlang:get({local, ?MODULE, 'N67609', string}))));
                false -> ok
            end,
            ObjectData = (erlang:get({HashMap, '$class'})):get(HashMap, erlang:get({TransformInfoData, 'DATA'})),
            case (ObjectData =/= undefined) of
                true ->
                erlang:put({local, ?MODULE, 'N67609', string}, ObjectData),
                (erlang:get({HashMap, '$class'})):put(HashMap, erlang:get({TransformInfoData, 'DATA'}), allbinary_java:to_string('Encoder':decode(erlang:get({local, ?MODULE, 'N67609', string}))));
                false -> ok
            end,
            throw({'$return', (fun(Target_N68286) -> (erlang:get({Target_N68286, '$class'})):getInstance(Target_N68286, HashMap, PropertiesHashMap, PageContext) end)(erlang:get({This, transformInfoFactoryInterface}))});
            false ->
            throw({'$return', undefined})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end;
get(This, Argument1, Argument2, Argument3) ->
    'AbSqlBean':get(This, Argument1, Argument2, Argument3).

% throws Exception
getObjectConfigs(This, StoreName) when (is_list(StoreName) orelse StoreName =:= undefined) ->
        ObjectConfigVector = 'BasicArrayListD':new(),
        ObjectConfigColumnVector = (erlang:get({This, '$class'})):getColumnWhere(This, erlang:get({'TransformInfoData':getInstance(), 'OBJECTCONFIG'}), erlang:get({'StoreFrontData':getInstance(), 'NAME'}), StoreName),
        Size = (erlang:get({ObjectConfigColumnVector, '$class'})):size(ObjectConfigColumnVector),
        lists:foreach(fun(I) ->
            erlang:put({local, ?MODULE, 'N68427', objectConfigString}, (erlang:get({ObjectConfigColumnVector, '$class'})):get(ObjectConfigColumnVector, I)),
            erlang:put({local, ?MODULE, 'N68427', objectConfigString}, allbinary_java:to_string('Encoder':decode(erlang:get({local, ?MODULE, 'N68427', objectConfigString})))),
            (erlang:get({ObjectConfigVector, '$class'})):add(ObjectConfigVector, (fun(Target_N68767) -> (erlang:get({Target_N68767, '$class'})):getInstance(Target_N68767, erlang:get({This, abeClientInformation}), This, 'DomDocumentHelper':create(erlang:get({local, ?MODULE, 'N68427', objectConfigString}))) end)(erlang:get({This, transformInfoObjectConfigAndManipulatorFactoryInterface})))
        end, lists:seq(0, Size - 1)),
        ObjectConfigVector;
getObjectConfigs(This, Argument1) ->
    'AbSqlBean':getObjectConfigs(This, Argument1).

% throws Exception
getNames(This, StoreName) when (is_list(StoreName) orelse StoreName =:= undefined) ->
        ViewNameVector = 'BasicArrayListD':new(),
        ColumnVector = (erlang:get({This, '$class'})):getColumnWhere(This, erlang:get({'TransformInfoData':getInstance(), 'NAME'}), erlang:get({'StoreFrontData':getInstance(), 'NAME'}), StoreName),
        Size = (erlang:get({ColumnVector, '$class'})):size(ColumnVector),
        lists:foreach(fun(I) ->
            ViewNameString = (erlang:get({ColumnVector, '$class'})):get(ColumnVector, I),
            (erlang:get({ViewNameVector, '$class'})):add(ViewNameVector, ViewNameString)
        end, lists:seq(0, Size - 1)),
        ViewNameVector;
getNames(This, Argument1) ->
    'AbSqlBean':getNames(This, Argument1).

createTableStatement(This) ->
        TransformInfoData = 'TransformInfoData':getInstance(),
        StringBuffer = 'StringMaker':new(),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({erlang:get({This, sqlStrings}), 'CREATE_TABLE'})),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({This, tableName})),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({erlang:get({This, sqlStrings}), 'START'})),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({TransformInfoData, 'NAME'})),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({erlang:get({This, sqlTypeStrings}), 'MAX_CHAR_COLUMN_NOT_NULL'})),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({'StoreFrontData':getInstance(), 'NAME'})),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({erlang:get({This, sqlTypeStrings}), 'MAX_CHAR_COLUMN_NOT_NULL'})),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({TransformInfoData, 'OBJECTFILENAME'})),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({erlang:get({This, sqlTypeStrings}), 'MAX_CHAR_COLUMN_NOT_NULL'})),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({TransformInfoData, 'OBJECT'})),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({erlang:get({This, sqlTypeStrings}), 'BLOB_NOT_NULL'})),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({TransformInfoData, 'OBJECTCONFIGFILENAME'})),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({erlang:get({This, sqlTypeStrings}), 'MAX_CHAR_COLUMN_NOT_NULL'})),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({TransformInfoData, 'OBJECTCONFIG'})),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({erlang:get({This, sqlTypeStrings}), 'BLOB_NOT_NULL'})),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({TransformInfoData, 'TEMPLATEFILENAME'})),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({erlang:get({This, sqlTypeStrings}), 'MAX_CHAR_COLUMN_NOT_NULL'})),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({TransformInfoData, 'TEMPLATE'})),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({erlang:get({This, sqlTypeStrings}), 'BLOB_NOT_NULL'})),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({TransformInfoData, 'DATAFILENAME'})),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({erlang:get({This, sqlTypeStrings}), 'MAX_CHAR_COLUMN_NOT_NULL'})),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({TransformInfoData, 'DATA'})),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({erlang:get({This, sqlTypeStrings}), 'BLOB_NOT_NULL'})),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({'EntryData':getInstance(), 'LASTMODIFIED'})),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({'EntryData':getInstance(), 'TIMECREATED'})),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({erlang:get({This, sqlTypeStrings}), 'MAX_BIG_INT_UNSIGNED_NOT_NULL'})),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({erlang:get({This, sqlStrings}), 'PRIMARY_KEY'})),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({TransformInfoData, 'NAME'})),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({erlang:get({This, sqlStrings}), 'END'})),
        (erlang:get({StringBuffer, '$class'})):toString(StringBuffer).

createTable(This) ->
        'AbSqlBean':createTable(This, (erlang:get({This, '$class'})):createTableStatement(This)).

update(This, UpdatedValues) ->
        'AbSqlBean':updateWhere(This, erlang:get({'TransformInfoData':getInstance(), 'NAME'}), (erlang:get({UpdatedValues, '$class'})):get(UpdatedValues, erlang:get({'TransformInfoData':getInstance(), 'NAME'})), UpdatedValues).

dropTable(This) ->
        'AbSqlBean':dropTable(This).

