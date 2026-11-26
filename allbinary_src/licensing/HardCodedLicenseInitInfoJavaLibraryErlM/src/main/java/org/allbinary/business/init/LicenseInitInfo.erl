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
% import org.allbinary.debug.DebugFactory
% import org.allbinary.debug.NoDebug
% import org.allbinary.logic.string.StringUtil
% import org.allbinary.util.BasicArrayList
% import org.allbinary.util.BasicArrayListD

-module('LicenseInitInfo').
-allbinary_package('org.allbinary.business.init').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

init_fields(This) ->
    erlang:put({This, id}, erlang:get({'StringUtil':getInstance(), 'EMPTY_STRING'})),
    erlang:put({This, serverList}, 'BasicArrayListD':new()),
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

getLicenseId(This) ->
        erlang:get({This, id}).

getServer(This, Index) when is_integer(Index) ->
        (fun(Target_N65879) -> (erlang:get({Target_N65879, '$class'})):get(Target_N65879, Index) end)(erlang:get({This, serverList})).

getNumberOfServers(This) ->
        (fun(Target_N65968) -> (erlang:get({Target_N65968, '$class'})):size(Target_N65968) end)(erlang:get({This, serverList})).

setLicenseId(This, Value) when (is_list(Value) orelse Value =:= undefined) ->
        erlang:put({This, id}, Value).

clearServers(This) ->
        (fun(Target_N66090) -> (erlang:get({Target_N66090, '$class'})):clear(Target_N66090) end)(erlang:get({This, serverList})).

setServer(This, Value, Index) when (is_list(Value) orelse Value =:= undefined), is_integer(Index) ->
        (fun(Target_N66138) -> (erlang:get({Target_N66138, '$class'})):addAt(Target_N66138, Index, Value) end)(erlang:get({This, serverList})).

addServer(This, Value) when (is_list(Value) orelse Value =:= undefined) ->
        (fun(Target_N66238) -> (erlang:get({Target_N66238, '$class'})):add(Target_N66238, Value) end)(erlang:get({This, serverList})).

getServerList(This) ->
        erlang:get({This, serverList}).

setServerList(This, Servers) ->
        case ('DebugFactory':getInstance() =:= 'NoDebug':getInstance()) of
            true ->
            erlang:put({This, serverList}, Servers);
            false -> ok
        end.

