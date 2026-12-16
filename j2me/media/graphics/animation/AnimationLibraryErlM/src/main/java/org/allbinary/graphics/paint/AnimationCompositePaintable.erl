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
% package org.allbinary.graphics.paint
% import javax.microedition.lcdui.Graphics
% import org.allbinary.animation.Animation

-module('AnimationCompositePaintable').
-allbinary_package('org.allbinary.graphics.paint').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['InitUpdatePaintable']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('InitUpdatePaintable', Function, Arguments).

init_fields(This) ->
    allbinary_java:init_field(This, 'animationInterface_pAnimationCompositePaintable', undefined),
    ok.


new(AnimationInterface) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, AnimationInterface),
    This.

'$init'(This, AnimationInterface) ->
    'InitUpdatePaintable':'$init'(This),
    init_fields(This),
        erlang:put({This, 'animationInterface_pAnimationCompositePaintable'}, AnimationInterface).

paint(This, Graphics) ->
        (fun(Target_N65763) -> (erlang:get({Target_N65763, '$class'})):paintXY(Target_N65763, Graphics, 0, 0) end)(erlang:get({This, 'animationInterface_pAnimationCompositePaintable'})).

paintThreed(This, Graphics) ->
        (fun(Target_N65861) -> (erlang:get({Target_N65861, '$class'})):paintThreedXYZ(Target_N65861, Graphics, 0, 0, 0) end)(erlang:get({This, 'animationInterface_pAnimationCompositePaintable'})).

