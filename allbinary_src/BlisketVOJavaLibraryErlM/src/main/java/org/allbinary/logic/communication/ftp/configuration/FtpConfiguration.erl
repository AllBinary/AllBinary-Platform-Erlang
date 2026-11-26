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
% package org.allbinary.logic.communication.ftp.configuration
% import java.util.HashMap

-module('FtpConfiguration').
-allbinary_package('org.allbinary.logic.communication.ftp.configuration').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
% implements FtpConfigurationInterface
-allbinary_implements(['FtpConfigurationInterface']).

init_fields(This) ->
    allbinary_java:init_field(This, ftpServer, undefined),
    allbinary_java:init_field(This, ftpPath, undefined),
    allbinary_java:init_field(This, ftpUserName, undefined),
    allbinary_java:init_field(This, ftpPassword, undefined),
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

new(HashMap) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, HashMap),
    This.

'$init'(This, HashMap) ->
    init_fields(This),
        erlang:put({This, ftpServer}, (erlang:get({HashMap, '$class'})):get(HashMap, erlang:get(allbinary_java:static_key('FtpConfigurationData', 'SERVER')))),
        erlang:put({This, ftpPath}, (erlang:get({HashMap, '$class'})):get(HashMap, erlang:get(allbinary_java:static_key('FtpConfigurationData', 'PATH')))),
        erlang:put({This, ftpUserName}, (erlang:get({HashMap, '$class'})):get(HashMap, erlang:get(allbinary_java:static_key('FtpConfigurationData', 'USERNAME')))),
        erlang:put({This, ftpPassword}, (erlang:get({HashMap, '$class'})):get(HashMap, erlang:get(allbinary_java:static_key('FtpConfigurationData', 'PASSWORD')))).

getServer(This) ->
        erlang:get({This, ftpServer}).

getPath(This) ->
        erlang:get({This, ftpPath}).

getUserName(This) ->
        erlang:get({This, ftpUserName}).

getPassword(This) ->
        erlang:get({This, ftpPassword}).

setServer(This, Value) when (is_list(Value) orelse Value =:= undefined) ->
        erlang:put({This, ftpServer}, Value).

setPath(This, Value) when (is_list(Value) orelse Value =:= undefined) ->
        erlang:put({This, ftpPath}, Value).

setUserName(This, Value) when (is_list(Value) orelse Value =:= undefined) ->
        erlang:put({This, ftpUserName}, Value).

setPassword(This, Value) when (is_list(Value) orelse Value =:= undefined) ->
        erlang:put({This, ftpPassword}, Value).

