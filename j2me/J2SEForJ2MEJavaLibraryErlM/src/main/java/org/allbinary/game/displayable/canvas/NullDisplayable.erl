% Generated Code Do Not Modify
% package org.allbinary.game.displayable.canvas
% import javax.microedition.lcdui.MidpCanvas
% import javax.microedition.lcdui.Graphics
% import org.allbinary.canvas.BaseGameStatistics
% import org.allbinary.canvas.GameStatisticsFactory

-module('NullDisplayable').
-allbinary_package('org.allbinary.game.displayable.canvas').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['MidpCanvas']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('MidpCanvas', Function, Arguments).

static_init() ->
    erlang:put({?MODULE, 'SINGLETON'}, 'NullDisplayable':new()),
    ok.

init_fields(This) ->
    erlang:put({This, baseGameStatistics}, 'GameStatisticsFactory':getInstance()),
    ok.


getInstance() ->
        erlang:get(allbinary_java:static_key('NullDisplayable', 'SINGLETON')).

new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    'MidpCanvas':'$init'(This),
    init_fields(This),
        ok.

paint(This, Graphics) ->
        (fun(Target_N65888) -> (erlang:get({Target_N65888, '$class'})):nextRefresh(Target_N65888) end)(erlang:get({This, baseGameStatistics})).

