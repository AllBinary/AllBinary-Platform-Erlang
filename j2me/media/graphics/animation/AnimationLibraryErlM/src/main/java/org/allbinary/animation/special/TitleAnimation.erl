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
% package org.allbinary.animation.special
% import javax.microedition.lcdui.Graphics
% import org.allbinary.animation.AnimationBehavior
% import org.allbinary.animation.IndexedAnimation
% import org.allbinary.animation.IndexedAnimationBehavior
% import org.allbinary.graphics.color.BasicColor
% import org.allbinary.graphics.color.BasicColorFactory
% import org.allbinary.graphics.displayable.DisplayInfoSingleton
% import org.allbinary.logic.ABSystemWrapper
% import org.allbinary.logic.math.PrimitiveIntUtil

-module('TitleAnimation').
-allbinary_package('org.allbinary.animation.special').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['SpecialAnimation']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('SpecialAnimation', Function, Arguments).

init_fields(This) ->
    erlang:put({This, systemWrapper}, 'ABSystemWrapper':getInstance()),
    allbinary_java:init_field(This, deltaX, 0.0),
    allbinary_java:init_field(This, deltaY, 0.0),
    allbinary_java:init_field(This, deltaZ, 0.0),
    allbinary_java:init_field(This, basicColorArray, undefined),
    allbinary_java:init_field(This, dxArray, undefined),
    allbinary_java:init_field(This, dyArray, undefined),
    allbinary_java:init_field(This, widthP, 0),
    allbinary_java:init_field(This, animationInterfaceArray, undefined),
    allbinary_java:init_field(This, sizeP, 0),
    allbinary_java:init_field(This, y, 0),
    allbinary_java:init_field(This, 'lastFrameStartTime_pTitleAnimation', 0),
    erlang:put({This, 'displayInfoSingleton_pTitleAnimation'}, 'DisplayInfoSingleton':getInstance()),
    erlang:put({This, 'CLEAR_COLOR'}, erlang:get({'BasicColorFactory':getInstance(), 'CLEAR_COLOR'})),
    ok.


createAnimation(AnimationInterfaceArray, BasicColorArray, DxArray, DyArray, Y, Width) when (is_tuple(AnimationInterfaceArray) orelse AnimationInterfaceArray =:= undefined), (is_tuple(BasicColorArray) orelse BasicColorArray =:= undefined), (is_tuple(DxArray) orelse DxArray =:= undefined), (is_tuple(DyArray) orelse DyArray =:= undefined), is_integer(Y), is_integer(Width) ->
        'TitleAnimation':new(AnimationInterfaceArray, BasicColorArray, DxArray, DyArray, Y, Width, 'IndexedAnimationBehavior':new(1, 250));
createAnimation(Argument1, Argument2, Argument3, Argument4, Argument5, Argument6) ->
    'SpecialAnimation':createAnimation(Argument1, Argument2, Argument3, Argument4, Argument5, Argument6).

new(AnimationInterfaceArray, BasicColorArray, DxArray, DyArray, Y, Width, AnimationBehavior) when (is_tuple(AnimationInterfaceArray) orelse AnimationInterfaceArray =:= undefined), (is_tuple(BasicColorArray) orelse BasicColorArray =:= undefined), (is_tuple(DxArray) orelse DxArray =:= undefined), (is_tuple(DyArray) orelse DyArray =:= undefined), is_integer(Y), is_integer(Width) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, AnimationInterfaceArray, BasicColorArray, DxArray, DyArray, Y, Width, AnimationBehavior),
    This.

'$init'(This, AnimationInterfaceArray, BasicColorArray, DxArray, DyArray, Y, Width, AnimationBehavior) when (is_tuple(AnimationInterfaceArray) orelse AnimationInterfaceArray =:= undefined), (is_tuple(BasicColorArray) orelse BasicColorArray =:= undefined), (is_tuple(DxArray) orelse DxArray =:= undefined), (is_tuple(DyArray) orelse DyArray =:= undefined), is_integer(Y), is_integer(Width) ->
        'SpecialAnimation':'$init'(This, AnimationBehavior),
        init_fields(This),
        erlang:put({This, 'lastFrameStartTime_pTitleAnimation'}, (fun(Target_N66606) -> (erlang:get({Target_N66606, '$class'})):currentTimeMillis(Target_N66606) end)(erlang:get({This, systemWrapper}))),
        erlang:put({This, animationInterfaceArray}, AnimationInterfaceArray),
        erlang:put({This, sizeP}, array:size(erlang:get({This, animationInterfaceArray}))),
        erlang:put({This, basicColorArray}, BasicColorArray),
        erlang:put({This, dxArray}, DxArray),
        erlang:put({This, dyArray}, DyArray),
        erlang:put({This, y}, Y),
        erlang:put({This, widthP}, Width),
        (erlang:get({This, '$class'})):reset(This).

nextFrame(This) ->
        CurrentTime = (fun(Target_N67064) -> (erlang:get({Target_N67064, '$class'})):currentTimeMillis(Target_N67064) end)(erlang:get({This, systemWrapper})),
        TotalTimeElapsed = (CurrentTime - erlang:get({This, 'lastFrameStartTime_pTitleAnimation'})),
        IndexedAnimationBehavior = (erlang:get({This, '$class'})):getAnimationBehavior(This),
        case (TotalTimeElapsed > erlang:get({IndexedAnimationBehavior, frameDelayTime})) of
            true ->
            (erlang:get({This, '$class'})):previousFrame(This),
            erlang:put({This, 'lastFrameStartTime_pTitleAnimation'}, CurrentTime);
            false -> ok
        end,
        case ((fun(Target_N67300) -> (erlang:get({Target_N67300, '$class'})):getFrame(Target_N67300) end)(array:get(0, erlang:get({This, animationInterfaceArray}))) =:= 0) of
            true ->
            erlang:put({IndexedAnimationBehavior, loopIndex}, erlang:get({IndexedAnimationBehavior, loopIndex}) + 1);
            false -> ok
        end.

