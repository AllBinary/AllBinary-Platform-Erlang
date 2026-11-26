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
% package org.allbinary.graphics.canvas.transition.progress
% import org.allbinary.string.CommonStrings
% import org.allbinary.logic.communication.log.LogUtil
% import android.app.Activity

-module('TitleProgressBarPortionSetProgressRunnable').
-allbinary_package('org.allbinary.graphics.canvas.transition.progress').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['ProgressRunnable']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('ProgressRunnable', Function, Arguments).

init_fields(This) ->
    erlang:put({This, logUtil}, 'LogUtil':getInstance()),
    ok.


new(MidletActivity, ProgressCanvas) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, MidletActivity, ProgressCanvas),
    This.

'$init'(This, MidletActivity, ProgressCanvas) ->
        'ProgressRunnable':'$init'(This, MidletActivity, ProgressCanvas),
        init_fields(This).

run(This) ->
        try
            ProgressCanvas = erlang:get({This, progressCanvas}),
            (fun(Target_N65886) -> (erlang:get({Target_N65886, '$class'})):onSetProgress(Target_N65886, trunc((((fun(Target_N65916) -> (erlang:get({Target_N65916, '$class'})):getValue(Target_N65916) end)(erlang:get({This, progressCanvas})) + allbinary_java:divide((fun(Target_N65939) -> (erlang:get({Target_N65939, '$class'})):getMaxValue(Target_N65939) end)(erlang:get({This, progressCanvas})), (erlang:get({ProgressCanvas, '$class'})):getPortion(ProgressCanvas))))), (fun(Target_N65982) -> (erlang:get({Target_N65982, '$class'})):getText(Target_N65982) end)(erlang:get({This, progressCanvas}))) end)(erlang:get({This, midletActivity}))
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            CommonStrings = 'CommonStrings':getInstance(),
            (fun(Target_N66069) -> (erlang:get({Target_N66069, '$class'})):put(Target_N66069, erlang:get({CommonStrings, 'EXCEPTION'}), This, erlang:get({CommonStrings, 'RUN'}), E) end)(erlang:get({This, logUtil}))
        end.

