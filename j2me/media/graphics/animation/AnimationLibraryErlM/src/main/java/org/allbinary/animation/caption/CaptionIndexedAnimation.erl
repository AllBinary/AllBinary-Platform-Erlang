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
% import javax.microedition.media.Player
% import org.allbinary.animation.Animation
% import org.allbinary.animation.AnimationBehavior
% import org.allbinary.animation.AnimationEventHandler
% import org.allbinary.animation.IndexedAnimation
% import org.allbinary.logic.math.PrimitiveIntUtil
% import org.allbinary.logic.util.event.AllBinaryEventObject
% import org.allbinary.time.GameTickTimeDelayHelperFactory
% import org.allbinary.time.TimeDelayHelper

-module('CaptionIndexedAnimation').
-allbinary_package('org.allbinary.animation.caption').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['IndexedAnimation']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('IndexedAnimation', Function, Arguments).

init_fields(This) ->
    allbinary_java:init_field(This, 'animationInterface_pCaptionIndexedAnimation', undefined),
    allbinary_java:init_field(This, 'movieIndexedAnimationInterface_pCaptionIndexedAnimation', undefined),
    allbinary_java:init_field(This, 'captionDx_pCaptionIndexedAnimation', 0),
    allbinary_java:init_field(This, 'captionDy_pCaptionIndexedAnimation', 0),
    allbinary_java:init_field(This, 'dx_pCaptionIndexedAnimation', 0),
    allbinary_java:init_field(This, 'dy_pCaptionIndexedAnimation', 0),
    allbinary_java:init_field(This, 'time_pCaptionIndexedAnimation', 0),
    allbinary_java:init_field(This, 'END_EVENT_pCaptionIndexedAnimation', undefined),
    allbinary_java:init_field(This, 'timeDelayHelper_pCaptionIndexedAnimation', undefined),
    allbinary_java:init_field(This, 'player_pCaptionIndexedAnimation', undefined),
    ok.


new(AnimationInterface, MovieIndexedAnimationInterface, Player, CaptionDx, CaptionDy, Dx, Dy, Time, AnimationBehavior) when is_integer(CaptionDx), is_integer(CaptionDy), is_integer(Dx), is_integer(Dy), is_integer(Time) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, AnimationInterface, MovieIndexedAnimationInterface, Player, CaptionDx, CaptionDy, Dx, Dy, Time, AnimationBehavior),
    This.

'$init'(This, AnimationInterface, MovieIndexedAnimationInterface, Player, CaptionDx, CaptionDy, Dx, Dy, Time, AnimationBehavior) when is_integer(CaptionDx), is_integer(CaptionDy), is_integer(Dx), is_integer(Dy), is_integer(Time) ->
        'IndexedAnimation':'$init'(This, AnimationBehavior),
        init_fields(This),
        erlang:put({This, 'animationInterface_pCaptionIndexedAnimation'}, AnimationInterface),
        erlang:put({This, 'movieIndexedAnimationInterface_pCaptionIndexedAnimation'}, MovieIndexedAnimationInterface),
        erlang:put({This, 'captionDx_pCaptionIndexedAnimation'}, CaptionDx),
        erlang:put({This, 'captionDy_pCaptionIndexedAnimation'}, CaptionDy),
        erlang:put({This, 'dx_pCaptionIndexedAnimation'}, Dx),
        erlang:put({This, 'dy_pCaptionIndexedAnimation'}, Dy),
        erlang:put({This, 'time_pCaptionIndexedAnimation'}, Time),
        erlang:put({This, 'END_EVENT_pCaptionIndexedAnimation'}, 'AllBinaryEventObject':new(This)),
        TimePerFrame = (erlang:get({This, 'time_pCaptionIndexedAnimation'}) div (erlang:get({This, '$class'})):getSize(This)),
        erlang:put({This, 'timeDelayHelper_pCaptionIndexedAnimation'}, 'TimeDelayHelper':new(TimePerFrame)),
        erlang:put({This, 'player_pCaptionIndexedAnimation'}, Player),
        (fun(Target_N66533) -> (erlang:get({Target_N66533, '$class'})):start(Target_N66533) end)(erlang:get({This, 'player_pCaptionIndexedAnimation'})).

% throws Exception
nextFrame(This) ->
        case (fun(Target_N66788) -> (erlang:get({Target_N66788, '$class'})):isTime(Target_N66788, erlang:get({'GameTickTimeDelayHelperFactory':getInstance(), startTime})) end)(erlang:get({This, 'timeDelayHelper_pCaptionIndexedAnimation'})) of
            true ->
            (fun(Target_N66842) -> (erlang:get({Target_N66842, '$class'})):nextFrame(Target_N66842) end)(erlang:get({This, 'movieIndexedAnimationInterface_pCaptionIndexedAnimation'}));
            false -> ok
        end,
        case (erlang:get({This, '$class'})):isLastFrame(This) of
            true ->
            (fun(Target_N66887) -> (erlang:get({Target_N66887, '$class'})):fireEvent(Target_N66887, erlang:get({This, 'END_EVENT_pCaptionIndexedAnimation'})) end)('AnimationEventHandler':getInstance());
            false -> ok
        end.

