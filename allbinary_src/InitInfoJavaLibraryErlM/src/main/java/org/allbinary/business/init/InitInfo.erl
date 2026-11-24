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
% import org.allbinary.logic.StdUtil
% import org.allbinary.logic.communication.log.PreLogUtil
% import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory
% import org.allbinary.logic.communication.log.config.type.LogConfigTypes
% import org.allbinary.logic.io.path.AbPath
% import org.allbinary.logic.java.bool.BooleanUtil
% import org.allbinary.logic.string.StringUtil

-module('InitInfo').
-allbinary_package('org.allbinary.business.init').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

static_init() ->
    put({?MODULE, instance}, 'InitInfo':new()),
    ok.

init_fields(This) ->
    put({This, 'TESTING'}, "TESTING"),
    put({This, 'MAINPATH'}, "MAINPATH"),
    put({This, 'TESTHTMLPATH'}, "TESTHTMLPATH"),
    put({This, testing}, undefined),
    put({This, mainPath}, undefined),
    put({This, testHtmlPath}, undefined),
    put({This, hasRead}, false),
    ok.


getInstance() ->
        get(allbinary_java:static_key('InitInfo', instance)).

new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    init_fields(This),
        ok.

% throws InitException
set(This) ->
        try
            InitInfoEntity = 'InitInfoEntity':new(),
            case (fun(Target_N66284) -> (get({Target_N66284, '$class'})):contains(Target_N66284, get({'LogConfigTypeFactory':getInstance(), 'PRELOADER'})) end)(get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                'PreLogUtil':put("created entity", "InitInfo", "set()");
                false -> ok
            end,
            case (not (get({InitInfoEntity, '$class'})):is(InitInfoEntity)) of
                true ->
                case (fun(Target_N66534) -> (get({Target_N66534, '$class'})):contains(Target_N66534, get({'LogConfigTypeFactory':getInstance(), 'PRELOADER'})) end)(get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                    true ->
                    'PreLogUtil':put("adding", "InitInfo", "set()");
                    false -> ok
                end,
                (get({InitInfoEntity, '$class'})):add(InitInfoEntity);
                false ->
                case (fun(Target_N66410) -> (get({Target_N66410, '$class'})):contains(Target_N66410, get({'LogConfigTypeFactory':getInstance(), 'PRELOADER'})) end)(get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                    true ->
                    'PreLogUtil':put("update", "InitInfo", "set()");
                    false -> ok
                end,
                (get({InitInfoEntity, '$class'})):update(InitInfoEntity)
            end,
            put({This, hasRead}, false)
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            case (fun(Target_N66690) -> (get({Target_N66690, '$class'})):contains(Target_N66690, get({'LogConfigTypeFactory':getInstance(), 'PRELOADERERROR'})) end)(get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                'PreLogUtil':putOE("error", "InitInfo", "set()", E);
                false -> ok
            end
        end.

set(This, HashMap) ->
        try
            put({This, testing}, (get({HashMap, '$class'})):get(HashMap, get({This, 'TESTING'}))),
            put({This, mainPath}, 'AbPath':new((get({HashMap, '$class'})):get(HashMap, get({This, 'MAINPATH'})), get({'StringUtil':getInstance(), 'EMPTY_STRING'}))),
            put({This, testHtmlPath}, 'AbPath':new((get({HashMap, '$class'})):get(HashMap, get({This, 'TESTHTMLPATH'})), get({'StringUtil':getInstance(), 'EMPTY_STRING'})))
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            case (fun(Target_N67145) -> (get({Target_N67145, '$class'})):contains(Target_N67145, get({'LogConfigTypeFactory':getInstance(), 'PRELOADERERROR'})) end)(get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                'PreLogUtil':putOE("error", "InitInfo", "set()", E);
                false -> ok
            end
        end.

get(This) ->
        try
        try
            put({This, testing}, undefined),
            put({This, mainPath}, undefined),
            put({This, testHtmlPath}, undefined),
            InitInfoEntity = 'InitInfoEntity':new(),
            (get({InitInfoEntity, '$class'})):get(InitInfoEntity)
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            case (fun(Target_N67469) -> (get({Target_N67469, '$class'})):contains(Target_N67469, get({'LogConfigTypeFactory':getInstance(), 'PRELOADERERROR'})) end)(get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                'PreLogUtil':putOE("error", "InitInfo", "set()", E);
                false -> ok
            end,
            throw({'$return', ok})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

setHasRead(This, Value) when is_boolean(Value) ->
        put({This, hasRead}, Value).

updateIfNeeded(This) ->
        try
        try
            case (not get({This, hasRead})) of
                true ->
                put({This, hasRead}, true),
                (get({This, '$class'})):get(This);
                false -> ok
            end
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            case (fun(Target_N67787) -> (get({Target_N67787, '$class'})):contains(Target_N67787, get({'LogConfigTypeFactory':getInstance(), 'PRELOADERERROR'})) end)(get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                'PreLogUtil':putOE("error", "InitInfo", "updateIfNeeded()", E);
                false -> ok
            end,
            throw({'$return', ok})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

isTesting(This) ->
        try
        try
            (get({This, '$class'})):updateIfNeeded(This),
            throw({'$return', (fun(Target_N67969) -> (get({Target_N67969, '$class'})):getFromString(Target_N67969, get({This, testing})) end)('BooleanUtil':getInstance())})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            case (fun(Target_N68023) -> (get({Target_N68023, '$class'})):contains(Target_N68023, get({'LogConfigTypeFactory':getInstance(), 'PRELOADERERROR'})) end)(get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                'PreLogUtil':putOE("error", "InitInfo", "updateIfNeeded()", E);
                false -> ok
            end,
            throw({'$return', false})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

getTesting(This) ->
        (get({This, '$class'})):updateIfNeeded(This),
        get({This, testing}).

getTestHtmlPath(This) ->
        try
        (get({This, '$class'})):updateIfNeeded(This),
        case (get({This, testHtmlPath}) =/= undefined) of
            true ->
            throw({'$return', (get({get({This, testHtmlPath}), '$class'})):toString(get({This, testHtmlPath}))});
            false ->
            throw({'$return', undefined})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

getMainPath(This) ->
        try
        (get({This, '$class'})):updateIfNeeded(This),
        case (get({This, mainPath}) =/= undefined) of
            true ->
            throw({'$return', (get({get({This, mainPath}), '$class'})):toString(get({This, mainPath}))});
            false ->
            throw({'$return', undefined})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

setTesting(This, Value) when (is_list(Value) orelse Value =:= undefined) ->
        put({This, testing}, Value).

setTestHtmlPath(This, Value) ->
        put({This, testHtmlPath}, Value).

setMainPath(This, Value) ->
        put({This, mainPath}, Value).

isMainPathValid(This, AbPath) ->
        true.

isTestHtmlPathValid(This, AbPath) ->
        true.

% throws Exception
isTestingValid(This, Testing) when (is_list(Testing) orelse Testing =:= undefined) ->
        (fun(Target_N68795) -> (get({Target_N68795, '$class'})):isStringBoolean(Target_N68795, Testing) end)('BooleanUtil':getInstance()).

toHashMap(This) ->
        HashMap = (fun(Target_N68899) -> (get({Target_N68899, '$class'})):createHashMap(Target_N68899) end)('StdUtil':getInstance()),
        (get({HashMap, '$class'})):put(HashMap, get({This, 'TESTING'}), (get({This, '$class'})):getTesting(This)),
        (get({HashMap, '$class'})):put(HashMap, get({This, 'MAINPATH'}), (get({This, '$class'})):getMainPath(This)),
        (get({HashMap, '$class'})):put(HashMap, get({This, 'TESTHTMLPATH'}), (get({This, '$class'})):getTestHtmlPath(This)),
        HashMap.

