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
% package org.allbinary.animation
% import javax.microedition.lcdui.Graphics
% import javax.microedition.lcdui.NullImage
% import org.allbinary.graphics.color.BasicColor
% import org.allbinary.logic.NullUtil
% import org.allbinary.logic.math.PrimitiveIntUtil
% import org.allbinary.util.CircularIndexUtil

-module('VectorAnimation').
-allbinary_package('org.allbinary.animation').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
% implements VectorAnimationInterface
-allbinary_super(['IndexedAnimation']).
-allbinary_implements(['VectorAnimationInterface']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('IndexedAnimation', Function, Arguments).

init_fields(This) ->
    erlang:put({This, currentPoints}, erlang:get({'NullUtil':getInstance(), 'NULL_INT_ARRAY_ARRAY_ARRAY'})),
    erlang:put({This, circularIndexUtil}, 'CircularIndexUtil':createInstance(0)),
    ok.


createVectorAnimation(CurrentPoints2, BasicColor, AnimationBehavior) when (is_tuple(CurrentPoints2) orelse CurrentPoints2 =:= undefined) ->
        erlang:put({local, ?MODULE, 'N65760', currentPoints}, array:new(1, {default, array:new(array:size(CurrentPoints2), {default, array:new(2, {default, 0})})})),
        Size = array:size(CurrentPoints2),
        lists:foreach(fun(Index) ->
            erlang:put({local, ?MODULE, 'N65760', currentPoints}, array:set(0, array:set(Index, array:set(0, array:get(0, array:get(Index, CurrentPoints2)), array:get(Index, array:get(0, erlang:get({local, ?MODULE, 'N65760', currentPoints})))), array:get(0, erlang:get({local, ?MODULE, 'N65760', currentPoints}))), erlang:get({local, ?MODULE, 'N65760', currentPoints}))),
            erlang:put({local, ?MODULE, 'N65760', currentPoints}, array:set(0, array:set(Index, array:set(1, array:get(1, array:get(Index, CurrentPoints2)), array:get(Index, array:get(0, erlang:get({local, ?MODULE, 'N65760', currentPoints})))), array:get(0, erlang:get({local, ?MODULE, 'N65760', currentPoints}))), erlang:get({local, ?MODULE, 'N65760', currentPoints})))
        end, lists:seq(0, Size - 1)),
        'VectorAnimation':new(erlang:get({local, ?MODULE, 'N65760', currentPoints}), BasicColor, AnimationBehavior);
createVectorAnimation(Argument1, Argument2, Argument3) ->
    'IndexedAnimation':createVectorAnimation(Argument1, Argument2, Argument3).

new(CurrentPoints, BasicColor, AnimationBehavior) when (is_tuple(CurrentPoints) orelse CurrentPoints =:= undefined) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, CurrentPoints, BasicColor, AnimationBehavior),
    This.

'$init'(This, CurrentPoints, BasicColor, AnimationBehavior) when (is_tuple(CurrentPoints) orelse CurrentPoints =:= undefined) ->
        'IndexedAnimation':'$init'(This, AnimationBehavior),
        init_fields(This),
        (erlang:get({This, '$class'})):setPoints(This, CurrentPoints),
        (erlang:get({This, '$class'})):setBasicColorP(This, BasicColor).

setBasicColorP(This, BasicColor) ->
        erlang:put({local, ?MODULE, 'N66563', changed}, false),
        case (((erlang:get({This, '$class'})):getBasicColorP(This) =:= undefined) orelse ((fun(Target_N66628) -> (erlang:get({Target_N66628, '$class'})):intValue(Target_N66628) end)((erlang:get({This, '$class'})):getBasicColorP(This)) =/= (erlang:get({BasicColor, '$class'})):intValue(BasicColor))) of
            true ->
            erlang:put({local, ?MODULE, 'N66563', changed}, true);
            false -> ok
        end,
        'IndexedAnimation':setBasicColorP(This, BasicColor),
        case erlang:get({local, ?MODULE, 'N66563', changed}) of
            true ->
            (erlang:get({This, '$class'})):updateModifiers(This);
            false -> ok
        end.

