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
% package org.allbinary.game.score
% import javax.microedition.lcdui.Graphics
% import org.allbinary.game.input.PlayerGameInput
% import org.allbinary.game.input.event.GameKeyEvent
% import org.allbinary.game.score.displayable.HighScoresCanvas
% import org.allbinary.util.BasicArrayList
% import org.allbinary.util.BasicArrayListD

-module('HighScoresCanvasInputProcessor').
-allbinary_package('org.allbinary.game.score').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['PlayerGameInput']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('PlayerGameInput', Function, Arguments).

init_fields(This) ->
    allbinary_java:init_field(This, highScoresCanvas, undefined),
    ok.


new(HighScoresCanvas) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, HighScoresCanvas),
    This.

'$init'(This, HighScoresCanvas) ->
        'PlayerGameInput':'$init'(This, 'BasicArrayListD':new(), 'BasicArrayListD':new(), (-1)),
        init_fields(This),
        erlang:put({This, highScoresCanvas}, HighScoresCanvas).

open(This) ->
        ok.

close(This) ->
        ok.

onPressGameKeyEvent(This, GameKeyEvent) ->
        'PlayerGameInput':onPressGameKeyEvent(This, GameKeyEvent),
        (erlang:get({This, '$class'})):update(This).

onDownGameKeyEvent(This, GameKeyEvent) ->
        'PlayerGameInput':onDownGameKeyEvent(This, GameKeyEvent),
        (erlang:get({This, '$class'})):update(This).

onUpGameKeyEvent(This, GameKeyEvent) ->
        'PlayerGameInput':onUpGameKeyEvent(This, GameKeyEvent),
        (erlang:get({This, '$class'})):update(This).

paint(This, Graphics) ->
        ok.

getHighScoresCanvas(This) ->
        erlang:get({This, highScoresCanvas}).

