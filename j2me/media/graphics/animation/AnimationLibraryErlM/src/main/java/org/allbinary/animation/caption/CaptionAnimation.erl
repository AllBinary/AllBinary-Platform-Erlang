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
% package org.allbinary.animation.caption
% import javax.microedition.lcdui.Graphics
% import org.allbinary.animation.Animation

-module('CaptionAnimation').
-allbinary_package('org.allbinary.animation.caption').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['Animation']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('Animation', Function, Arguments).

init_fields(This) ->
    allbinary_java:init_field(This, animationInterface, undefined),
    allbinary_java:init_field(This, overlayAnimationInterface, undefined),
    allbinary_java:init_field(This, captionDx, 0),
    allbinary_java:init_field(This, captionDy, 0),
    allbinary_java:init_field(This, dx, 0),
    allbinary_java:init_field(This, dy, 0),
    ok.


new(AnimationInterface, OverlayAnimationInterface, CaptionDx, CaptionDy, Dx, Dy) when is_integer(CaptionDx), is_integer(CaptionDy), is_integer(Dx), is_integer(Dy) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, AnimationInterface, OverlayAnimationInterface, CaptionDx, CaptionDy, Dx, Dy),
    This.

'$init'(This, AnimationInterface, OverlayAnimationInterface, CaptionDx, CaptionDy, Dx, Dy) when is_integer(CaptionDx), is_integer(CaptionDy), is_integer(Dx), is_integer(Dy) ->
    'Animation':'$init'(This),
    init_fields(This),
        erlang:put({This, animationInterface}, AnimationInterface),
        erlang:put({This, overlayAnimationInterface}, OverlayAnimationInterface),
        erlang:put({This, captionDx}, CaptionDx),
        erlang:put({This, captionDy}, CaptionDy),
        erlang:put({This, dx}, Dx),
        erlang:put({This, dy}, Dy).

% throws Exception
nextFrame(This) ->
        ok.

paintXY(This, Graphics, X, Y) when is_integer(X), is_integer(Y) ->
        (fun(Target_N66211) -> (erlang:get({Target_N66211, '$class'})):paintXY(Target_N66211, Graphics, (X + erlang:get({This, captionDx})), (Y + erlang:get({This, captionDy}))) end)(erlang:get({This, animationInterface})),
        (fun(Target_N66293) -> (erlang:get({Target_N66293, '$class'})):paintXY(Target_N66293, Graphics, ((X + erlang:get({This, captionDx})) + erlang:get({This, dx})), ((Y + erlang:get({This, captionDy})) + erlang:get({This, dy}))) end)(erlang:get({This, overlayAnimationInterface}));
paintXY(This, Argument1, Argument2, Argument3) ->
    'Animation':paintXY(This, Argument1, Argument2, Argument3).

paintThreedXYZ(This, Graphics, X, Y, Z) when is_integer(X), is_integer(Y), is_integer(Z) ->
        (fun(Target_N66510) -> (erlang:get({Target_N66510, '$class'})):paintThreedXYZ(Target_N66510, Graphics, (X + erlang:get({This, captionDx})), (Y + erlang:get({This, captionDy})), Z) end)(erlang:get({This, animationInterface})),
        (fun(Target_N66600) -> (erlang:get({Target_N66600, '$class'})):paintThreedXYZ(Target_N66600, Graphics, ((X + erlang:get({This, captionDx})) + erlang:get({This, dx})), ((Y + erlang:get({This, captionDy})) + erlang:get({This, dy})), Z) end)(erlang:get({This, overlayAnimationInterface}));
paintThreedXYZ(This, Argument1, Argument2, Argument3, Argument4) ->
    'Animation':paintThreedXYZ(This, Argument1, Argument2, Argument3, Argument4).

