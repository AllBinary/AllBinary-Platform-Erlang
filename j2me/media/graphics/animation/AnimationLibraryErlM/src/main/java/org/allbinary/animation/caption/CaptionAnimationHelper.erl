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
% import org.allbinary.animation.AnimationBehavior
% import org.allbinary.animation.NullAnimationFactory
% import org.allbinary.animation.text.TextAnimation
% import org.allbinary.graphics.color.BasicColor
% import org.allbinary.logic.string.StringUtil
% import org.allbinary.time.GameTickTimeDelayHelperFactory
% import org.allbinary.time.TimeDelayHelper

-module('CaptionAnimationHelper').
-allbinary_package('org.allbinary.animation.caption').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['CaptionAnimationHelperBase']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('CaptionAnimationHelperBase', Function, Arguments).

init_fields(This) ->
    erlang:put({This, 'timeHelper_pCaptionAnimationHelper'}, 'TimeDelayHelper':new(620)),
    erlang:put({This, 'textAnimation_pCaptionAnimationHelper'}, 'TextAnimation':new(erlang:get({'StringUtil':getInstance(), 'EMPTY_STRING'}), 'AnimationBehavior':getInstance())),
    allbinary_java:init_field(This, 'captionAnimation_pCaptionAnimationHelper', undefined),
    erlang:put({This, 'animation_pCaptionAnimationHelper'}, (fun(Target_N66025) -> (erlang:get({Target_N66025, '$class'})):getInstance(Target_N66025, 0) end)('NullAnimationFactory':getFactoryInstance())),
    ok.


new(CaptionAnimation, CaptionDx, CaptionDy, Dx, Dy) when is_integer(CaptionDx), is_integer(CaptionDy), is_integer(Dx), is_integer(Dy) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, CaptionAnimation, CaptionDx, CaptionDy, Dx, Dy),
    This.

'$init'(This, CaptionAnimation, CaptionDx, CaptionDy, Dx, Dy) when is_integer(CaptionDx), is_integer(CaptionDy), is_integer(Dx), is_integer(Dy) ->
    'CaptionAnimationHelperBase':'$init'(This),
    init_fields(This),
        erlang:put({This, 'captionAnimation_pCaptionAnimationHelper'}, 'CaptionAnimation':new(CaptionAnimation, erlang:get({This, 'textAnimation_pCaptionAnimationHelper'}), CaptionDx, CaptionDy, Dx, Dy)).

isShowing(This) ->
        try
        case (erlang:get({This, 'animation_pCaptionAnimationHelper'}) =:= erlang:get({This, 'captionAnimation_pCaptionAnimationHelper'})) of
            true ->
            throw({'$return', true});
            false ->
            throw({'$return', false})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

tick(This) ->
        case (fun(Target_N66395) -> (erlang:get({Target_N66395, '$class'})):isTime(Target_N66395, erlang:get({'GameTickTimeDelayHelperFactory':getInstance(), startTime})) end)(erlang:get({This, 'timeHelper_pCaptionAnimationHelper'})) of
            true ->
            erlang:put({This, 'animation_pCaptionAnimationHelper'}, (fun(Target_N66464) -> (erlang:get({Target_N66464, '$class'})):getInstance(Target_N66464, 0) end)('NullAnimationFactory':getFactoryInstance()));
            false -> ok
        end.

update(This, Message, BasicColor) when (is_list(Message) orelse Message =:= undefined) ->
        (fun(Target_N66539) -> (erlang:get({Target_N66539, '$class'})):setBasicColorP(Target_N66539, BasicColor) end)(erlang:get({This, 'textAnimation_pCaptionAnimationHelper'})),
        (fun(Target_N66573) -> (erlang:get({Target_N66573, '$class'})):setText(Target_N66573, Message) end)(erlang:get({This, 'textAnimation_pCaptionAnimationHelper'})),
        erlang:put({This, 'animation_pCaptionAnimationHelper'}, erlang:get({This, 'captionAnimation_pCaptionAnimationHelper'})),
        (fun(Target_N66638) -> (erlang:get({Target_N66638, '$class'})):setStartTimeTNT(Target_N66638) end)(erlang:get({This, 'timeHelper_pCaptionAnimationHelper'}));
update(This, Argument1, Argument2) ->
    'CaptionAnimationHelperBase':update(This, Argument1, Argument2).

paintXY(This, Graphics, X, Y) when is_integer(X), is_integer(Y) ->
        (fun(Target_N66734) -> (erlang:get({Target_N66734, '$class'})):paintXY(Target_N66734, Graphics, X, Y) end)(erlang:get({This, 'animation_pCaptionAnimationHelper'}));
paintXY(This, Argument1, Argument2, Argument3) ->
    'CaptionAnimationHelperBase':paintXY(This, Argument1, Argument2, Argument3).

