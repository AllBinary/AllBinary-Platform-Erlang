% 
% AllBinary Open License Version 1 
% Copyright (c) 2022 AllBinary 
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
% package org.allbinary.logic.communication.log.config.type

-module('LogConfigTypeFactory').
-allbinary_package('org.allbinary.logic.communication.log.config.type').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

static_init() ->
    erlang:put({?MODULE, instance}, 'LogConfigTypeFactory':new()),
    ok.

init_fields(This) ->
    erlang:put({This, 'NO_DESCRIPTION'}, "No Description"),
    erlang:put({This, 'OS'}, 'LogConfigType':new("Operating System", erlang:get({This, 'NO_DESCRIPTION'}))),
    erlang:put({This, 'FACTORYERROR'}, 'LogConfigType':new("Factory Error", erlang:get({This, 'NO_DESCRIPTION'}))),
    ok.


getInstance() ->
        erlang:get(allbinary_java:static_key('LogConfigTypeFactory', instance)).

new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    init_fields(This),
        (fun(Target_N65884) -> (erlang:get({Target_N65884, '$class'})):add(Target_N65884, erlang:get({This, 'OS'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))),
        (fun(Target_N65923) -> (erlang:get({Target_N65923, '$class'})):add(Target_N65923, erlang:get({This, 'FACTORYERROR'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))).

