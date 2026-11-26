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
% package org.allbinary.business.init
% import java.util.HashMap
% import org.allbinary.util.BasicArrayList
% import org.allbinary.util.BasicArrayListD
% import org.allbinary.business.init.db.UserDbInitInfo
% import org.allbinary.logic.StdUtil
% import org.allbinary.logic.communication.log.PreLogUtil
% import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory
% import org.allbinary.logic.communication.log.config.type.LogConfigTypes
% import org.allbinary.logic.io.path.AbPathData
% import org.allbinary.logic.string.StringMaker

-module('InitInfoEntity').
-allbinary_package('org.allbinary.business.init').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['InitSql']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('InitSql', Function, Arguments).

init_fields(This) ->
    erlang:put({This, 'NAME'}, "InitInfoEntity"),
    erlang:put({This, 'NOTHING'}, "NOTHING"),
    erlang:put({This, tableName}, "initdata"),
    allbinary_java:init_field(This, tableData, undefined),
    erlang:put({This, 'NOT_IN_DB'}, "Not In DB"),
    erlang:put({This, 'METHOD_GET'}, "get()"),
    erlang:put({This, 'METHOD_IS'}, "is()"),
    erlang:put({This, 'METHOD_ADD'}, "add()"),
    erlang:put({This, 'CREATED_SUCCESS'}, " Created Successfully"),
    erlang:put({This, 'FAILED_TO_CREATE'}, "Failed to create "),
    ok.


new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
        'InitSql':'$init'(This, 'UserDbInitInfo':new()),
        init_fields(This),
        StringBuffer = 'StringMaker':new(),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({erlang:get({This, sqlStrings}), 'CREATE_TABLE'})),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({This, tableName})),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({erlang:get({This, sqlStrings}), 'START'})),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({This, 'NOTHING'})),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({erlang:get({This, sqlTypeStrings}), 'MAX_CHAR_COLUMN_NOT_NULL'})),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({'InitInfo':getInstance(), 'TESTING'})),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({erlang:get({This, sqlTypeStrings}), 'MAX_CHAR_COLUMN_NOT_NULL'})),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({'InitInfo':getInstance(), 'TESTHTMLPATH'})),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({erlang:get({This, sqlTypeStrings}), 'MAX_CHAR_COLUMN_NOT_NULL'})),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({'InitInfo':getInstance(), 'MAINPATH'})),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({erlang:get({This, sqlTypeStrings}), 'MAX_CHAR_COLUMN_NOT_NULL'})),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({erlang:get({This, sqlStrings}), 'PRIMARY_KEY'})),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({This, 'NOTHING'})),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({erlang:get({This, sqlStrings}), 'END'})),
        erlang:put({This, tableData}, (erlang:get({StringBuffer, '$class'})):toString(StringBuffer)),
        (erlang:get({This, '$class'})):setTable(This, erlang:get({This, tableName})).

