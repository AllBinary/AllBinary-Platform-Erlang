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
% package org.allbinary.game

-module('GameInfoData').
-allbinary_package('org.allbinary.game').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

static_init() ->
    put({?MODULE, instance}, 'GameInfoData':new()),
    ok.

init_fields(This) ->
    put({This, 'GAME_TYPE'}, "GAME_TYPE"),
    put({This, 'GAME_MODE'}, "GAME_MODE"),
    put({This, 'PLAYER_TYPE'}, "PLAYER_TYPE"),
    put({This, 'HIGHEST_LEVEL'}, "HIGHEST_LEVEL"),
    put({This, 'CURRENT_LEVEL'}, "CURRENT_LEVEL"),
    put({This, 'SOFTWARE_INFORMATION'}, "SOFTWARE_INFORMATION"),
    ok.


getInstance() ->
        get(allbinary_java:static_key('GameInfoData', instance)).

new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    init_fields(This),
        ok.

