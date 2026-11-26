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
% package org.allbinary.game.displayable.canvas
% import org.allbinary.game.score.displayable.HighScoreTextBox
% import org.allbinary.graphics.canvas.transition.progress.ProgressCanvas
% import org.allbinary.graphics.canvas.transition.progress.ProgressCanvasFactory
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.string.CommonStrings

-module('SaveHighScoreRunnable').
-allbinary_package('org.allbinary.game.displayable.canvas').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
% implements Runnable
-allbinary_implements(['Runnable']).

init_fields(This) ->
    erlang:put({This, progressCanvas}, 'ProgressCanvasFactory':getInstance()),
    allbinary_java:init_field(This, isLast, false),
    allbinary_java:init_field(This, textBox, undefined),
    ok.


new(IsLast, TextBox) when is_boolean(IsLast) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, IsLast, TextBox),
    This.

'$init'(This, IsLast, TextBox) when is_boolean(IsLast) ->
    init_fields(This),
        erlang:put({This, isLast}, IsLast),
        erlang:put({This, textBox}, TextBox).

run(This) ->
        LogUtil = 'LogUtil':getInstance(),
        try
            case erlang:get({This, isLast}) of
                true ->
                (fun(Target_N66128) -> (erlang:get({Target_N66128, '$class'})):submit(Target_N66128) end)(erlang:get({This, textBox}));
                false ->
                (fun(Target_N66098) -> (erlang:get({Target_N66098, '$class'})):saveHighScore(Target_N66098) end)(erlang:get({This, textBox}))
            end
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            CommonStrings = 'CommonStrings':getInstance(),
            (erlang:get({LogUtil, '$class'})):put(LogUtil, erlang:get({CommonStrings, 'EXCEPTION'}), This, "run", E),
            (fun(Target_N66274) -> (erlang:get({Target_N66274, '$class'})):'end'(Target_N66274) end)(erlang:get({This, progressCanvas}))
        end.

