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
% package org.allbinary.game.configuration.feature
% import org.allbinary.game.configuration.event.ChangedGameFeatureListener
% import org.allbinary.logic.StdUtil
% import org.allbinary.util.ABHashtable

-module('Feature').
-allbinary_package('org.allbinary.game.configuration.feature').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

static_init() ->
    erlang:put({?MODULE, hashtable}, (fun(Target_N65692) -> (erlang:get({Target_N65692, '$class'})):createHashtable(Target_N65692) end)('StdUtil':getInstance())),
    ok.

init_fields(This) ->
    allbinary_java:init_field(This, name, undefined),
    ok.


new(Name) when (is_list(Name) orelse Name =:= undefined) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Name),
    This.

'$init'(This, Name) when (is_list(Name) orelse Name =:= undefined) ->
    init_fields(This),
        erlang:put({This, name}, Name),
        'Feature':add(Name, This),
        (fun(Target_N65857) -> (erlang:get({Target_N65857, '$class'})):add(Target_N65857, This) end)('ChangedGameFeatureListener':getInstance()).

getInstance(Name) when (is_list(Name) orelse Name =:= undefined) ->
        (fun(Target_N65936) -> (erlang:get({Target_N65936, '$class'})):get(Target_N65936, Name) end)(erlang:get(allbinary_java:static_key('Feature', hashtable))).

add(Name, GameFeature) when (is_list(Name) orelse Name =:= undefined) ->
        (fun(Target_N66038) -> (erlang:get({Target_N66038, '$class'})):put(Target_N66038, Name, GameFeature) end)(erlang:get(allbinary_java:static_key('Feature', hashtable))).

toString(This) ->
        (erlang:get({This, '$class'})):getName(This).

getName(This) ->
        erlang:get({This, name}).

