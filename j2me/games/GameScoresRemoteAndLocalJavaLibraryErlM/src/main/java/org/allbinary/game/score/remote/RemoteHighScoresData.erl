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
% package org.allbinary.game.score.remote

-module('RemoteHighScoresData').
-allbinary_package('org.allbinary.game.score.remote').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

static_init() ->
    erlang:put({?MODULE, 'SINGLETON'}, 'RemoteHighScoresData':new()),
    ok.

init_fields(This) ->
    erlang:put({This, 'HIGH_SCORES'}, "HIGH_SCORES"),
    erlang:put({This, 'CUSTOMER_USER_NAME'}, "CUSTOMER_USER_NAME"),
    erlang:put({This, 'DISPLAY_NAME'}, "DISPLAY_NAME"),
    erlang:put({This, 'SCORE'}, "SCORE"),
    erlang:put({This, 'GAME_INFO'}, "GAME_INFO"),
    erlang:put({This, 'GAME_CONFIGURATION'}, "GAME_CONFIGURATION"),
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
        erlang:get(allbinary_java:static_key('RemoteHighScoresData', 'SINGLETON')).

