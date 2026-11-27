% 
% AllBinary Open License Version 1 
% Copyright (c) 2022 AllBinary 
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
% package org.allbinary.animation.image
% import javax.microedition.lcdui.Graphics
% import javax.microedition.lcdui.MidpImage
% import org.allbinary.animation.AnimationBehavior

-module('AdjustedImageAnimation').
-allbinary_package('org.allbinary.animation.image').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['ImageAnimation']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('ImageAnimation', Function, Arguments).

init_fields(This) ->
    allbinary_java:init_field(This, dx, 0),
    allbinary_java:init_field(This, dy, 0),
    ok.


new(Image, Dx, Dy, AnimationBehavior) when is_integer(Dx), is_integer(Dy) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Image, Dx, Dy, AnimationBehavior),
    This.

'$init'(This, Image, Dx, Dy, AnimationBehavior) when is_integer(Dx), is_integer(Dy) ->
        'ImageAnimation':'$init'(This, Image, AnimationBehavior),
        init_fields(This),
        (erlang:get({This, '$class'})):init(This, Dx, Dy).

% throws Exception
init(This, Dx, Dy) when is_integer(Dx), is_integer(Dy) ->
        (erlang:get({This, '$class'})):setDx(This, Dx),
        (erlang:get({This, '$class'})):setDy(This, Dy);
init(This, Argument1, Argument2) ->
    'ImageAnimation':init(This, Argument1, Argument2).

paintXY(This, Graphics, X, Y) when is_integer(X), is_integer(Y) ->
        'ImageAnimation':paintXY(This, Graphics, (X + erlang:get({This, dx})), (Y + erlang:get({This, dy})));
paintXY(This, Argument1, Argument2, Argument3) ->
    'ImageAnimation':paintXY(This, Argument1, Argument2, Argument3).

setDx(This, Dx) when is_integer(Dx) ->
        erlang:put({This, dx}, Dx);
setDx(This, Argument1) ->
    'ImageAnimation':setDx(This, Argument1).

getDx(This) ->
        erlang:get({This, dx}).

setDy(This, Dy) when is_integer(Dy) ->
        erlang:put({This, dy}, Dy);
setDy(This, Argument1) ->
    'ImageAnimation':setDy(This, Argument1).

getDy(This) ->
        erlang:get({This, dy}).

