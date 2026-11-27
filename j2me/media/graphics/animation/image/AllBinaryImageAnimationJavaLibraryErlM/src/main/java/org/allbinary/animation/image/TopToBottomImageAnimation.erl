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
% import javax.microedition.lcdui.game.Sprite
% import org.allbinary.animation.AnimationBehavior
% import org.allbinary.graphics.Anchor

-module('TopToBottomImageAnimation').
-allbinary_package('org.allbinary.animation.image').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['ImageSegmentAnimation']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('ImageSegmentAnimation', Function, Arguments).

init_fields(This) ->
    allbinary_java:init_field(This, currentHeight, 0),
    erlang:put({This, anchor}, erlang:get(allbinary_java:static_key('Anchor', 'TOP_LEFT'))),
    ok.


new(Image, SequenceArray, AnimationBehavior) when (is_tuple(SequenceArray) orelse SequenceArray =:= undefined) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Image, SequenceArray, AnimationBehavior),
    This.

'$init'(This, Image, SequenceArray, AnimationBehavior) when (is_tuple(SequenceArray) orelse SequenceArray =:= undefined) ->
        'ImageSegmentAnimation':'$init'(This, Image, SequenceArray, AnimationBehavior),
        init_fields(This),
        erlang:put({This, currentHeight}, 0),
        case (array:get(0, (erlang:get({This, '$class'})):getSequence(This)) =:= (-1)) of
            true ->
            (erlang:get({This, '$class'})):setFrame(This, ((erlang:get({This, '$class'})):getSize(This) - 1));
            false -> ok
        end.

nextFrame(This) ->
        case (array:get(0, (erlang:get({This, '$class'})):getSequence(This)) =:= (-1)) of
            true ->
            'ImageSegmentAnimation':previousFrame(This);
            false ->
            'ImageSegmentAnimation':nextFrame(This)
        end,
        (erlang:get({This, '$class'})):update(This).

previousFrame(This) ->
        case (array:get(0, (erlang:get({This, '$class'})):getSequence(This)) =:= (-1)) of
            true ->
            'ImageSegmentAnimation':nextFrame(This);
            false ->
            'ImageSegmentAnimation':previousFrame(This)
        end,
        (erlang:get({This, '$class'})):update(This).

setFrame(This, Index) when is_integer(Index) ->
        'ImageSegmentAnimation':setFrame(This, Index),
        (erlang:get({This, '$class'})):update(This);
setFrame(This, Argument1) ->
    'ImageSegmentAnimation':setFrame(This, Argument1).

update(This) ->
        erlang:put({This, currentHeight}, allbinary_java:divide(((erlang:get({This, '$class'})):getDrawHeight(This) * (erlang:get({This, '$class'})):getFrame(This)), (erlang:get({This, '$class'})):getSize(This))).

paintXY(This, Graphics, X, Y) when is_integer(X), is_integer(Y) ->
        (erlang:get({Graphics, '$class'})):drawRegion(Graphics, (erlang:get({This, '$class'})):getImage(This), (erlang:get({This, '$class'})):getStartX(This), (erlang:get({This, '$class'})):getStartY(This), (erlang:get({This, '$class'})):getDrawWidth(This), erlang:get({This, currentHeight}), erlang:get(allbinary_java:static_key('Sprite', 'TRANS_NONE')), X, Y, erlang:get({This, anchor}));
paintXY(This, Argument1, Argument2, Argument3) ->
    'ImageSegmentAnimation':paintXY(This, Argument1, Argument2, Argument3).

