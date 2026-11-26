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
% package org.allbinary.game.configuration
% import org.allbinary.logic.StdUtil
% import org.allbinary.util.ABHashtable
% import org.allbinary.util.BasicArrayList
% import org.allbinary.util.BasicArrayListD

-module('GameConfigurationSingleton').
-allbinary_package('org.allbinary.game.configuration').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

static_init() ->
    erlang:put({?MODULE, 'SINGLETON'}, 'GameConfigurationSingleton':new()),
    ok.

init_fields(This) ->
    allbinary_java:init_field(This, list, undefined),
    allbinary_java:init_field(This, hashtable, undefined),
    ok.


getInstance() ->
        erlang:get(allbinary_java:static_key('GameConfigurationSingleton', 'SINGLETON')).

new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    init_fields(This),
        erlang:put({This, list}, 'BasicArrayListD':new()),
        erlang:put({This, hashtable}, (fun(Target_N65920) -> (erlang:get({Target_N65920, '$class'})):createHashtable(Target_N65920) end)('StdUtil':getInstance())).

getInstanceByName(This, Name) when (is_list(Name) orelse Name =:= undefined) ->
        (fun(Target_N65974) -> (erlang:get({Target_N65974, '$class'})):get(Target_N65974, Name) end)(erlang:get({This, hashtable})).

getOptionsBasicArrayList(This) ->
        erlang:get({This, list}).

add(This, GameConfiguration) ->
        (fun(Target_N66112) -> (erlang:get({Target_N66112, '$class'})):add(Target_N66112, GameConfiguration) end)(erlang:get({This, list})).

getHashtable(This) ->
        erlang:get({This, hashtable}).