changeBasicColor(This, BasicColor) ->
        erlang:put({local, ?MODULE, 'N66813', changed}, false),
        case (((erlang:get({This, '$class'})):getChangeBasicColor(This) =:= undefined) orelse ((fun(Target_N66878) -> (erlang:get({Target_N66878, '$class'})):intValue(Target_N66878) end)((erlang:get({This, '$class'})):getChangeBasicColor(This)) =/= (erlang:get({BasicColor, '$class'})):intValue(BasicColor))) of
            true ->
            erlang:put({local, ?MODULE, 'N66813', changed}, true);
            false -> ok
        end,
        'IndexedAnimation':changeBasicColor(This, BasicColor),
        case erlang:get({local, ?MODULE, 'N66813', changed}) of
            true ->
            (erlang:get({This, '$class'})):updateModifiers(This);
            false -> ok
        end.

setAlpha(This, Alpha) when is_integer(Alpha) ->
        erlang:put({local, ?MODULE, 'N67067', changed}, false),
        case (erlang:get({This, alphaP}) =/= Alpha) of
            true ->
            erlang:put({local, ?MODULE, 'N67067', changed}, true);
            false -> ok
        end,
        'IndexedAnimation':setAlpha(This, Alpha),
        case erlang:get({local, ?MODULE, 'N67067', changed}) of
            true ->
            (erlang:get({This, '$class'})):updateModifiers(This);
            false -> ok
        end;
setAlpha(This, Argument1) ->
    'IndexedAnimation':setAlpha(This, Argument1).

setScale(This, ScaleX, ScaleY) when is_number(ScaleX), is_number(ScaleY) ->
        ok;
setScale(This, Argument1, Argument2) ->
    'IndexedAnimation':setScale(This, Argument1, Argument2).

setMaxScale(This, MaxScaleX, MaxScaleY) when is_number(MaxScaleX), is_number(MaxScaleY) ->
        ok;
setMaxScale(This, Argument1, Argument2) ->
    'IndexedAnimation':setMaxScale(This, Argument1, Argument2).

updateModifiers(This) ->
        ok.

% throws Exception
getAnimationSize(This) ->
        (erlang:get({This, '$class'})):getSize(This).

getSize(This) ->
        array:size(erlang:get({This, currentPoints})).

setSequence(This, Sequence) when (is_tuple(Sequence) orelse Sequence =:= undefined) ->
        ok;
setSequence(This, Argument1) ->
    'IndexedAnimation':setSequence(This, Argument1).

getSequence(This) ->
        'PrimitiveIntUtil':getArrayInstance().

nextFrame(This) ->
        (fun(Target_N67700) -> (erlang:get({Target_N67700, '$class'})):next(Target_N67700) end)(erlang:get({This, circularIndexUtil})).

previousFrame(This) ->
        (fun(Target_N67759) -> (erlang:get({Target_N67759, '$class'})):previous(Target_N67759) end)(erlang:get({This, circularIndexUtil})).

