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
% package org.allbinary.game.configuration.event
% import org.allbinary.game.configuration.GameConfiguration

-module('ChangedGameFeatureListener').
-allbinary_package('org.allbinary.game.configuration.event').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['BaseChangedGameFeatureListener']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('BaseChangedGameFeatureListener', Function, Arguments).

static_init() ->
    erlang:put({?MODULE, gameFeatureListener}, 'ChangedGameFeatureListener':new()),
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
    'BaseChangedGameFeatureListener':'$init'(This),
    init_fields(This).


getInstance() ->
        erlang:get(allbinary_java:static_key('ChangedGameFeatureListener', gameFeatureListener)).

isChangedGameConfiguration(This, GameConfiguration) ->
        (fun(Target_N65744) -> (erlang:get({Target_N65744, '$class'})):contains(Target_N65744, GameConfiguration) end)(erlang:get({This, list})).

