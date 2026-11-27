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
% import android.app.Activity
% import android.content.Context
% import android.content.res.Resources
% import org.allbinary.debug.DebugFactory
% import org.allbinary.debug.NoDebug
% import org.allbinary.logic.NullUtil
% import org.allbinary.logic.StdUtil
% import org.allbinary.logic.communication.log.ForcedLogUtil
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.logic.communication.log.PreLogUtil
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.string.CommonSeps
% import org.allbinary.string.CommonStrings
% import org.allbinary.util.ABHashtable
% import org.allbinary.util.HashtableUtil

-module('ResourceUtil').
-allbinary_package('org.allbinary.data.resource').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

static_init() ->
    erlang:put({?MODULE, instance}, 'ResourceUtil':new()),
    ok.

init_fields(This) ->
    erlang:put({This, logUtil}, 'LogUtil':getInstance()),
    erlang:put({This, context}, erlang:get({'NullUtil':getInstance(), 'NULL_OBJECT'})),
    erlang:put({This, resources}, erlang:get({'NullUtil':getInstance(), 'NULL_OBJECT'})),
    erlang:put({This, hashMap}, (fun(Target_N66288) -> (erlang:get({Target_N66288, '$class'})):createHashtable(Target_N66288) end)('StdUtil':getInstance())),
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
        (fun(Target_N66375) -> (erlang:get({Target_N66375, '$class'})):putF(Target_N66375, erlang:get({'CommonStrings':getInstance(), 'NOT_IMPLEMENTED'}), This, "setLoadingPaths") end)(erlang:get({This, logUtil})).

getContext(This) ->
        erlang:get({This, context}).

setContextFromActivity(This, Activity) ->
        erlang:put({This, context}, Activity).

setContext(This, AContext) ->
        erlang:put({This, context}, AContext).

getResourceId(This, Resource) when (is_list(Resource) orelse Resource =:= undefined) ->
        Value = (fun(Target_N66723) -> (erlang:get({Target_N66723, '$class'})):get(Target_N66723, Resource) end)(erlang:get({This, hashMap})),
        case ('DebugFactory':getInstance() =/= 'NoDebug':getInstance()) of
            true ->
            'PreLogUtil':put((fun(Target_N66843) -> (erlang:get({Target_N66843, '$class'})):toString(Target_N66843) end)((fun(Target_N66850) -> (erlang:get({Target_N66850, '$class'})):append(Target_N66850, (erlang:get({Value, '$class'})):toString(Value)) end)((fun(Target_N66857) -> (erlang:get({Target_N66857, '$class'})):append(Target_N66857, erlang:get({'CommonSeps':getInstance(), 'COLON'})) end)((fun(Target_N66864) -> (erlang:get({Target_N66864, '$class'})):append(Target_N66864, Resource) end)('StringMaker':new())))), This, "getResourceId");
            false -> ok
        end,
        Value.

addResource(This, Resource, Value) when (is_list(Resource) orelse Resource =:= undefined) ->
        case ('DebugFactory':getInstance() =/= 'NoDebug':getInstance()) of
            true ->
            'PreLogUtil':put((fun(Target_N67084) -> (erlang:get({Target_N67084, '$class'})):toString(Target_N67084) end)((fun(Target_N67091) -> (erlang:get({Target_N67091, '$class'})):append(Target_N67091, (erlang:get({Value, '$class'})):toString(Value)) end)((fun(Target_N67098) -> (erlang:get({Target_N67098, '$class'})):append(Target_N67098, erlang:get({'CommonSeps':getInstance(), 'COLON'})) end)((fun(Target_N67105) -> (erlang:get({Target_N67105, '$class'})):append(Target_N67105, Resource) end)('StringMaker':new())))), This, "addResource"),
            case (erlang:get({This, '$class'})):containsDuplicate(This, Resource, Value) of
                true ->
                'ForcedLogUtil':log((fun(Target_N67253) -> (erlang:get({Target_N67253, '$class'})):toString(Target_N67253) end)((fun(Target_N67260) -> (erlang:get({Target_N67260, '$class'})):append(Target_N67260, Resource) end)((fun(Target_N67267) -> (erlang:get({Target_N67267, '$class'})):append(Target_N67267, "Found Duplicate Resource: ") end)('StringMaker':new()))), This);
                false -> ok
            end;
            false -> ok
        end,
        (fun(Target_N67322) -> (erlang:get({Target_N67322, '$class'})):put(Target_N67322, Resource, Value) end)(erlang:get({This, hashMap})).

containsDuplicate(This, Resource, Value) when (is_list(Resource) orelse Resource =:= undefined) ->
        try
        ObjectArray = (fun(Target_N67434) -> (erlang:get({Target_N67434, '$class'})):getKeysAsArray(Target_N67434, erlang:get({This, hashMap})) end)('HashtableUtil':getInstance()),
        erlang:put({local, ?MODULE, 'N67415', index}, array:size(ObjectArray)),
        (fun Loop() -> case (begin erlang:put({local, ?MODULE, 'N67415', index}, erlang:get({local, ?MODULE, 'N67415', index}) - 1), erlang:get({local, ?MODULE, 'N67415', index}) end >= 0) of true ->
            Integer = (fun(Target_N67515) -> (erlang:get({Target_N67515, '$class'})):get(Target_N67515, array:get(erlang:get({local, ?MODULE, 'N67415', index}), ObjectArray)) end)(erlang:get({This, hashMap})),
            case (Resource =/= array:get(erlang:get({local, ?MODULE, 'N67415', index}), ObjectArray)) of
                true ->
                case (Value =/= Integer) of
                    true ->
                    case ((erlang:get({Value, '$class'})):intValue(Value) =:= (erlang:get({Integer, '$class'})):intValue(Integer)) of
                        true ->
                        throw({'$return', true});
                        false -> ok
                    end;
                    false -> ok
                end;
                false -> ok
            end,
            Loop();
        false -> ok end end)(),
        false
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

setResources(This, Resources) ->
        (fun(Target_N67863) -> (erlang:get({Target_N67863, '$class'})):putF(Target_N67863, (fun(Target_N67883) -> (erlang:get({Target_N67883, '$class'})):toString(Target_N67883) end)((fun(Target_N67890) -> (erlang:get({Target_N67890, '$class'})):append(Target_N67890, 'Class':getName(erlang:get({Resources, '$class'}))) end)((fun(Target_N67897) -> (erlang:get({Target_N67897, '$class'})):append(Target_N67897, "Resource Loader: ") end)('StringMaker':new()))), This, "setResources") end)(erlang:get({This, logUtil})),
        erlang:put({This, resources}, Resources).

% throws Exception
getResourceAsStream(This, Resource) when (is_list(Resource) orelse Resource =:= undefined) ->
        try
        Integer = (fun(Target_N68068) -> (erlang:get({Target_N68068, '$class'})):get(Target_N68068, Resource) end)(erlang:get({This, hashMap})),
        Id = (erlang:get({Integer, '$class'})):intValue(Integer),
        Resources = (erlang:get({This, resources})),
        InputStream = (erlang:get({Resources, '$class'})):openRawResource(Resources, Id),
        case (InputStream =/= undefined) of
            true ->
            throw({'$return', InputStream});
            false -> ok
        end,
        InputStream
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

