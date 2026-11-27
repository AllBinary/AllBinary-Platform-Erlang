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
% package org.allbinary.graphics.canvas.transition.progress.AndroidTitleProgressBar
% import javax.microedition.lcdui.Graphics
% import org.allbinary.android.activity.NullProgressActivity
% import org.allbinary.android.activity.ProgressActivityInterface
% import org.allbinary.graphics.color.BasicColor
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.string.CommonStrings
% import org.allbinary.graphics.canvas.transition.progress.AndroidTitleProgressBar

-module('TitleProgressBarPortionSetProgressRunnable').
-allbinary_package('org.allbinary.graphics.canvas.transition.progress.AndroidTitleProgressBar').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
% implements Runnable
-allbinary_implements(['Runnable']).

init_fields(This) ->
    allbinary_java:init_field(This, jouter, undefined),
    allbinary_java:init_field(This, androidTitleProgressBar, undefined),
    ok.


new(Jouter, AndroidTitleProgressBar) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Jouter, AndroidTitleProgressBar),
    This.

'$init'(This, Jouter, AndroidTitleProgressBar) ->
    init_fields(This),
        erlang:put({This, jouter}, Jouter),
        erlang:put({This, androidTitleProgressBar}, AndroidTitleProgressBar).

run(This) ->
        LogUtil = 'LogUtil':getInstance(),
        CommonStrings = 'CommonStrings':getInstance(),
        try
            Value = trunc((((fun(Target_N66085) -> (erlang:get({Target_N66085, '$class'})):getValue(Target_N66085) end)(erlang:get({This, androidTitleProgressBar})) + allbinary_java:divide((fun(Target_N66108) -> (erlang:get({Target_N66108, '$class'})):getMaxValue(Target_N66108) end)(erlang:get({This, androidTitleProgressBar})), erlang:get({erlang:get({This, androidTitleProgressBar}), portion}))))),
            (fun(Target_N66169) -> (erlang:get({Target_N66169, '$class'})):onTitleProgressBarSetProgress(Target_N66169, Value) end)(erlang:get({erlang:get({This, androidTitleProgressBar}), progressActivity}))
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            (erlang:get({LogUtil, '$class'})):put(LogUtil, erlang:get({CommonStrings, 'EXCEPTION'}), This, erlang:get({CommonStrings, 'RUN'}), E)
        end.

