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
% import org.allbinary.graphics.color.BasicColor
% import org.allbinary.logic.NullUtil
% import org.allbinary.logic.math.PrimitiveIntUtil
% import org.allbinary.math.AngleInfo
% import org.allbinary.util.CircularIndexUtil

-module('VectorBaseRotationAnimation').
-allbinary_package('org.allbinary.animation').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
% implements VectorAnimationInterface
-allbinary_super(['RotationAnimation']).
-allbinary_implements(['VectorAnimationInterface']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('RotationAnimation', Function, Arguments).

init_fields(This) ->
    erlang:put({This, currentPoints}, erlang:get({'NullUtil':getInstance(), 'NULL_INT_ARRAY_ARRAY_ARRAY'})),
    ok.


new(AngleInfo, CurrentPoints, BasicColor, AnimationBehavior) when (is_tuple(CurrentPoints) orelse CurrentPoints =:= undefined) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, AngleInfo, CurrentPoints, BasicColor, AnimationBehavior),
    This.

'$init'(This, AngleInfo, CurrentPoints, BasicColor, AnimationBehavior) when (is_tuple(CurrentPoints) orelse CurrentPoints =:= undefined) ->
        'RotationAnimation':'$init'(This, AngleInfo, 'CircularIndexUtil':createInstance(allbinary_java:divide(360, (fun(Target_N65872) -> (erlang:get({Target_N65872, '$class'})):getAngleIncrement(Target_N65872) end)((erlang:get({AngleInfo, '$class'})):getAngleIncrementInfo(AngleInfo)))), AnimationBehavior),
        init_fields(This),
        (erlang:get({This, '$class'})):setPoints(This, CurrentPoints),
        (erlang:get({This, '$class'})):setBasicColorP(This, BasicColor).

% throws Exception
getAnimationSize(This) ->
        (erlang:get({This, '$class'})):getSize(This).

getFrame(This) ->
        (fun(Target_N66163) -> (erlang:get({Target_N66163, '$class'})):getIndex(Target_N66163) end)(erlang:get({This, circularIndexUtil})).

setFrame(This, Index) when is_integer(Index) ->
        (fun(Target_N66223) -> (erlang:get({Target_N66223, '$class'})):setIndex(Target_N66223, Index) end)(erlang:get({This, circularIndexUtil}));
setFrame(This, Argument1) ->
    'RotationAnimation':setFrame(This, Argument1).

nextFrame(This) ->
        (fun(Target_N66309) -> (erlang:get({Target_N66309, '$class'})):next(Target_N66309) end)(erlang:get({This, circularIndexUtil})).

previousFrame(This) ->
        (fun(Target_N66368) -> (erlang:get({Target_N66368, '$class'})):previous(Target_N66368) end)(erlang:get({This, circularIndexUtil})).

getSize(This) ->
        array:size(erlang:get({This, currentPoints})).

setSequence(This, Sequence) when (is_tuple(Sequence) orelse Sequence =:= undefined) ->
        ok;
setSequence(This, Argument1) ->
    'RotationAnimation':setSequence(This, Argument1).

getSequence(This) ->
        'PrimitiveIntUtil':getArrayInstance().

paintXY(This, Graphics, X, Y) when is_integer(X), is_integer(Y) ->
        (fun(Target_N66609) -> (erlang:get({Target_N66609, '$class'})):setBasicColorP(Target_N66609, Graphics, erlang:get({This, basicColor})) end)(erlang:get({This, basicSetColorUtil})),
        try
            erlang:put({local, ?MODULE, 'N66598', nextPointX}, 0),
            erlang:put({local, ?MODULE, 'N66598', nextPointY}, 0),
            erlang:put({local, ?MODULE, 'N66598', nextPoint}, undefined),
            erlang:put({local, ?MODULE, 'N66598', point}, undefined),
            CurrentPointsFrame = array:get((fun(Target_N66794) -> (erlang:get({Target_N66794, '$class'})):getIndex(Target_N66794) end)(erlang:get({This, circularIndexUtil})), erlang:get({This, currentPoints})),
            Size = array:size(CurrentPointsFrame),
            erlang:put({local, ?MODULE, 'N66598', index}, (Size - 2)),
            (fun Loop() -> case (begin erlang:put({local, ?MODULE, 'N66598', index}, erlang:get({local, ?MODULE, 'N66598', index}) - 1), erlang:get({local, ?MODULE, 'N66598', index}) end >= 0) of true ->
                erlang:put({local, ?MODULE, 'N66598', nextPoint}, array:get(erlang:get({local, ?MODULE, 'N66598', index}), CurrentPointsFrame)),
                erlang:put({local, ?MODULE, 'N66598', point}, array:get((erlang:get({local, ?MODULE, 'N66598', index}) + 1), CurrentPointsFrame)),
                erlang:put({local, ?MODULE, 'N66598', nextPointX}, array:get(0, erlang:get({local, ?MODULE, 'N66598', nextPoint}))),
                erlang:put({local, ?MODULE, 'N66598', nextPointY}, array:get(1, erlang:get({local, ?MODULE, 'N66598', nextPoint}))),
                case (erlang:get({local, ?MODULE, 'N66598', nextPointX}) =/= 1000) of
                    true ->
                    (erlang:get({Graphics, '$class'})):drawLine(Graphics, (array:get(0, erlang:get({local, ?MODULE, 'N66598', point})) + X), (array:get(1, erlang:get({local, ?MODULE, 'N66598', point})) + Y), (erlang:get({local, ?MODULE, 'N66598', nextPointX}) + X), (erlang:get({local, ?MODULE, 'N66598', nextPointY}) + Y));
                    false ->
                    erlang:put({local, ?MODULE, 'N66598', index}, erlang:get({local, ?MODULE, 'N66598', index}) - 1)
                end,
                Loop();
            false -> ok end end)()
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            (fun(Target_N67313) -> (erlang:get({Target_N67313, '$class'})):put(Target_N67313, erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION'}), This, "paintVectors", E) end)(erlang:get({This, logUtil}))
        end;
paintXY(This, Argument1, Argument2, Argument3) ->
    'RotationAnimation':paintXY(This, Argument1, Argument2, Argument3).

getPoints(This, Frame) when is_integer(Frame) ->
        array:get(Frame, erlang:get({This, currentPoints}));
getPoints(This, Argument1) ->
    'RotationAnimation':getPoints(This, Argument1).

setPoints(This, CurrentPoints) when (is_tuple(CurrentPoints) orelse CurrentPoints =:= undefined) ->
        erlang:put({This, currentPoints}, CurrentPoints),
        erlang:put({This, circularIndexUtil}, 'CircularIndexUtil':createInstance(array:size(erlang:get({This, currentPoints}))));
setPoints(This, Argument1) ->
    'RotationAnimation':setPoints(This, Argument1).

getBasicColorP(This) ->
        'RotationAnimation':getBasicColorP(This).

setBasicColorP(This, BasicColor) ->
        'RotationAnimation':setBasicColorP(This, BasicColor).

