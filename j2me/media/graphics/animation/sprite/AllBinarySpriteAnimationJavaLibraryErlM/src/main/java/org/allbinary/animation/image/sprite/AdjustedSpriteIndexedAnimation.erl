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
% package org.allbinary.animation.image.sprite
% import javax.microedition.lcdui.Graphics
% import javax.microedition.lcdui.Image
% import javax.microedition.lcdui.game.Sprite
% import org.allbinary.animation.AnimationBehavior
% import org.allbinary.graphics.color.BasicColor
% import org.allbinary.graphics.color.BasicColorUtil

-module('AdjustedSpriteIndexedAnimation').
-allbinary_package('org.allbinary.animation.image.sprite').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['SpriteIndexedAnimation']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('SpriteIndexedAnimation', Function, Arguments).

init_fields(This) ->
    allbinary_java:init_field(This, dx, 0),
    allbinary_java:init_field(This, dy, 0),
    ok.


new(Sprite, Image, BasicColorArray, Dx, Dy, AnimationBehavior) when (is_tuple(BasicColorArray) orelse BasicColorArray =:= undefined), is_integer(Dx), is_integer(Dy) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    put({This, '$class'}, ?MODULE),
    '$init'(This, Sprite, Image, BasicColorArray, Dx, Dy, AnimationBehavior),
    This.

'$init'(This, Sprite, Image, BasicColorArray, Dx, Dy, AnimationBehavior) when (is_tuple(BasicColorArray) orelse BasicColorArray =:= undefined), is_integer(Dx), is_integer(Dy) ->
        'SpriteIndexedAnimation':'$init'(This, Sprite, Image, BasicColorArray, AnimationBehavior),
        init_fields(This),
        put({This, dx}, Dx),
        put({This, dy}, Dy).

paintFrame(This, Graphics, Frame, X, Y) when is_integer(Frame), is_integer(X), is_integer(Y) ->
        (get({This, '$class'})):setFrame(This, Frame),
        (get({get({This, sprite}), '$class'})):setPosition(get({This, sprite}), (X + get({This, dx})), (Y + get({This, dy}))),
        'SpriteIndexedAnimation':paint(This, Graphics);
paintFrame(This, Argument1, Argument2, Argument3, Argument4) ->
    'SpriteIndexedAnimation':paintFrame(This, Argument1, Argument2, Argument3, Argument4).

paintXY(This, G, X, Y) when is_integer(X), is_integer(Y) ->
        (get({get({This, sprite}), '$class'})):setPosition(get({This, sprite}), (X + get({This, dx})), (Y + get({This, dy}))),
        'SpriteIndexedAnimation':paint(This, G);
paintXY(This, Argument1, Argument2, Argument3) ->
    'SpriteIndexedAnimation':paintXY(This, Argument1, Argument2, Argument3).

paint(This, G) ->
        (get({get({This, sprite}), '$class'})):setPosition(get({This, sprite}), get({This, dx}), get({This, dy})),
        'SpriteIndexedAnimation':paint(This, G).

