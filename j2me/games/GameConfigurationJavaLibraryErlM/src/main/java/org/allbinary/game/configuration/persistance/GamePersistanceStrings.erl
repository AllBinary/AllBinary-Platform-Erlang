% 
% AllBinary Open License Version 1 
% Copyright (c) 2025 AllBinary 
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
% package org.allbinary.game.configuration.persistance

-module('GamePersistanceStrings').
-allbinary_package('org.allbinary.game.configuration.persistance').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

static_init() ->
    erlang:put({?MODULE, instance}, 'GamePersistanceStrings':new()),
    ok.

init_fields(This) ->
    erlang:put({This, 'SAVED_GAME_RECORD_ID'}, "_SG"),
    erlang:put({This, 'SAVED_GAME_CONFIGURATION_RECORD_ID'}, "_SGC"),
    erlang:put({This, 'DEFAULT_INPUT_MAPPING_RECORD_ID'}, "_DIM"),
    erlang:put({This, 'SAVED_INPUT_CONFIGURATION_RECORD_ID'}, "_SIC"),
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
        erlang:get(allbinary_java:static_key('GamePersistanceStrings', instance)).