isComplete(This) ->
        try
        IndexedAnimationBehavior = (erlang:get({This, '$class'})):getAnimationBehavior(This),
        case (((erlang:get({IndexedAnimationBehavior, loopTotal}) =:= (-1)) orelse (erlang:get({IndexedAnimationBehavior, loopIndex}) < erlang:get({IndexedAnimationBehavior, loopTotal}))) orelse ((erlang:get({This, '$class'})):getFrame(This) =/= 0)) of
            true ->
            throw({'$return', false});
            false ->
            throw({'$return', true})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

setSequence(This, Sequence) when (is_tuple(Sequence) orelse Sequence =:= undefined) ->
        ok;
setSequence(This, Argument1) ->
    'SpecialAnimation':setSequence(This, Argument1).

getSequence(This) ->
        'PrimitiveIntUtil':getArrayInstance().

getSize(This) ->
        (fun(Target_N67751) -> (erlang:get({Target_N67751, '$class'})):getSize(Target_N67751) end)(array:get(0, erlang:get({This, animationInterfaceArray}))).

getFrame(This) ->
        (fun(Target_N67819) -> (erlang:get({Target_N67819, '$class'})):getFrame(Target_N67819) end)(array:get(0, erlang:get({This, animationInterfaceArray}))).

setFrame(This, Frame) when is_integer(Frame) ->
        lists:foreach(fun(Index) ->
            (fun(Target_N67895) -> (erlang:get({Target_N67895, '$class'})):setFrame(Target_N67895, Frame) end)(array:get(Index, erlang:get({This, animationInterfaceArray})))
        end, allbinary_java:seq(0, erlang:get({This, sizeP}) - 1));
setFrame(This, Argument1) ->
    'SpecialAnimation':setFrame(This, Argument1).

setLastFrame(This) ->
        (erlang:get({This, '$class'})):setFrame(This, ((erlang:get({This, '$class'})):getSize(This) - 1)).

reset(This) ->
        (erlang:get({This, '$class'})):setLastFrame(This),
        IndexedAnimationBehavior = ((erlang:get({This, '$class'})):getAnimationBehavior(This)),
        (erlang:get({IndexedAnimationBehavior, '$class'})):reset(IndexedAnimationBehavior).

previousFrame(This) ->
        lists:foreach(fun(Index) ->
            (fun(Target_N68287) -> (erlang:get({Target_N68287, '$class'})):previousFrame(Target_N68287) end)(array:get(Index, erlang:get({This, animationInterfaceArray})))
        end, allbinary_java:seq(0, erlang:get({This, sizeP}) - 1)).

paintFrameXY(This, Graphics, Frame, X, Y) when is_integer(Frame), is_integer(X), is_integer(Y) ->
        (erlang:get({This, '$class'})):setFrame(This, Frame),
        (erlang:get({This, '$class'})):paintXY(This, Graphics, X, Y);
paintFrameXY(This, Argument1, Argument2, Argument3, Argument4) ->
    'SpecialAnimation':paintFrameXY(This, Argument1, Argument2, Argument3, Argument4).

paintXY(This, Graphics, Ax, Ay) when is_integer(Ax), is_integer(Ay) ->
        erlang:put({local, ?MODULE, 'N68662', x}, 0),
        case (erlang:get({This, widthP}) =/= 'Integer':'MIN_VALUE'()) of
            true ->
            erlang:put({local, ?MODULE, 'N68662', x}, (allbinary_java:divide((((fun(Target_N68766) -> (erlang:get({Target_N68766, '$class'})):getLastWidth(Target_N68766) end)(erlang:get({This, 'displayInfoSingleton_pTitleAnimation'})) - erlang:get({This, widthP}))), 2)));
            false -> ok
        end,
        erlang:put({local, ?MODULE, 'N68662', deltaX}, 0),
        erlang:put({local, ?MODULE, 'N68662', deltaY}, 0),
        lists:foreach(fun(Index) ->
            erlang:put({local, ?MODULE, 'N68662', deltaX}, (array:get(Index, erlang:get({This, dxArray})) + erlang:get({local, ?MODULE, 'N68662', x}))),
            erlang:put({local, ?MODULE, 'N68662', deltaY}, (array:get(Index, erlang:get({This, dyArray})) + erlang:get({This, y}))),
            case (array:get(Index, erlang:get({This, basicColorArray})) =/= erlang:get({This, 'CLEAR_COLOR'})) of
                true ->
                (fun(Target_N69026) -> (erlang:get({Target_N69026, '$class'})):setBasicColorP(Target_N69026, Graphics, array:get(Index, erlang:get({This, basicColorArray}))) end)(erlang:get({This, basicSetColorUtil}));
                false -> ok
            end,
            (fun(Target_N69086) -> (erlang:get({Target_N69086, '$class'})):paintXY(Target_N69086, Graphics, erlang:get({local, ?MODULE, 'N68662', deltaX}), erlang:get({local, ?MODULE, 'N68662', deltaY})) end)(array:get(Index, erlang:get({This, animationInterfaceArray})))
        end, allbinary_java:seq(0, erlang:get({This, sizeP}) - 1));
paintXY(This, Argument1, Argument2, Argument3) ->
    'SpecialAnimation':paintXY(This, Argument1, Argument2, Argument3).

