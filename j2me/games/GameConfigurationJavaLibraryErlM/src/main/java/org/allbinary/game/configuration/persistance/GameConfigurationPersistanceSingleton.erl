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
% package org.allbinary.game.configuration.persistance

-module('GameConfigurationPersistanceSingleton').
-allbinary_package('org.allbinary.game.configuration.persistance').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['KeyValuePersistance']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('KeyValuePersistance', Function, Arguments).

static_init() ->
    erlang:put({?MODULE, 'GAME_PERSISTANCE'}, 'GameConfigurationPersistanceSingleton':new()),
    ok.

init_fields(This) ->
    ok.


getInstance() ->
        erlang:get(allbinary_java:static_key('GameConfigurationPersistanceSingleton', 'GAME_PERSISTANCE')).

new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
        'KeyValuePersistance':'$init'(This, erlang:get({'GamePersistanceStrings':getInstance(), 'SAVED_GAME_CONFIGURATION_RECORD_ID'})),
        init_fields(This).

