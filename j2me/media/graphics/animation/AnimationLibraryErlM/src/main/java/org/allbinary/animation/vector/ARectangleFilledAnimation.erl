% Generated Code Do Not Modify
% package org.allbinary.animation.vector
% import javax.microedition.lcdui.Graphics
% import org.allbinary.graphics.color.BasicColorFactory

-module('ARectangleFilledAnimation').
-allbinary_package('org.allbinary.animation.vector').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['RectangleFilledAnimation']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('RectangleFilledAnimation', Function, Arguments).

init_fields(This) ->
    allbinary_java:init_field(This, x, 0),
    allbinary_java:init_field(This, y, 0),
    ok.


new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
        'RectangleFilledAnimation':'$init'(This, 0, 0, erlang:get({'BasicColorFactory':getInstance(), 'BLACK'})),
        init_fields(This).

nextFrame(This) ->
        ok.

paintXY(This, Graphics, UnusedX, UnusedY) when is_integer(UnusedX), is_integer(UnusedY) ->
        'RectangleFilledAnimation':paintXY(This, Graphics, erlang:get({This, x}), erlang:get({This, y}));
paintXY(This, Argument1, Argument2, Argument3) ->
    'RectangleFilledAnimation':paintXY(This, Argument1, Argument2, Argument3).

