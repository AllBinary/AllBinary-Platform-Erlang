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
% import org.allbinary.DisposalUtil
% import org.allbinary.animation.AnimationBehavior
% import org.allbinary.animation.RotationAnimation
% import org.allbinary.graphics.Anchor
% import org.allbinary.logic.math.PrimitiveIntUtil
% import org.allbinary.math.AngleInfo
% import org.allbinary.util.CircularIndexUtil

-module('ImageBaseRotationAnimation').
-allbinary_package('org.allbinary.animation.image').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['RotationAnimation']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('RotationAnimation', Function, Arguments).

init_fields(This) ->
    allbinary_java:init_field(This, image, undefined),
    erlang:put({This, anchor}, erlang:get(allbinary_java:static_key('Anchor', 'TOP_LEFT'))),
    ok.


new(Image, AngleInfo, TotalAngle, AnimationBehavior) when is_integer(TotalAngle) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Image, AngleInfo, TotalAngle, AnimationBehavior),
    This.

'$init'(This, Image, AngleInfo, TotalAngle, AnimationBehavior) when is_integer(TotalAngle) ->
        'RotationAnimation':'$init'(This, AngleInfo, 'CircularIndexUtil':createInstance(allbinary_java:divide(TotalAngle, (fun(Target_N65915) -> (erlang:get({Target_N65915, '$class'})):getAngleIncrement(Target_N65915) end)((erlang:get({AngleInfo, '$class'})):getAngleIncrementInfo(AngleInfo)))), AnimationBehavior),
        init_fields(This),
        erlang:put({This, image}, Image).

% throws Exception
getAnimationSize(This) ->
        (erlang:get({This, '$class'})):getSize(This).

setSequence(This, Sequence) when (is_tuple(Sequence) orelse Sequence =:= undefined) ->
        ok;
setSequence(This, Argument1) ->
    'RotationAnimation':setSequence(This, Argument1).

getSequence(This) ->
        'PrimitiveIntUtil':getArrayInstance().

paintXY(This, Graphics, X, Y) when is_integer(X), is_integer(Y) ->
        (erlang:get({Graphics, '$class'})):drawImage(Graphics, erlang:get({This, image}), X, Y, erlang:get({This, anchor}));
paintXY(This, Argument1, Argument2, Argument3) ->
    'RotationAnimation':paintXY(This, Argument1, Argument2, Argument3).

getImage(This) ->
        erlang:get({This, image}).

getWidth(This) ->
        (fun(Target_N66550) -> (erlang:get({Target_N66550, '$class'})):getWidth(Target_N66550) end)(erlang:get({This, image})).

getHeight(This) ->
        (fun(Target_N66610) -> (erlang:get({Target_N66610, '$class'})):getHeight(Target_N66610) end)(erlang:get({This, image})).

% throws Exception
close(This) ->
        (fun(Target_N66670) -> (erlang:get({Target_N66670, '$class'})):disposeImage(Target_N66670, erlang:get({This, image})) end)('DisposalUtil':getInstance()).

% throws Throwable
finalize(This) ->
        (fun(Target_N66752) -> (erlang:get({Target_N66752, '$class'})):disposeImage(Target_N66752, erlang:get({This, image})) end)('DisposalUtil':getInstance()).

