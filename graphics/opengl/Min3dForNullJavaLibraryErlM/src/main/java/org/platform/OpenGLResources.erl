% Generated Code Do Not Modify
% package org.platform
% import java.io.InputStream

-module('OpenGLResources').
-allbinary_package('org.platform').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

static_init() ->
    erlang:put({?MODULE, instance}, 'OpenGLResources':new()),
    ok.

init_fields(This) ->
    ok.

new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    init_fields(This).


getInstance() ->
        erlang:get(allbinary_java:static_key('OpenGLResources', instance)).

init(This) ->
        ok.

isExcluded(This, Name) when (is_list(Name) orelse Name =:= undefined) ->
        erlang:error({'RuntimeException'}).

getIdentifier(This, Name, DefType, DefPackage) when (is_list(Name) orelse Name =:= undefined), (is_list(DefType) orelse DefType =:= undefined), (is_list(DefPackage) orelse DefPackage =:= undefined) ->
        erlang:error({'RuntimeException'}).

% throws Exception
openRawResource(This, Id) when is_integer(Id) ->
        erlang:error({'RuntimeException'}).

% throws Exception
openRawResourceFromName(This, ResourceName) when (is_list(ResourceName) orelse ResourceName =:= undefined) ->
        erlang:error({'RuntimeException'}).

% throws Exception
getResourceAsStream(This, ResourceName) when (is_list(ResourceName) orelse ResourceName =:= undefined) ->
        erlang:error({'RuntimeException'}).

getPackageName(This) ->
        erlang:error({'RuntimeException'}).

