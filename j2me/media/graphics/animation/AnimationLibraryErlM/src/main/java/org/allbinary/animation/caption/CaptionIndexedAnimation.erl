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
    allbinary_java:init_field(This, animationInterface, undefined),
    allbinary_java:init_field(This, movieIndexedAnimationInterface, undefined),
    allbinary_java:init_field(This, captionDx, 0),
    allbinary_java:init_field(This, captionDy, 0),
    allbinary_java:init_field(This, dx, 0),
    allbinary_java:init_field(This, dy, 0),
    allbinary_java:init_field(This, time, 0),
    allbinary_java:init_field(This, 'END_EVENT', undefined),
    allbinary_java:init_field(This, timeDelayHelper, undefined),
    allbinary_java:init_field(This, player, undefined),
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
        erlang:put({This, animationInterface}, AnimationInterface),
        erlang:put({This, movieIndexedAnimationInterface}, MovieIndexedAnimationInterface),
        erlang:put({This, captionDx}, CaptionDx),
        erlang:put({This, captionDy}, CaptionDy),
        erlang:put({This, dx}, Dx),
        erlang:put({This, dy}, Dy),
        erlang:put({This, time}, Time),
        erlang:put({This, 'END_EVENT'}, 'AllBinaryEventObject':new(This)),
        TimePerFrame = (erlang:get({This, time}) div (erlang:get({This, '$class'})):getSize(This)),
        erlang:put({This, timeDelayHelper}, 'TimeDelayHelper':new(TimePerFrame)),
        erlang:put({This, player}, Player),
        (fun(Target_N66533) -> (erlang:get({Target_N66533, '$class'})):start(Target_N66533) end)(erlang:get({This, player})).

% throws Exception
nextFrame(This) ->
        case (fun(Target_N66788) -> (erlang:get({Target_N66788, '$class'})):isTime(Target_N66788, erlang:get({'GameTickTimeDelayHelperFactory':getInstance(), startTime})) end)(erlang:get({This, timeDelayHelper})) of
            true ->
            (fun(Target_N66842) -> (erlang:get({Target_N66842, '$class'})):nextFrame(Target_N66842) end)(erlang:get({This, movieIndexedAnimationInterface}));
            false -> ok
        end,
        case (erlang:get({This, '$class'})):isLastFrame(This) of
            true ->
            (fun(Target_N66887) -> (erlang:get({Target_N66887, '$class'})):fireEvent(Target_N66887, erlang:get({This, 'END_EVENT'})) end)('AnimationEventHandler':getInstance());
            false -> ok
        end.

isLastFrame(This) ->
        try
        case ((fun(Target_N66983) -> (erlang:get({Target_N66983, '$class'})):getFrame(Target_N66983) end)(erlang:get({This, movieIndexedAnimationInterface})) =:= ((erlang:get({This, '$class'})):getSize(This) - 1)) of
            true ->
            throw({'$return', true});
            false ->
            throw({'$return', false})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

previousFrame(This) ->
        (fun(Target_N67094) -> (erlang:get({Target_N67094, '$class'})):previousFrame(Target_N67094) end)(erlang:get({This, movieIndexedAnimationInterface})).

setFrame(This, Index) when is_integer(Index) ->
        (fun(Target_N67153) -> (erlang:get({Target_N67153, '$class'})):setFrame(Target_N67153, Index) end)(erlang:get({This, movieIndexedAnimationInterface}));
setFrame(This, Argument1) ->
    'IndexedAnimation':setFrame(This, Argument1).

getFrame(This) ->
        (fun(Target_N67239) -> (erlang:get({Target_N67239, '$class'})):getFrame(Target_N67239) end)(erlang:get({This, movieIndexedAnimationInterface})).

getSize(This) ->
        (fun(Target_N67299) -> (erlang:get({Target_N67299, '$class'})):getSize(Target_N67299) end)(erlang:get({This, movieIndexedAnimationInterface})).

setSequence(This, Sequence) when (is_tuple(Sequence) orelse Sequence =:= undefined) ->
        ok;
setSequence(This, Argument1) ->
    'IndexedAnimation':setSequence(This, Argument1).

getSequence(This) ->
        'PrimitiveIntUtil':getArrayInstance().

paintXY(This, Graphics, X, Y) when is_integer(X), is_integer(Y) ->
        (fun(Target_N67474) -> (erlang:get({Target_N67474, '$class'})):paintXY(Target_N67474, Graphics, (X + erlang:get({This, captionDx})), (Y + erlang:get({This, captionDy}))) end)(erlang:get({This, animationInterface})),
        (fun(Target_N67556) -> (erlang:get({Target_N67556, '$class'})):paintXY(Target_N67556, Graphics, ((X + erlang:get({This, captionDx})) + erlang:get({This, dx})), ((Y + erlang:get({This, captionDy})) + erlang:get({This, dy}))) end)(erlang:get({This, movieIndexedAnimationInterface}));
paintXY(This, Argument1, Argument2, Argument3) ->
    'IndexedAnimation':paintXY(This, Argument1, Argument2, Argument3).

paintThreedXYZ(This, Graphics, X, Y, Z) when is_integer(X), is_integer(Y), is_integer(Z) ->
        (fun(Target_N67773) -> (erlang:get({Target_N67773, '$class'})):paintThreedXYZ(Target_N67773, Graphics, (X + erlang:get({This, captionDx})), (Y + erlang:get({This, captionDy})), Z) end)(erlang:get({This, animationInterface})),
        (fun(Target_N67863) -> (erlang:get({Target_N67863, '$class'})):paintThreedXYZ(Target_N67863, Graphics, ((X + erlang:get({This, captionDx})) + erlang:get({This, dx})), ((Y + erlang:get({This, captionDy})) + erlang:get({This, dy})), Z) end)(erlang:get({This, movieIndexedAnimationInterface}));
paintThreedXYZ(This, Argument1, Argument2, Argument3, Argument4) ->
    'IndexedAnimation':paintThreedXYZ(This, Argument1, Argument2, Argument3, Argument4).

