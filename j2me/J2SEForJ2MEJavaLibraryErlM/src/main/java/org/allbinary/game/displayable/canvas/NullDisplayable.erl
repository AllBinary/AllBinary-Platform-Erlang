% Generated Code Do Not Modify
% package org.allbinary.game.displayable.canvas
% import javax.microedition.lcdui.Canvas
% import javax.microedition.lcdui.Graphics
% import org.allbinary.canvas.BaseGameStatistics
% import org.allbinary.canvas.GameStatisticsFactory

-module('NullDisplayable').
-allbinary_package('org.allbinary.game.displayable.canvas').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['Canvas']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('Canvas', Function, Arguments).

static_init() ->
    put({?MODULE, 'SINGLETON'}, 'NullDisplayable':new()),
    ok.

init_fields(This) ->
    put({This, baseGameStatistics}, 'GameStatisticsFactory':getInstance()),
    ok.


getInstance() ->
        get(allbinary_java:static_key('NullDisplayable', 'SINGLETON')).

new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    'Canvas':'$init'(This),
    init_fields(This),
        ok.

paint(This, Graphics) ->
        (get({get({This, baseGameStatistics}), '$class'})):nextRefresh(get({This, baseGameStatistics})).

