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
% import org.allbinary.animation.special.SpecialAnimationInterface
% import org.allbinary.graphics.displayable.DisplayInfoSingleton
% import org.allbinary.time.GameTickTimeDelayHelperFactory
% import org.allbinary.time.TimeDelayHelper

-module('ImageArraySpecialAnimation').
-allbinary_package('org.allbinary.animation.image').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
% implements SpecialAnimationInterface
-allbinary_super(['ImageArrayAnimation']).
-allbinary_implements(['SpecialAnimationInterface']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('ImageArrayAnimation', Function, Arguments).

init_fields(This) ->
    erlang:put({This, timeDelayHelper}, 'TimeDelayHelper':new(270)),
    erlang:put({This, loopCount}, 0),
    erlang:put({This, loopCountTotal}, 1),
    ok.


new(ImageArray, AnimationBehavior) when (is_tuple(ImageArray) orelse ImageArray =:= undefined) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, ImageArray, AnimationBehavior),
    This.

'$init'(This, ImageArray, AnimationBehavior) when (is_tuple(ImageArray) orelse ImageArray =:= undefined) ->
        'ImageArrayAnimation':'$init'(This, ImageArray, AnimationBehavior),
        init_fields(This),
        (erlang:get({This, '$class'})):reset(This).

getLoopCount(This) ->
        erlang:get({This, loopCount}).

setLastFrame(This) ->
        (fun(Target_N66055) -> (erlang:get({Target_N66055, '$class'})):setIndex(Target_N66055, ((fun(Target_N66079) -> (erlang:get({Target_N66079, '$class'})):getSize(Target_N66079) end)(erlang:get({This, circularIndexUtil})) - 1)) end)(erlang:get({This, circularIndexUtil})).

reset(This) ->
        (erlang:get({This, '$class'})):setFrame(This, ((erlang:get({This, '$class'})):getSize(This) - 1)),
        erlang:put({This, loopCount}, 0).

nextFrame(This) ->
        case ((erlang:get({This, '$class'})):getFrame(This) > 0) of
            true ->
            case (fun(Target_N66271) -> (erlang:get({Target_N66271, '$class'})):isTime(Target_N66271, erlang:get({'GameTickTimeDelayHelperFactory':getInstance(), startTime})) end)(erlang:get({This, timeDelayHelper})) of
                true ->
                (erlang:get({This, '$class'})):previousFrame(This),
                case ((erlang:get({This, '$class'})):getFrame(This) =:= 0) of
                    true ->
                    erlang:put({This, loopCount}, erlang:get({This, loopCount}) + 1);
                    false -> ok
                end;
                false -> ok
            end;
            false -> ok
        end.

isComplete(This) ->
        try
        case ((erlang:get({This, loopCount}) < erlang:get({This, loopCountTotal})) orelse ((erlang:get({This, '$class'})):getFrame(This) =/= 0)) of
            true ->
            throw({'$return', false});
            false ->
            throw({'$return', true})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

paintXY(This, Graphics, X, Y) when is_integer(X), is_integer(Y) ->
        erlang:put({local, ?MODULE, 'N66583', x}, X),
        erlang:put({local, ?MODULE, 'N66583', y}, Y),
        erlang:put({local, ?MODULE, 'N66583', x}, ((fun(Target_N66610) -> (erlang:get({Target_N66610, '$class'})):getLastHalfWidth(Target_N66610) end)('DisplayInfoSingleton':getInstance()) - (((fun(Target_N66641) -> (erlang:get({Target_N66641, '$class'})):getWidth(Target_N66641) end)((erlang:get({This, '$class'})):getImage(This, (fun(Target_N66660) -> (erlang:get({Target_N66660, '$class'})):getIndex(Target_N66660) end)(erlang:get({This, circularIndexUtil})))) bsr 1)))),
        erlang:put({local, ?MODULE, 'N66583', y}, 5),
        'ImageArrayAnimation':paintXY(This, Graphics, erlang:get({local, ?MODULE, 'N66583', x}), erlang:get({local, ?MODULE, 'N66583', y}));
paintXY(This, Argument1, Argument2, Argument3) ->
    'ImageArrayAnimation':paintXY(This, Argument1, Argument2, Argument3).

