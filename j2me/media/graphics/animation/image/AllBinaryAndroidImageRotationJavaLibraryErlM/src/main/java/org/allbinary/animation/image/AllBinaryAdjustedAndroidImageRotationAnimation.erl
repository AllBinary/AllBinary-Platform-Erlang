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
% package org.allbinary.animation.image
% import javax.microedition.lcdui.Graphics
% import javax.microedition.lcdui.MidpImage
% import org.allbinary.animation.AnimationBehavior
% import org.allbinary.math.AngleInfo

-module('AllBinaryAdjustedAndroidImageRotationAnimation').
-allbinary_package('org.allbinary.animation.image').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['AllBinaryFlickerAndroidImageRotationAnimation']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('AllBinaryFlickerAndroidImageRotationAnimation', Function, Arguments).

init_fields(This) ->
    allbinary_java:init_field(This, dx, 0),
    allbinary_java:init_field(This, dy, 0),
    ok.


new(OriginalImage, Image, AngleInfo, TotalAngle, Dx, Dy, AnimationBehavior) when is_integer(TotalAngle), is_integer(Dx), is_integer(Dy) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, OriginalImage, Image, AngleInfo, TotalAngle, Dx, Dy, AnimationBehavior),
    This.

'$init'(This, OriginalImage, Image, AngleInfo, TotalAngle, Dx, Dy, AnimationBehavior) when is_integer(TotalAngle), is_integer(Dx), is_integer(Dy) ->
        'AllBinaryFlickerAndroidImageRotationAnimation':'$init'(This, OriginalImage, Image, AngleInfo, TotalAngle, AnimationBehavior),
        init_fields(This),
        (erlang:get({This, '$class'})):init(This, Dx, Dy).

% throws Exception
init(This, Dx, Dy) when is_integer(Dx), is_integer(Dy) ->
        erlang:put({This, dx}, Dx),
        erlang:put({This, dy}, Dy);
init(This, Argument1, Argument2) ->
    'AllBinaryFlickerAndroidImageRotationAnimation':init(This, Argument1, Argument2).

setDx(This, Dx) when is_integer(Dx) ->
        erlang:put({This, dx}, Dx);
setDx(This, Argument1) ->
    'AllBinaryFlickerAndroidImageRotationAnimation':setDx(This, Argument1).

getDx(This) ->
        erlang:get({This, dx}).

setDy(This, Dy) when is_integer(Dy) ->
        erlang:put({This, dy}, Dy);
setDy(This, Argument1) ->
    'AllBinaryFlickerAndroidImageRotationAnimation':setDy(This, Argument1).

getDy(This) ->
        erlang:get({This, dy}).

paintXY(This, Graphics, X, Y) when is_integer(X), is_integer(Y) ->
        'AllBinaryFlickerAndroidImageRotationAnimation':paintXY(This, Graphics, (X + erlang:get({This, dx})), (Y + erlang:get({This, dy})));
paintXY(This, Argument1, Argument2, Argument3) ->
    'AllBinaryFlickerAndroidImageRotationAnimation':paintXY(This, Argument1, Argument2, Argument3).

