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
% import org.allbinary.logic.math.PrimitiveIntUtil

-module('BottomToTopImageAnimation').
-allbinary_package('org.allbinary.animation.image').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['ImageSegmentAnimation']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('ImageSegmentAnimation', Function, Arguments).

init_fields(This) ->
    allbinary_java:init_field(This, startHeight, 0),
    allbinary_java:init_field(This, currentHeight, 0),
    erlang:put({This, anchor}, erlang:get(allbinary_java:static_key('Anchor', 'TOP_LEFT'))),
    ok.


new(Image, AnimationBehavior) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Image, AnimationBehavior),
    This.

'$init'(This, Image, AnimationBehavior) ->
        'ImageSegmentAnimation':'$init'(This, Image, 'PrimitiveIntUtil':getArrayInstance(), AnimationBehavior),
        init_fields(This),
        (erlang:get({This, '$class'})):setFrame(This, ((erlang:get({This, '$class'})):getSize(This) - 1)).

nextFrame(This) ->
        'ImageSegmentAnimation':previousFrame(This),
        (erlang:get({This, '$class'})):update(This).

previousFrame(This) ->
        'ImageSegmentAnimation':nextFrame(This),
        (erlang:get({This, '$class'})):update(This).

setFrame(This, Index) when is_integer(Index) ->
        'ImageSegmentAnimation':setFrame(This, Index),
        (erlang:get({This, '$class'})):update(This);
setFrame(This, Argument1) ->
    'ImageSegmentAnimation':setFrame(This, Argument1).

update(This) ->
        erlang:put({This, startHeight}, allbinary_java:divide(((erlang:get({This, '$class'})):getDrawHeight(This) * (erlang:get({This, '$class'})):getFrame(This)), (erlang:get({This, '$class'})):getSize(This))),
        erlang:put({This, currentHeight}, ((erlang:get({This, '$class'})):getDrawHeight(This) - erlang:get({This, startHeight}))).

paintXY(This, Graphics, X, Y) when is_integer(X), is_integer(Y) ->
        (erlang:get({Graphics, '$class'})):drawRegion(Graphics, (erlang:get({This, '$class'})):getImage(This), (erlang:get({This, '$class'})):getStartX(This), erlang:get({This, startHeight}), (erlang:get({This, '$class'})):getDrawWidth(This), erlang:get({This, currentHeight}), erlang:get(allbinary_java:static_key('Sprite', 'TRANS_NONE')), X, (Y + erlang:get({This, startHeight})), erlang:get({This, anchor}));
paintXY(This, Argument1, Argument2, Argument3) ->
    'ImageSegmentAnimation':paintXY(This, Argument1, Argument2, Argument3).

