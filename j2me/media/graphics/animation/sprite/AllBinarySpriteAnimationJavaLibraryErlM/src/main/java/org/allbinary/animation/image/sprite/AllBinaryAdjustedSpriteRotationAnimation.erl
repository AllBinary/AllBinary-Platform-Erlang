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

-module('AllBinaryAdjustedSpriteRotationAnimation').
-allbinary_package('org.allbinary.animation.image.sprite').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['AllBinarySpriteRotationAnimation']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('AllBinarySpriteRotationAnimation', Function, Arguments).

init_fields(This) ->
    allbinary_java:init_field(This, dx, 0),
    allbinary_java:init_field(This, dy, 0),
    ok.


new(Sprite, Image, Dx, Dy, AnimationBehavior) when is_integer(Dx), is_integer(Dy) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Sprite, Image, Dx, Dy, AnimationBehavior),
    This.

'$init'(This, Sprite, Image, Dx, Dy, AnimationBehavior) when is_integer(Dx), is_integer(Dy) ->
        'AllBinarySpriteRotationAnimation':'$init'(This, Sprite, Image, AnimationBehavior),
        init_fields(This),
        erlang:put({This, dx}, Dx),
        erlang:put({This, dy}, Dy).

paintXY(This, G, X, Y) when is_integer(X), is_integer(Y) ->
        (fun(Target_N65994) -> (erlang:get({Target_N65994, '$class'})):setPosition(Target_N65994, (X + erlang:get({This, dx})), (Y + erlang:get({This, dy}))) end)(erlang:get({This, sprite})),
        (erlang:get({This, '$class'})):paint(This, G);
paintXY(This, Argument1, Argument2, Argument3) ->
    'AllBinarySpriteRotationAnimation':paintXY(This, Argument1, Argument2, Argument3).

