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
% import java.io.ByteArrayInputStream
% import java.io.ByteArrayOutputStream
% import java.io.FileInputStream
% import java.io.InputStream
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.logic.io.StreamUtil
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.logic.string.StringUtil

-module('ResourceUtil').
-allbinary_package('org.allbinary.data.resource').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

static_init() ->
    erlang:put({?MODULE, instance}, 'ResourceUtil':new()),
    ok.

init_fields(This) ->
    erlang:put({This, logUtil}, 'LogUtil':getInstance()),
    erlang:put({This, path}, erlang:get({'StringUtil':getInstance(), 'EMPTY_STRING'})),
    erlang:put({This, ext}, erlang:get({'StringUtil':getInstance(), 'EMPTY_STRING'})),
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
        erlang:put({This, path}, Path),
        erlang:put({This, ext}, Ext).

setClassLoader(This, ClassLoader) ->
        ok.

% throws Exception
getResourceAsStream(This, Resource) when (is_list(Resource) orelse Resource =:= undefined) ->
        erlang:put({local, ?MODULE, 'N66242', inputStream}, (erlang:get({This, '$class'})):getResourceAsStreamAtStart(This, Resource, 2)),
        case (erlang:get({local, ?MODULE, 'N66242', inputStream}) =:= undefined) of
            true ->
            erlang:put({local, ?MODULE, 'N66242', inputStream}, (erlang:get({This, '$class'})):getResourceAsStreamAtStart(This, Resource, 1)),
            case (erlang:get({local, ?MODULE, 'N66242', inputStream}) =:= undefined) of
                true ->
                erlang:error({'Exception', (fun(Target_N66410) -> (erlang:get({Target_N66410, '$class'})):toString(Target_N66410) end)((fun(Target_N66417) -> (erlang:get({Target_N66417, '$class'})):append(Target_N66417, Resource) end)((fun(Target_N66424) -> (erlang:get({Target_N66424, '$class'})):append(Target_N66424, "Unable to obtain: ") end)('StringMaker':new())))});
                false -> ok
            end;
            false -> ok
        end,
        erlang:get({local, ?MODULE, 'N66242', inputStream}).

% throws Exception
getResourceAsStreamAtStart(This, Resource, StartIndex) when (is_list(Resource) orelse Resource =:= undefined), is_integer(StartIndex) ->
        try
        InputStream = 'FileInputStream':new((fun(Target_N66581) -> (erlang:get({Target_N66581, '$class'})):toString(Target_N66581) end)((fun(Target_N66588) -> (erlang:get({Target_N66588, '$class'})):append(Target_N66588, erlang:get({This, ext})) end)((fun(Target_N66595) -> (erlang:get({Target_N66595, '$class'})):append(Target_N66595, Resource) end)((fun(Target_N66602) -> (erlang:get({Target_N66602, '$class'})):append(Target_N66602, erlang:get({This, path})) end)('StringMaker':new()))))),
        case (InputStream =/= undefined) of
            true ->
            ByteArray = array:new((erlang:get({InputStream, '$class'})):available(InputStream), {default, 0}),
            (fun(Target_N66783) -> (erlang:get({Target_N66783, '$class'})):getByteArray(Target_N66783, InputStream, 'ByteArrayOutputStream':new(), ByteArray) end)('StreamUtil':getInstance()),
            throw({'$return', 'ByteArrayInputStream':new(ByteArray)});
            false -> ok
        end,
        InputStream
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

addResource(This, Resource, Value) when (is_list(Resource) orelse Resource =:= undefined) ->
        ok.