isLastFrame(This) ->
        try
        case ((fun(Target_N66983) -> (erlang:get({Target_N66983, '$class'})):getFrame(Target_N66983) end)(erlang:get({This, 'movieIndexedAnimationInterface_pCaptionIndexedAnimation'})) =:= ((erlang:get({This, '$class'})):getSize(This) - 1)) of
            true ->
            throw({'$return', true});
            false ->
            throw({'$return', false})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

previousFrame(This) ->
        (fun(Target_N67094) -> (erlang:get({Target_N67094, '$class'})):previousFrame(Target_N67094) end)(erlang:get({This, 'movieIndexedAnimationInterface_pCaptionIndexedAnimation'})).

setFrame(This, Index) when is_integer(Index) ->
        (fun(Target_N67153) -> (erlang:get({Target_N67153, '$class'})):setFrame(Target_N67153, Index) end)(erlang:get({This, 'movieIndexedAnimationInterface_pCaptionIndexedAnimation'}));
setFrame(This, Argument1) ->
    'IndexedAnimation':setFrame(This, Argument1).

getFrame(This) ->
        (fun(Target_N67239) -> (erlang:get({Target_N67239, '$class'})):getFrame(Target_N67239) end)(erlang:get({This, 'movieIndexedAnimationInterface_pCaptionIndexedAnimation'})).

getSize(This) ->
        (fun(Target_N67299) -> (erlang:get({Target_N67299, '$class'})):getSize(Target_N67299) end)(erlang:get({This, 'movieIndexedAnimationInterface_pCaptionIndexedAnimation'})).

setSequence(This, Sequence) when (is_tuple(Sequence) orelse Sequence =:= undefined) ->
        ok;
setSequence(This, Argument1) ->
    'IndexedAnimation':setSequence(This, Argument1).

getSequence(This) ->
        'PrimitiveIntUtil':getArrayInstance().

paintXY(This, Graphics, X, Y) when is_integer(X), is_integer(Y) ->
        (fun(Target_N67474) -> (erlang:get({Target_N67474, '$class'})):paintXY(Target_N67474, Graphics, (X + erlang:get({This, 'captionDx_pCaptionIndexedAnimation'})), (Y + erlang:get({This, 'captionDy_pCaptionIndexedAnimation'}))) end)(erlang:get({This, 'animationInterface_pCaptionIndexedAnimation'})),
        (fun(Target_N67556) -> (erlang:get({Target_N67556, '$class'})):paintXY(Target_N67556, Graphics, ((X + erlang:get({This, 'captionDx_pCaptionIndexedAnimation'})) + erlang:get({This, 'dx_pCaptionIndexedAnimation'})), ((Y + erlang:get({This, 'captionDy_pCaptionIndexedAnimation'})) + erlang:get({This, 'dy_pCaptionIndexedAnimation'}))) end)(erlang:get({This, 'movieIndexedAnimationInterface_pCaptionIndexedAnimation'}));
paintXY(This, Argument1, Argument2, Argument3) ->
    'IndexedAnimation':paintXY(This, Argument1, Argument2, Argument3).

paintThreedXYZ(This, Graphics, X, Y, Z) when is_integer(X), is_integer(Y), is_integer(Z) ->
        (fun(Target_N67773) -> (erlang:get({Target_N67773, '$class'})):paintThreedXYZ(Target_N67773, Graphics, (X + erlang:get({This, 'captionDx_pCaptionIndexedAnimation'})), (Y + erlang:get({This, 'captionDy_pCaptionIndexedAnimation'})), Z) end)(erlang:get({This, 'animationInterface_pCaptionIndexedAnimation'})),
        (fun(Target_N67863) -> (erlang:get({Target_N67863, '$class'})):paintThreedXYZ(Target_N67863, Graphics, ((X + erlang:get({This, 'captionDx_pCaptionIndexedAnimation'})) + erlang:get({This, 'dx_pCaptionIndexedAnimation'})), ((Y + erlang:get({This, 'captionDy_pCaptionIndexedAnimation'})) + erlang:get({This, 'dy_pCaptionIndexedAnimation'})), Z) end)(erlang:get({This, 'movieIndexedAnimationInterface_pCaptionIndexedAnimation'}));
paintThreedXYZ(This, Argument1, Argument2, Argument3, Argument4) ->
    'IndexedAnimation':paintThreedXYZ(This, Argument1, Argument2, Argument3, Argument4).

