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

-module('NoGameGameNotificationHud').
-allbinary_package('org.allbinary.game.ag.layer.hud.basic.notification').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['GameNotificationHud']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('GameNotificationHud', Function, Arguments).

init_fields(This) ->
    ok.


new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
        'GameNotificationHud':'$init'(This, erlang:get({'BasicHudFactory':getInstance(), 'TOPCENTER'}), erlang:get({'BasicHudFactory':getInstance(), 'HORIZONTAL'}), 2, erlang:get({'BasicColorFactory':getInstance(), 'RED'})),
        init_fields(This),
        erlang:put({This, updateMaxWidth}, 40),
        erlang:put({This, updateMaxHeight}, 14).

