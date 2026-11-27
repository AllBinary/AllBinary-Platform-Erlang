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
% package org.allbinary.data.resource
% import java.io.InputStream
% import org.allbinary.logic.NullUtil
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.string.CommonSeps
% import org.allbinary.string.CommonStrings

-module('ResourceUtil').
-allbinary_package('org.allbinary.data.resource').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

static_init() ->
    erlang:put({?MODULE, classLoader}, erlang:get({'NullUtil':getInstance(), 'NULL_OBJECT'})),
    erlang:put({?MODULE, instance}, 'ResourceUtil':new()),
    ok.

init_fields(This) ->
    erlang:put({This, logUtil}, 'LogUtil':getInstance()),
    ok.


getInstance() ->
        erlang:get(allbinary_java:static_key('ResourceUtil', instance)).

new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    init_fields(This),
        ok.

setLoadingPaths(This, Path, Ext) when (is_list(Path) orelse Path =:= undefined), (is_list(Ext) orelse Ext =:= undefined) ->
        (fun(Target_N65988) -> (erlang:get({Target_N65988, '$class'})):putF(Target_N65988, erlang:get({'CommonStrings':getInstance(), 'NOT_IMPLEMENTED'}), This, "setLoadingPaths") end)(erlang:get({This, logUtil})).

setClassLoader(This, ClassLoader) ->
        (fun(Target_N66107) -> (erlang:get({Target_N66107, '$class'})):putF(Target_N66107, (fun(Target_N66127) -> (erlang:get({Target_N66127, '$class'})):toString(Target_N66127) end)((fun(Target_N66134) -> (erlang:get({Target_N66134, '$class'})):append(Target_N66134, 'Class':getName(erlang:get({ClassLoader, '$class'}))) end)((fun(Target_N66141) -> (erlang:get({Target_N66141, '$class'})):append(Target_N66141, "Resource Loader: ") end)('StringMaker':new()))), This, "setClassLoader") end)(erlang:get({This, logUtil})),
        erlang:put(allbinary_java:static_key('ResourceUtil', classLoader), ClassLoader).

% throws Exception
getResourceAsStream(This, Resource) when (is_list(Resource) orelse Resource =:= undefined) ->
        erlang:put({local, ?MODULE, 'N66288', inputStream}, (erlang:get({This, '$class'})):getResourceAsStreamAtStart(This, Resource, 2)),
        case (erlang:get({local, ?MODULE, 'N66288', inputStream}) =:= undefined) of
            true ->
            erlang:put({local, ?MODULE, 'N66288', inputStream}, (erlang:get({This, '$class'})):getResourceAsStreamAtStart(This, Resource, 1)),
            case (erlang:get({local, ?MODULE, 'N66288', inputStream}) =:= undefined) of
                true ->
                erlang:error({'Exception', (fun(Target_N66456) -> (erlang:get({Target_N66456, '$class'})):toString(Target_N66456) end)((fun(Target_N66463) -> (erlang:get({Target_N66463, '$class'})):append(Target_N66463, Resource) end)((fun(Target_N66470) -> (erlang:get({Target_N66470, '$class'})):append(Target_N66470, "Unable to obtain: ") end)('StringMaker':new())))});
                false -> ok
            end;
            false -> ok
        end,
        erlang:get({local, ?MODULE, 'N66288', inputStream}).

% throws Exception
getResourceAsStreamAtStart(This, Resource, StartIndex) when (is_list(Resource) orelse Resource =:= undefined), is_integer(StartIndex) ->
        try
        CommonSeps = 'CommonSeps':getInstance(),
        Index = allbinary_java:index_of(Resource, erlang:get({CommonSeps, 'COLON'})),
        ResourcePath = string:slice(Resource, (Index + StartIndex)),
        erlang:put({local, ?MODULE, 'N66595', inputStream}, (fun(Target_N66807) -> (erlang:get({Target_N66807, '$class'})):getResourceAsStream(Target_N66807, ResourcePath) end)('ClassLoader':getSystemClassLoader())),
        case (erlang:get({local, ?MODULE, 'N66595', inputStream}) =/= undefined) of
            true ->
            throw({'$return', erlang:get({local, ?MODULE, 'N66595', inputStream})});
            false -> ok
        end,
        ClassLoader = erlang:get(allbinary_java:static_key('ResourceUtil', classLoader)),
        erlang:put({local, ?MODULE, 'N66595', inputStream}, case (ClassLoader =:= undefined) of true -> undefined; false -> (erlang:get({ClassLoader, '$class'})):getResourceAsStream(ClassLoader, ResourcePath) end),
        case (erlang:get({local, ?MODULE, 'N66595', inputStream}) =/= undefined) of
            true ->
            throw({'$return', erlang:get({local, ?MODULE, 'N66595', inputStream})});
            false -> ok
        end,
        erlang:put({local, ?MODULE, 'N66595', inputStream}, (fun(Target_N67096) -> (erlang:get({Target_N67096, '$class'})):getResourceAsStream(Target_N67096, ResourcePath) end)((fun(Target_N67103) -> (erlang:get({Target_N67103, '$class'})):getContextClassLoader(Target_N67103) end)('Thread':currentThread()))),
        case (erlang:get({local, ?MODULE, 'N66595', inputStream}) =/= undefined) of
            true ->
            throw({'$return', erlang:get({local, ?MODULE, 'N66595', inputStream})});
            false -> ok
        end,
        erlang:get({local, ?MODULE, 'N66595', inputStream})
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

addResource(This, Resource, Value) when (is_list(Resource) orelse Resource =:= undefined) ->
        ok.