paintVectors(This, Graphics, X, Y) when is_integer(X), is_integer(Y) ->
        try
            erlang:put({local, ?MODULE, 'N67807', nextPointX}, 0),
            erlang:put({local, ?MODULE, 'N67807', nextPointY}, 0),
            erlang:put({local, ?MODULE, 'N67807', nextPoint}, undefined),
            erlang:put({local, ?MODULE, 'N67807', point}, undefined),
            CurrentPointsFrame = array:get((fun(Target_N67958) -> (erlang:get({Target_N67958, '$class'})):getIndex(Target_N67958) end)(erlang:get({This, circularIndexUtil})), erlang:get({This, currentPoints})),
            Size = array:size(CurrentPointsFrame),
            erlang:put({local, ?MODULE, 'N67807', index}, (Size - 2)),
            (fun Loop() -> case (begin erlang:put({local, ?MODULE, 'N67807', index}, erlang:get({local, ?MODULE, 'N67807', index}) - 1), erlang:get({local, ?MODULE, 'N67807', index}) end >= 0) of true ->
                erlang:put({local, ?MODULE, 'N67807', nextPoint}, array:get(erlang:get({local, ?MODULE, 'N67807', index}), CurrentPointsFrame)),
                erlang:put({local, ?MODULE, 'N67807', point}, array:get((erlang:get({local, ?MODULE, 'N67807', index}) + 1), CurrentPointsFrame)),
                erlang:put({local, ?MODULE, 'N67807', nextPointX}, array:get(0, erlang:get({local, ?MODULE, 'N67807', nextPoint}))),
                erlang:put({local, ?MODULE, 'N67807', nextPointY}, array:get(1, erlang:get({local, ?MODULE, 'N67807', nextPoint}))),
                case (erlang:get({local, ?MODULE, 'N67807', nextPointX}) =/= 1000) of
                    true ->
                    (erlang:get({Graphics, '$class'})):drawLine(Graphics, (array:get(0, erlang:get({local, ?MODULE, 'N67807', point})) + X), (array:get(1, erlang:get({local, ?MODULE, 'N67807', point})) + Y), (erlang:get({local, ?MODULE, 'N67807', nextPointX}) + X), (erlang:get({local, ?MODULE, 'N67807', nextPointY}) + Y));
                    false ->
                    erlang:put({local, ?MODULE, 'N67807', index}, erlang:get({local, ?MODULE, 'N67807', index}) - 1)
                end,
                Loop();
            false -> ok end end)()
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            (fun(Target_N68473) -> (erlang:get({Target_N68473, '$class'})):put(Target_N68473, erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION'}), This, "paintVectors", E) end)(erlang:get({This, logUtil}))
        end;
paintVectors(This, Argument1, Argument2, Argument3) ->
    'IndexedAnimation':paintVectors(This, Argument1, Argument2, Argument3).

paintXY(This, Graphics, X, Y) when is_integer(X), is_integer(Y) ->
        (fun(Target_N68647) -> (erlang:get({Target_N68647, '$class'})):setBasicColorP(Target_N68647, Graphics, erlang:get({This, basicColor})) end)(erlang:get({This, basicSetColorUtil})),
        (erlang:get({This, '$class'})):paintVectors(This, Graphics, X, Y);
paintXY(This, Argument1, Argument2, Argument3) ->
    'IndexedAnimation':paintXY(This, Argument1, Argument2, Argument3).

getFrame(This) ->
        (fun(Target_N68816) -> (erlang:get({Target_N68816, '$class'})):getIndex(Target_N68816) end)(erlang:get({This, circularIndexUtil})).

setFrame(This, Index) when is_integer(Index) ->
        (fun(Target_N68876) -> (erlang:get({Target_N68876, '$class'})):setIndex(Target_N68876, Index) end)(erlang:get({This, circularIndexUtil}));
setFrame(This, Argument1) ->
    'IndexedAnimation':setFrame(This, Argument1).

getPoints(This, Frame) when is_integer(Frame) ->
        array:get(Frame, erlang:get({This, currentPoints}));
getPoints(This, Argument1) ->
    'IndexedAnimation':getPoints(This, Argument1).

setPoints(This, CurrentPoints) when (is_tuple(CurrentPoints) orelse CurrentPoints =:= undefined) ->
        erlang:put({This, currentPoints}, CurrentPoints),
        erlang:put({This, circularIndexUtil}, 'CircularIndexUtil':createInstance(array:size(CurrentPoints)));
setPoints(This, Argument1) ->
    'IndexedAnimation':setPoints(This, Argument1).

getBasicColorP(This) ->
        'IndexedAnimation':getBasicColorP(This).

