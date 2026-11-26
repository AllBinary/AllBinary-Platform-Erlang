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
% package org.allbinary.business.init.db
% import org.allbinary.logic.io.path.AbPathData
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.string.CommonSeps

-module('DbConnectionInfo').
-allbinary_package('org.allbinary.business.init.db').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
% implements DatabaseConnectionInfoInterface
-allbinary_implements(['DatabaseConnectionInfoInterface']).

init_fields(This) ->
    allbinary_java:init_field(This, jdbcDriver, undefined),
    allbinary_java:init_field(This, name, undefined),
    allbinary_java:init_field(This, userName, undefined),
    allbinary_java:init_field(This, password, undefined),
    allbinary_java:init_field(This, schema, undefined),
    allbinary_java:init_field(This, server, undefined),
    allbinary_java:init_field(This, port, undefined),
    allbinary_java:init_field(This, url, undefined),
    allbinary_java:init_field(This, host, undefined),
    erlang:put({This, 'SCHEMA_SEP'}, "://"),
    erlang:put({This, 'USER_NAME_KEY'}, "?user="),
    erlang:put({This, 'PASSWORD_KEY'}, "&password="),
    ok.


new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    init_fields(This),
        ok.

updateUrl(This) ->
        (erlang:get({This, '$class'})):updateHost(This),
        StringBuffer = 'StringMaker':new(),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, (erlang:get({This, '$class'})):getHost(This)),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, (erlang:get({This, '$class'})):getName(This)),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, (erlang:get({This, '$class'})):getUserNameKey(This)),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, (erlang:get({This, '$class'})):getUserName(This)),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, (erlang:get({This, '$class'})):getPasswordKey(This)),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, (erlang:get({This, '$class'})):getPassword(This)),
        erlang:put({This, url}, (erlang:get({StringBuffer, '$class'})):toString(StringBuffer)).

getUrl(This) ->
        erlang:get({This, url}).

getJdbcDriver(This) ->
        erlang:get({This, jdbcDriver}).

getName(This) ->
        erlang:get({This, name}).

getUserName(This) ->
        erlang:get({This, userName}).

getPassword(This) ->
        erlang:get({This, password}).

updateHost(This) ->
        StringBuffer = 'StringMaker':new(),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, (erlang:get({This, '$class'})):getSchema(This)),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({This, 'SCHEMA_SEP'})),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, (erlang:get({This, '$class'})):getServer(This)),
        case (((erlang:get({This, '$class'})):getPort(This) =/= undefined) andalso ((fun(Target_N66818) -> (erlang:get({Target_N66818, '$class'})):length(Target_N66818) end)((erlang:get({This, '$class'})):getPort(This)) > 1)) of
            true ->
            (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({'CommonSeps':getInstance(), 'COLON'})),
            (erlang:get({StringBuffer, '$class'})):append(StringBuffer, (erlang:get({This, '$class'})):getPort(This));
            false -> ok
        end,
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({'AbPathData':getInstance(), 'SEPARATOR'})),
        erlang:put({This, host}, (erlang:get({StringBuffer, '$class'})):toString(StringBuffer)).

getHost(This) ->
        erlang:get({This, host}).

getSchema(This) ->
        erlang:get({This, schema}).

getServer(This) ->
        erlang:get({This, server}).

getPort(This) ->
        erlang:get({This, port}).

setJdbcDriver(This, Value) when (is_list(Value) orelse Value =:= undefined) ->
        erlang:put({This, jdbcDriver}, Value).

setName(This, Value) when (is_list(Value) orelse Value =:= undefined) ->
        erlang:put({This, name}, Value),
        (erlang:get({This, '$class'})):updateUrl(This).

setUserName(This, Value) when (is_list(Value) orelse Value =:= undefined) ->
        erlang:put({This, userName}, Value),
        (erlang:get({This, '$class'})):updateUrl(This).

setPassword(This, Value) when (is_list(Value) orelse Value =:= undefined) ->
        erlang:put({This, password}, Value),
        (erlang:get({This, '$class'})):updateUrl(This).

setSchema(This, Value) when (is_list(Value) orelse Value =:= undefined) ->
        erlang:put({This, schema}, Value),
        (erlang:get({This, '$class'})):updateUrl(This).

setServer(This, Value) when (is_list(Value) orelse Value =:= undefined) ->
        erlang:put({This, server}, Value),
        (erlang:get({This, '$class'})):updateUrl(This).

setPort(This, Value) when (is_list(Value) orelse Value =:= undefined) ->
        erlang:put({This, port}, Value),
        (erlang:get({This, '$class'})):updateUrl(This).

getUserNameKey(This) ->
        erlang:get({This, 'USER_NAME_KEY'}).

getPasswordKey(This) ->
        erlang:get({This, 'PASSWORD_KEY'}).

