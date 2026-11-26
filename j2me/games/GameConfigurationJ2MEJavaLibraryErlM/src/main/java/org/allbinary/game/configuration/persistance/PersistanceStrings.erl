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

-module('PersistanceStrings').
-allbinary_package('org.allbinary.game.configuration.persistance').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

static_init() ->
    erlang:put({?MODULE, instance}, 'PersistanceStrings':new()),
    ok.

init_fields(This) ->
    erlang:put({This, 'SAVING'}, "Saving: "),
    erlang:put({This, 'NUMBER_OF_RECORDS'}, "Number of records: "),
    erlang:put({This, 'LOADING_ID'}, "Loading data with id: "),
    erlang:put({This, 'LOAD_ALL'}, "loadAll"),
    erlang:put({This, 'DELETING_WITH_ID'}, "Deleting data with id: "),
    erlang:put({This, 'CLOSING_RECORDSTORE'}, "Closing RecordStore"),
    erlang:put({This, 'NOT_SAVING'}, "Not Saving: "),
    erlang:put({This, 'ERROR_LOADING'}, "Error Loading gameActionInput: "),
    erlang:put({This, 'ERROR_LOADING_ID'}, "Error Loading id: "),
    erlang:put({This, 'ID'}, " id: "),
    erlang:put({This, 'GAME_ACTION_INPUT'}, " GameActionInput: "),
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
        erlang:get(allbinary_java:static_key('PersistanceStrings', instance)).

