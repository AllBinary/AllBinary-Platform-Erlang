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
% import javax.microedition.lcdui.Image
% import org.allbinary.DisposalUtil
% import org.allbinary.animation.AnimationBehavior
% import org.allbinary.animation.IndexedAnimation
% import org.allbinary.graphics.Anchor
% import org.allbinary.logic.math.PrimitiveIntUtil

-module('ImageAnimation').
-allbinary_package('org.allbinary.animation.image').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['IndexedAnimation']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('IndexedAnimation', Function, Arguments).

init_fields(This) ->
    allbinary_java:init_field(This, image, undefined),
    put({This, anchor}, get(allbinary_java:static_key('Anchor', 'TOP_LEFT'))),
    ok.


new(Image, AnimationBehavior) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    put({This, '$class'}, ?MODULE),
    '$init'(This, Image, AnimationBehavior),
    This.

'$init'(This, Image, AnimationBehavior) ->
        'IndexedAnimation':'$init'(This, AnimationBehavior),
        init_fields(This),
        put({This, image}, Image).

% throws Exception
getAnimationSize(This) ->
        (get({This, '$class'})):getSize(This).

nextFrame(This) ->
        ok.

previousFrame(This) ->
        ok.

setFrame(This, Index) when is_integer(Index) ->
        ok;
setFrame(This, Argument1) ->
    'IndexedAnimation':setFrame(This, Argument1).

getFrame(This) ->
        0.

getSize(This) ->
        1.

setSequence(This, Sequence) when (is_tuple(Sequence) orelse Sequence =:= undefined) ->
        ok;
setSequence(This, Argument1) ->
    'IndexedAnimation':setSequence(This, Argument1).

getSequence(This) ->
        'PrimitiveIntUtil':getArrayInstance().

paintXY(This, Graphics, X, Y) when is_integer(X), is_integer(Y) ->
        (get({Graphics, '$class'})):drawImage(Graphics, get({This, image}), X, Y, get({This, anchor}));
paintXY(This, Argument1, Argument2, Argument3) ->
    'IndexedAnimation':paintXY(This, Argument1, Argument2, Argument3).

getImage(This) ->
        get({This, image}).

% throws Exception
close(This) ->
        (fun(Target_N66565) -> (get({Target_N66565, '$class'})):disposeImage(Target_N66565, get({This, image})) end)('DisposalUtil':getInstance()).

% throws Throwable
finalize(This) ->
        (fun(Target_N66647) -> (get({Target_N66647, '$class'})):disposeImage(Target_N66647, get({This, image})) end)('DisposalUtil':getInstance()).

