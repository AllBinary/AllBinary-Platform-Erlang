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
    put({?MODULE, instance}, 'LogConfigTypeFactory':new()),
    ok.

init_fields(This) ->
    put({This, 'NO_DESCRIPTION'}, "No Description"),
    put({This, 'OS'}, 'LogConfigType':new("Operating System", get({This, 'NO_DESCRIPTION'}))),
    put({This, 'FACTORYERROR'}, 'LogConfigType':new("Factory Error", get({This, 'NO_DESCRIPTION'}))),
    put({This, 'FILE'}, 'LogConfigType':new("File", get({This, 'NO_DESCRIPTION'}))),
    put({This, 'FILEERROR'}, 'LogConfigType':new("File Error", get({This, 'NO_DESCRIPTION'}))),
    put({This, 'IDLOGGING'}, 'LogConfigType':new("ID Logging", get({This, 'NO_DESCRIPTION'}))),
    put({This, 'REPLACE'}, 'LogConfigType':new("Replace", get({This, 'NO_DESCRIPTION'}))),
    put({This, 'REPLACE_INFO'}, 'LogConfigType':new("Replace Info", get({This, 'NO_DESCRIPTION'}))),
    put({This, 'REPLACEERROR'}, 'LogConfigType':new("Replace Error", get({This, 'NO_DESCRIPTION'}))),
    ok.


getInstance() ->
        get(allbinary_java:static_key('LogConfigTypeFactory', instance)).

new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    init_fields(This),
        (fun(Target_N66268) -> (get({Target_N66268, '$class'})):add(Target_N66268, get({This, 'OS'})) end)(get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))),
        (fun(Target_N66307) -> (get({Target_N66307, '$class'})):add(Target_N66307, get({This, 'FACTORYERROR'})) end)(get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))).

