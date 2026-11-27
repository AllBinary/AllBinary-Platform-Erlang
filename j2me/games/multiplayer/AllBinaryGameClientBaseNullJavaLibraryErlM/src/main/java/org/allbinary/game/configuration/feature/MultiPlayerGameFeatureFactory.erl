% Generated Code Do Not Modify
% package org.allbinary.game.configuration.feature
% import javax.microedition.lcdui.MidpCanvas
% import org.allbinary.game.commands.GameCommandsFactory

-module('MultiPlayerGameFeatureFactory').
-allbinary_package('org.allbinary.game.configuration.feature').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

static_init() ->
    erlang:put({?MODULE, instance}, 'MultiPlayerGameFeatureFactory':new()),
    ok.

init_fields(This) ->
    ok.


getInstance() ->
        erlang:get(allbinary_java:static_key('MultiPlayerGameFeatureFactory', instance)).

new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    init_fields(This),
        ok.

addCommands(This, AnyType) ->
        GameCommandsFactory = 'GameCommandsFactory':getInstance(),
        Canvas = AnyType,
        (erlang:get({Canvas, '$class'})):addCommand(Canvas, erlang:get({GameCommandsFactory, 'QUIT_COMMAND'})).

