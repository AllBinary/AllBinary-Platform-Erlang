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
% package org.allbinary.game.ag.layer.hud.basic.notification
% import org.allbinary.game.graphics.hud.BasicHudFactory
% import org.allbinary.graphics.color.BasicColorFactory
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.string.CommonStrings

-module('NoGameNotificationHudSingleton').
-allbinary_package('org.allbinary.game.ag.layer.hud.basic.notification').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

static_init() ->
    put({?MODULE, instance}, 'NoGameNotificationHudSingleton':new()),
    ok.

init_fields(This) ->
    put({This, logUtil}, 'LogUtil':getInstance()),
    put({This, gameNotificationHud}, get(allbinary_java:static_key('GameNotificationHud', 'NULL_GAME_NOTIFICATION'))),
    ok.


getInstance() ->
        get(allbinary_java:static_key('NoGameNotificationHudSingleton', instance)).

new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    init_fields(This),
        try
            BasicHudFactory = 'BasicHudFactory':getInstance(),
            put({This, gameNotificationHud}, 'NoGameGameNotificationHud':new())
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            CommonStrings = 'CommonStrings':getInstance(),
            (get({get({This, logUtil}), '$class'})):put(get({This, logUtil}), get({CommonStrings, 'EXCEPTION'}), This, get({CommonStrings, 'CONSTRUCTOR'}), E)
        end.

getGameNotificationHud(This) ->
        get({This, gameNotificationHud}).

