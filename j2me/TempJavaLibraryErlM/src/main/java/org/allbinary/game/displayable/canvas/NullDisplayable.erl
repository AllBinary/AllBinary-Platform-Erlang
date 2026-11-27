% Generated Code Do Not Modify
% package org.allbinary.game.displayable.canvas
% import javax.microedition.lcdui.MidpCanvas
% import javax.microedition.lcdui.Graphics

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
        ok.

