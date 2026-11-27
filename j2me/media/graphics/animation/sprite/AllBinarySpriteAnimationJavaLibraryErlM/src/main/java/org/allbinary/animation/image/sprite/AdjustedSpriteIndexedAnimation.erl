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
% import javax.microedition.lcdui.MidpImage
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
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Sprite, Image, BasicColorArray, Dx, Dy, AnimationBehavior),
    This.

'$init'(This, Sprite, Image, BasicColorArray, Dx, Dy, AnimationBehavior) when (is_tuple(BasicColorArray) orelse BasicColorArray =:= undefined), is_integer(Dx), is_integer(Dy) ->
        'SpriteIndexedAnimation':'$init'(This, Sprite, Image, BasicColorArray, AnimationBehavior),
        init_fields(This),
        erlang:put({This, dx}, Dx),
        erlang:put({This, dy}, Dy).

paintFrame(This, Graphics, Frame, X, Y) when is_integer(Frame), is_integer(X), is_integer(Y) ->
        (erlang:get({This, '$class'})):setFrame(This, Frame),
        (fun(Target_N66128) -> (erlang:get({Target_N66128, '$class'})):setPosition(Target_N66128, (X + erlang:get({This, dx})), (Y + erlang:get({This, dy}))) end)(erlang:get({This, sprite})),
        'SpriteIndexedAnimation':paint(This, Graphics);
paintFrame(This, Argument1, Argument2, Argument3, Argument4) ->
    'SpriteIndexedAnimation':paintFrame(This, Argument1, Argument2, Argument3, Argument4).

paintXY(This, G, X, Y) when is_integer(X), is_integer(Y) ->
        (fun(Target_N66351) -> (erlang:get({Target_N66351, '$class'})):setPosition(Target_N66351, (X + erlang:get({This, dx})), (Y + erlang:get({This, dy}))) end)(erlang:get({This, sprite})),
        'SpriteIndexedAnimation':paint(This, G);
paintXY(This, Argument1, Argument2, Argument3) ->
    'SpriteIndexedAnimation':paintXY(This, Argument1, Argument2, Argument3).

paint(This, G) ->
        (fun(Target_N66554) -> (erlang:get({Target_N66554, '$class'})):setPosition(Target_N66554, erlang:get({This, dx}), erlang:get({This, dy})) end)(erlang:get({This, sprite})),
        'SpriteIndexedAnimation':paint(This, G).

