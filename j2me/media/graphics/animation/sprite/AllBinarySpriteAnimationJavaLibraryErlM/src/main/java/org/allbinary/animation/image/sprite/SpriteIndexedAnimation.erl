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
% package org.allbinary.animation.image.sprite
% import javax.microedition.lcdui.Graphics
% import javax.microedition.lcdui.Image
% import javax.microedition.lcdui.game.Sprite
% import org.allbinary.animation.AnimationBehavior
% import org.allbinary.animation.IndexedAnimation
% import org.allbinary.graphics.color.BasicColor
% import org.allbinary.graphics.color.BasicColorFactory
% import org.allbinary.graphics.color.ColorCompositeInterface
% import org.allbinary.logic.math.PrimitiveIntUtil
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.string.CommonLabels

-module('SpriteIndexedAnimation').
-allbinary_package('org.allbinary.animation.image.sprite').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
% implements ColorCompositeInterface
-allbinary_super(['IndexedAnimation']).
-allbinary_implements(['ColorCompositeInterface']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('IndexedAnimation', Function, Arguments).

init_fields(This) ->
    allbinary_java:init_field(This, sprite, undefined),
    allbinary_java:init_field(This, image, undefined),
    allbinary_java:init_field(This, basicColorArray, undefined),
    ok.


new(Sprite, Image, BasicColorArray, AnimationBehavior) when (is_tuple(BasicColorArray) orelse BasicColorArray =:= undefined) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Sprite, Image, BasicColorArray, AnimationBehavior),
    This.

'$init'(This, Sprite, Image, BasicColorArray, AnimationBehavior) when (is_tuple(BasicColorArray) orelse BasicColorArray =:= undefined) ->
        'IndexedAnimation':'$init'(This, AnimationBehavior),
        init_fields(This),
        erlang:put({This, sprite}, Sprite),
        erlang:put({This, image}, Image),
        erlang:put({This, basicColorArray}, BasicColorArray),
        case ((array:size(erlang:get({This, basicColorArray})) =/= 0) andalso ((erlang:get({This, '$class'})):getSize(This) =/= array:size(erlang:get({This, basicColorArray})))) of
            true ->
            erlang:error({'Exception', (fun(Target_N66230) -> (erlang:get({Target_N66230, '$class'})):toString(Target_N66230) end)((fun(Target_N66237) -> (erlang:get({Target_N66237, '$class'})):appendint(Target_N66237, array:size(erlang:get({This, basicColorArray}))) end)((fun(Target_N66244) -> (erlang:get({Target_N66244, '$class'})):append(Target_N66244, "!=") end)((fun(Target_N66251) -> (erlang:get({Target_N66251, '$class'})):appendint(Target_N66251, (erlang:get({This, '$class'})):getSize(This)) end)((fun(Target_N66258) -> (erlang:get({Target_N66258, '$class'})):append(Target_N66258, erlang:get({'CommonLabels':getInstance(), 'TOTAL_LABEL'})) end)('StringMaker':new())))))});
            false -> ok
        end.

% throws Exception
getAnimationSize(This) ->
        (erlang:get({This, '$class'})):getSize(This).

setBasicColorP(This, BasicColor) ->
        try lists:foreach(fun(Index) ->
            case (BasicColor =:= array:get(Index, erlang:get({This, basicColorArray}))) of
                true ->
                (erlang:get({This, '$class'})):setFrame(This, Index),
                throw('$break');
                false -> ok
            end
        end, lists:seq(0, array:size(erlang:get({This, basicColorArray})) - 1)) catch throw:'$break' -> ok end.

getBasicColorP(This) ->
        try
        case (array:size(erlang:get({This, basicColorArray})) < (erlang:get({This, '$class'})):getFrame(This)) of
            true ->
            throw({'$return', array:get((erlang:get({This, '$class'})):getFrame(This), erlang:get({This, basicColorArray}))});
            false ->
            throw({'$return', erlang:get({'BasicColorFactory':getInstance(), 'WHITE'})})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

paintFrame(This, Graphics, Frame, X, Y) when is_integer(Frame), is_integer(X), is_integer(Y) ->
        (erlang:get({This, '$class'})):setFrame(This, Frame),
        (fun(Target_N66971) -> (erlang:get({Target_N66971, '$class'})):setPosition(Target_N66971, X, Y) end)(erlang:get({This, sprite})),
        (fun(Target_N67013) -> (erlang:get({Target_N67013, '$class'})):paint(Target_N67013, Graphics) end)(erlang:get({This, sprite}));
paintFrame(This, Argument1, Argument2, Argument3, Argument4) ->
    'IndexedAnimation':paintFrame(This, Argument1, Argument2, Argument3, Argument4).

paintXY(This, Graphics, X, Y) when is_integer(X), is_integer(Y) ->
        (fun(Target_N67163) -> (erlang:get({Target_N67163, '$class'})):setPosition(Target_N67163, X, Y) end)(erlang:get({This, sprite})),
        (fun(Target_N67205) -> (erlang:get({Target_N67205, '$class'})):paint(Target_N67205, Graphics) end)(erlang:get({This, sprite}));
paintXY(This, Argument1, Argument2, Argument3) ->
    'IndexedAnimation':paintXY(This, Argument1, Argument2, Argument3).

paint(This, Graphics) ->
        (fun(Target_N67342) -> (erlang:get({Target_N67342, '$class'})):paint(Target_N67342, Graphics) end)(erlang:get({This, sprite})).

nextFrame(This) ->
        (fun(Target_N67428) -> (erlang:get({Target_N67428, '$class'})):nextFrame(Target_N67428) end)(erlang:get({This, sprite})).

previousFrame(This) ->
        (fun(Target_N67487) -> (erlang:get({Target_N67487, '$class'})):prevFrame(Target_N67487) end)(erlang:get({This, sprite})).

getSize(This) ->
        (fun(Target_N67546) -> (erlang:get({Target_N67546, '$class'})):getRawFrameCount(Target_N67546) end)(erlang:get({This, sprite})).

setFrame(This, Frame) when is_integer(Frame) ->
        (fun(Target_N67610) -> (erlang:get({Target_N67610, '$class'})):setFrame(Target_N67610, Frame) end)(erlang:get({This, sprite}));
setFrame(This, Argument1) ->
    'IndexedAnimation':setFrame(This, Argument1).

getFrame(This) ->
        (fun(Target_N67703) -> (erlang:get({Target_N67703, '$class'})):getFrame(Target_N67703) end)(erlang:get({This, sprite})).

isLastFrame(This) ->
        try
        case ((fun(Target_N67767) -> (erlang:get({Target_N67767, '$class'})):getFrame(Target_N67767) end)(erlang:get({This, sprite})) =:= ((erlang:get({This, '$class'})):getSize(This) - 1)) of
            true ->
            throw({'$return', true});
            false ->
            throw({'$return', false})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

getLastFrame(This) ->
        (erlang:get({This, '$class'})):getSize(This).

setSequence(This, Sequence) when (is_tuple(Sequence) orelse Sequence =:= undefined) ->
        ok;
setSequence(This, Argument1) ->
    'IndexedAnimation':setSequence(This, Argument1).

getSequence(This) ->
        'PrimitiveIntUtil':getArrayInstance().

% throws Exception
close(This) ->
        ok.

% throws Throwable
finalize(This) ->
        ok.

