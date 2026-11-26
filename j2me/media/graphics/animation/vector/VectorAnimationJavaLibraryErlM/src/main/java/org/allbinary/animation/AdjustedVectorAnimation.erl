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
% package org.allbinary.animation
% import javax.microedition.lcdui.Graphics
% import org.allbinary.graphics.color.BasicColor

-module('AdjustedVectorAnimation').
-allbinary_package('org.allbinary.animation').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['VectorAnimation']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('VectorAnimation', Function, Arguments).

init_fields(This) ->
    allbinary_java:init_field(This, dx, 0),
    allbinary_java:init_field(This, dy, 0),
    ok.


new(CurrentPoints, BasicColor, Dx, Dy, AnimationBehavior) when (is_tuple(CurrentPoints) orelse CurrentPoints =:= undefined), is_integer(Dx), is_integer(Dy) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, CurrentPoints, BasicColor, Dx, Dy, AnimationBehavior),
    This.

'$init'(This, CurrentPoints, BasicColor, Dx, Dy, AnimationBehavior) when (is_tuple(CurrentPoints) orelse CurrentPoints =:= undefined), is_integer(Dx), is_integer(Dy) ->
        'VectorAnimation':'$init'(This, CurrentPoints, BasicColor, AnimationBehavior),
        init_fields(This),
        erlang:put({This, dx}, Dx),
        erlang:put({This, dy}, Dy).

paintXY(This, Graphics, X, Y) when is_integer(X), is_integer(Y) ->
        'VectorAnimation':paintXY(This, Graphics, (X + erlang:get({This, dx})), (Y + erlang:get({This, dy})));
paintXY(This, Argument1, Argument2, Argument3) ->
    'VectorAnimation':paintXY(This, Argument1, Argument2, Argument3).