get(This) ->
        try
        try
            KeyAndValue = (fun(Target_N67057) -> (erlang:get({Target_N67057, '$class'})):createHashMap(Target_N67057) end)('StdUtil':getInstance()),
            (erlang:get({KeyAndValue, '$class'})):put(KeyAndValue, erlang:get({This, 'NOTHING'}), erlang:get({This, 'NOTHING'})),
            HashMap = (erlang:get({This, '$class'})):getRow(This, KeyAndValue),
            case (HashMap =/= undefined) of
                true ->
                (fun(Target_N67345) -> (erlang:get({Target_N67345, '$class'})):set(Target_N67345, HashMap) end)('InitInfo':getInstance()),
                throw({'$return', true});
                false ->
                case (fun(Target_N67215) -> (erlang:get({Target_N67215, '$class'})):contains(Target_N67215, erlang:get({'LogConfigTypeFactory':getInstance(), 'PRELOADER'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                    true ->
                    'PreLogUtil':put(erlang:get({This, 'NOT_IN_DB'}), erlang:get({This, 'NAME'}), erlang:get({This, 'METHOD_GET'}));
                    false -> ok
                end,
                throw({'$return', false})
            end
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            case (fun(Target_N67407) -> (erlang:get({Target_N67407, '$class'})):contains(Target_N67407, erlang:get({'LogConfigTypeFactory':getInstance(), 'PRELOADERERROR'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                'PreLogUtil':putOE(erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION'}), erlang:get({This, 'NAME'}), erlang:get({This, 'METHOD_GET'}), E);
                false -> ok
            end,
            throw({'$return', false})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

is(This) ->
        try
        try
            KeyAndValue = (fun(Target_N67613) -> (erlang:get({Target_N67613, '$class'})):createHashMap(Target_N67613) end)('StdUtil':getInstance()),
            (erlang:get({KeyAndValue, '$class'})):put(KeyAndValue, erlang:get({This, 'NOTHING'}), erlang:get({This, 'NOTHING'})),
            HashMap = (erlang:get({This, '$class'})):getRow(This, KeyAndValue),
            case (HashMap =/= undefined) of
                true ->
                throw({'$return', true});
                false ->
                case (fun(Target_N67771) -> (erlang:get({Target_N67771, '$class'})):contains(Target_N67771, erlang:get({'LogConfigTypeFactory':getInstance(), 'PRELOADER'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                    true ->
                    'PreLogUtil':put(erlang:get({This, 'NOT_IN_DB'}), erlang:get({This, 'NAME'}), erlang:get({This, 'METHOD_IS'}));
                    false -> ok
                end,
                throw({'$return', false})
            end
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            case (fun(Target_N67927) -> (erlang:get({Target_N67927, '$class'})):contains(Target_N67927, erlang:get({'LogConfigTypeFactory':getInstance(), 'PRELOADERERROR'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                'PreLogUtil':putOE(erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION'}), erlang:get({This, 'NAME'}), erlang:get({This, 'METHOD_IS'}), E);
                false -> ok
            end,
            throw({'$return', false})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

update(This) ->
        (erlang:get({This, '$class'})):updateWhere(This, erlang:get({This, 'NOTHING'}), erlang:get({This, 'NOTHING'}), (fun(Target_N68142) -> (erlang:get({Target_N68142, '$class'})):toHashMap(Target_N68142) end)('InitInfo':getInstance())).

add(This) ->
        try
            Values = 'BasicArrayListD':new(),
            (erlang:get({Values, '$class'})):add(Values, erlang:get({This, 'NOTHING'})),
            (erlang:get({Values, '$class'})):add(Values, (fun(Target_N68295) -> (erlang:get({Target_N68295, '$class'})):getTesting(Target_N68295) end)('InitInfo':getInstance())),
            (erlang:get({Values, '$class'})):add(Values, (fun(Target_N68342) -> (erlang:get({Target_N68342, '$class'})):getTestHtmlPath(Target_N68342) end)('InitInfo':getInstance())),
            (erlang:get({Values, '$class'})):add(Values, (fun(Target_N68389) -> (erlang:get({Target_N68389, '$class'})):getMainPath(Target_N68389) end)('InitInfo':getInstance())),
            (erlang:get({This, '$class'})):insert(This, Values)
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            case (fun(Target_N68454) -> (erlang:get({Target_N68454, '$class'})):contains(Target_N68454, erlang:get({'LogConfigTypeFactory':getInstance(), 'PRELOADERERROR'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                'PreLogUtil':putOE(erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION'}), erlang:get({This, 'NAME'}), erlang:get({This, 'METHOD_ADD'}), E);
                false -> ok
            end
        end.

createTable(This) ->
        try
        case 'InitSql':createTable(This, erlang:get({This, tableData})) of
            true ->
            throw({'$return', allbinary_java:string_concat([erlang:get({This, tableName}), erlang:get({This, 'CREATED_SUCCESS'})])});
            false ->
            StringBuffer = 'StringMaker':new(),
            (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({This, 'FAILED_TO_CREATE'})),
            (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({This, tableData})),
            (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({'AbPathData':getInstance(), 'EXTENSION_SEP'})),
            throw({'$return', (erlang:get({StringBuffer, '$class'})):toString(StringBuffer)})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

