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
    erlang:put({?MODULE, instance}, 'InitInfo':new()),
    ok.

init_fields(This) ->
    erlang:put({This, 'TESTING'}, "TESTING"),
    erlang:put({This, 'MAINPATH'}, "MAINPATH"),
    erlang:put({This, 'TESTHTMLPATH'}, "TESTHTMLPATH"),
    erlang:put({This, testing}, undefined),
    erlang:put({This, mainPath}, undefined),
    erlang:put({This, testHtmlPath}, undefined),
    erlang:put({This, hasRead}, false),
    ok.


getInstance() ->
        erlang:get(allbinary_java:static_key('InitInfo', instance)).

new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    init_fields(This),
        ok.

% throws InitException
set(This) ->
        try
            InitInfoEntity = 'InitInfoEntity':new(),
            case (fun(Target_N66284) -> (erlang:get({Target_N66284, '$class'})):contains(Target_N66284, erlang:get({'LogConfigTypeFactory':getInstance(), 'PRELOADER'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                'PreLogUtil':put("created entity", "InitInfo", "set()");
                false -> ok
            end,
            case (not (erlang:get({InitInfoEntity, '$class'})):is(InitInfoEntity)) of
                true ->
                case (fun(Target_N66534) -> (erlang:get({Target_N66534, '$class'})):contains(Target_N66534, erlang:get({'LogConfigTypeFactory':getInstance(), 'PRELOADER'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                    true ->
                    'PreLogUtil':put("adding", "InitInfo", "set()");
                    false -> ok
                end,
                (erlang:get({InitInfoEntity, '$class'})):add(InitInfoEntity);
                false ->
                case (fun(Target_N66410) -> (erlang:get({Target_N66410, '$class'})):contains(Target_N66410, erlang:get({'LogConfigTypeFactory':getInstance(), 'PRELOADER'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                    true ->
                    'PreLogUtil':put("update", "InitInfo", "set()");
                    false -> ok
                end,
                (erlang:get({InitInfoEntity, '$class'})):update(InitInfoEntity)
            end,
            erlang:put({This, hasRead}, false)
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            case (fun(Target_N66690) -> (erlang:get({Target_N66690, '$class'})):contains(Target_N66690, erlang:get({'LogConfigTypeFactory':getInstance(), 'PRELOADERERROR'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                'PreLogUtil':putOE("error", "InitInfo", "set()", E);
                false -> ok
            end
        end.

set(This, HashMap) ->
        try
            erlang:put({This, testing}, (erlang:get({HashMap, '$class'})):get(HashMap, erlang:get({This, 'TESTING'}))),
            erlang:put({This, mainPath}, 'AbPath':new((erlang:get({HashMap, '$class'})):get(HashMap, erlang:get({This, 'MAINPATH'})), erlang:get({'StringUtil':getInstance(), 'EMPTY_STRING'}))),
            erlang:put({This, testHtmlPath}, 'AbPath':new((erlang:get({HashMap, '$class'})):get(HashMap, erlang:get({This, 'TESTHTMLPATH'})), erlang:get({'StringUtil':getInstance(), 'EMPTY_STRING'})))
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            case (fun(Target_N67145) -> (erlang:get({Target_N67145, '$class'})):contains(Target_N67145, erlang:get({'LogConfigTypeFactory':getInstance(), 'PRELOADERERROR'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                'PreLogUtil':putOE("error", "InitInfo", "set()", E);
                false -> ok
            end
        end.

get(This) ->
        try
        try
            erlang:put({This, testing}, undefined),
            erlang:put({This, mainPath}, undefined),
            erlang:put({This, testHtmlPath}, undefined),
            InitInfoEntity = 'InitInfoEntity':new(),
            (erlang:get({InitInfoEntity, '$class'})):get(InitInfoEntity)
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            case (fun(Target_N67469) -> (erlang:get({Target_N67469, '$class'})):contains(Target_N67469, erlang:get({'LogConfigTypeFactory':getInstance(), 'PRELOADERERROR'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                'PreLogUtil':putOE("error", "InitInfo", "set()", E);
                false -> ok
            end,
            throw({'$return', ok})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

setHasRead(This, Value) when is_boolean(Value) ->
        erlang:put({This, hasRead}, Value).

updateIfNeeded(This) ->
        try
        try
            case (not erlang:get({This, hasRead})) of
                true ->
                erlang:put({This, hasRead}, true),
                (erlang:get({This, '$class'})):get(This);
                false -> ok
            end
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            case (fun(Target_N67787) -> (erlang:get({Target_N67787, '$class'})):contains(Target_N67787, erlang:get({'LogConfigTypeFactory':getInstance(), 'PRELOADERERROR'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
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
            (erlang:get({This, '$class'})):updateIfNeeded(This),
            throw({'$return', (fun(Target_N67969) -> (erlang:get({Target_N67969, '$class'})):getFromString(Target_N67969, erlang:get({This, testing})) end)('BooleanUtil':getInstance())})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            case (fun(Target_N68023) -> (erlang:get({Target_N68023, '$class'})):contains(Target_N68023, erlang:get({'LogConfigTypeFactory':getInstance(), 'PRELOADERERROR'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                'PreLogUtil':putOE("error", "InitInfo", "updateIfNeeded()", E);
                false -> ok
            end,
            throw({'$return', false})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

getTesting(This) ->
        (erlang:get({This, '$class'})):updateIfNeeded(This),
        erlang:get({This, testing}).

getTestHtmlPath(This) ->
        try
        (erlang:get({This, '$class'})):updateIfNeeded(This),
        case (erlang:get({This, testHtmlPath}) =/= undefined) of
            true ->
            throw({'$return', (fun(Target_N68300) -> (erlang:get({Target_N68300, '$class'})):toString(Target_N68300) end)(erlang:get({This, testHtmlPath}))});
            false ->
            throw({'$return', undefined})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

getMainPath(This) ->
        try
        (erlang:get({This, '$class'})):updateIfNeeded(This),
        case (erlang:get({This, mainPath}) =/= undefined) of
            true ->
            throw({'$return', (fun(Target_N68412) -> (erlang:get({Target_N68412, '$class'})):toString(Target_N68412) end)(erlang:get({This, mainPath}))});
            false ->
            throw({'$return', undefined})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

setTesting(This, Value) when (is_list(Value) orelse Value =:= undefined) ->
        erlang:put({This, testing}, Value).

setTestHtmlPath(This, Value) ->
        erlang:put({This, testHtmlPath}, Value).

setMainPath(This, Value) ->
        erlang:put({This, mainPath}, Value).

isMainPathValid(This, AbPath) ->
        true.

isTestHtmlPathValid(This, AbPath) ->
        true.

% throws Exception
isTestingValid(This, Testing) when (is_list(Testing) orelse Testing =:= undefined) ->
        (fun(Target_N68795) -> (erlang:get({Target_N68795, '$class'})):isStringBoolean(Target_N68795, Testing) end)('BooleanUtil':getInstance()).

toHashMap(This) ->
        HashMap = (fun(Target_N68899) -> (erlang:get({Target_N68899, '$class'})):createHashMap(Target_N68899) end)('StdUtil':getInstance()),
        (erlang:get({HashMap, '$class'})):put(HashMap, erlang:get({This, 'TESTING'}), (erlang:get({This, '$class'})):getTesting(This)),
        (erlang:get({HashMap, '$class'})):put(HashMap, erlang:get({This, 'MAINPATH'}), (erlang:get({This, '$class'})):getMainPath(This)),
        (erlang:get({HashMap, '$class'})):put(HashMap, erlang:get({This, 'TESTHTMLPATH'}), (erlang:get({This, '$class'})):getTestHtmlPath(This)),
        HashMap.

