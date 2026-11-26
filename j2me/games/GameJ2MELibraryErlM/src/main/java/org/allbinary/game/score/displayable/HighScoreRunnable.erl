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
% package org.allbinary.game.score.displayable
% import org.allbinary.J2MEUtil
% import org.allbinary.logic.ABSystemWrapper
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.string.CommonStrings
% import org.allbinary.thread.ARunnable

-module('HighScoreRunnable').
-allbinary_package('org.allbinary.game.score.displayable').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['ARunnable']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('ARunnable', Function, Arguments).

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
    'ARunnable':'$init'(This),
    init_fields(This),
        erlang:put({This, highScoresCanvas}, HighScoresCanvas).

run(This) ->
        CommonStrings = 'CommonStrings':getInstance(),
        LogUtil = 'LogUtil':getInstance(),
        HighScoresCanvas = erlang:get({This, highScoresCanvas}),
        try
            IsHTML = 'J2MEUtil':isHTML(),
            case (not IsHTML) of
                true ->
                (fun Loop() -> case (not erlang:get({HighScoresCanvas, hasPainted})) of true ->
                    ok,
                    Loop();
                false -> ok end end)(),
                erlang:put({HighScoresCanvas, hasPainted}, false);
                false -> ok
            end,
            StringMaker = 'StringMaker':new(),
            SystemWrapper = 'ABSystemWrapper':getInstance(),
            CurrentTimeMillis = (erlang:get({SystemWrapper, '$class'})):currentTimeMillis(SystemWrapper),
            (erlang:get({LogUtil, '$class'})):putF(LogUtil, (fun(Target_N66309) -> (erlang:get({Target_N66309, '$class'})):toString(Target_N66309) end)((fun(Target_N66316) -> (erlang:get({Target_N66316, '$class'})):appendlong(Target_N66316, CurrentTimeMillis) end)((erlang:get({StringMaker, '$class'})):append(StringMaker, "HighScoresCanvas - Request repaint to be sure: "))), This, erlang:get({CommonStrings, 'RUN'})),
            (fun(Target_N66384) -> (erlang:get({Target_N66384, '$class'})):onChangeRepaint(Target_N66384, HighScoresCanvas) end)(erlang:get({HighScoresCanvas, repaintBehavior})),
            case (not IsHTML) of
                true ->
                (fun Loop() -> case (not erlang:get({HighScoresCanvas, hasPainted})) of true ->
                    ok,
                    Loop();
                false -> ok end end)();
                false -> ok
            end,
            (erlang:get({StringMaker, '$class'})):delete(StringMaker, 0, (erlang:get({StringMaker, '$class'})):length(StringMaker)),
            (erlang:get({LogUtil, '$class'})):putF(LogUtil, (fun(Target_N66535) -> (erlang:get({Target_N66535, '$class'})):toString(Target_N66535) end)((fun(Target_N66542) -> (erlang:get({Target_N66542, '$class'})):appendlong(Target_N66542, CurrentTimeMillis) end)((erlang:get({StringMaker, '$class'})):append(StringMaker, "HighScoresCanvas - Now that the canvas has completed repaint go ahead and fetch the scores: "))), This, erlang:get({CommonStrings, 'RUN'})),
            (erlang:get({HighScoresCanvas, '$class'})):executeUpdate(HighScoresCanvas)
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            (erlang:get({LogUtil, '$class'})):put(LogUtil, erlang:get({CommonStrings, 'EXCEPTION'}), This, erlang:get({CommonStrings, 'RUN'}), E)
        end.

