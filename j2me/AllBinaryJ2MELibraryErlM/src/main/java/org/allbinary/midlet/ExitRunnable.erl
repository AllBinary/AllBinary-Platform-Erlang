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
% package org.allbinary.midlet
% import javax.microedition.lcdui.NullCanvas
% import org.allbinary.canvas.Processor
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.string.CommonStrings

-module('ExitRunnable').
-allbinary_package('org.allbinary.midlet').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
% implements Runnable
-allbinary_implements(['Runnable']).

init_fields(This) ->
    erlang:put({This, logUtil}, 'LogUtil':getInstance()),
    erlang:put({This, commonStrings}, 'CommonStrings':getInstance()),
    allbinary_java:init_field(This, midlet, undefined),
    allbinary_java:init_field(This, processor, undefined),
    allbinary_java:init_field(This, isProgress, false),
    ok.


new(Midlet, Processor, IsProgress) when is_boolean(IsProgress) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Midlet, Processor, IsProgress),
    This.

'$init'(This, Midlet, Processor, IsProgress) when is_boolean(IsProgress) ->
    init_fields(This),
        erlang:put({This, midlet}, Midlet),
        erlang:put({This, isProgress}, IsProgress),
        erlang:put({This, processor}, Processor).

run(This) ->
        try
            (fun(Target_N66072) -> (erlang:get({Target_N66072, '$class'})):putF(Target_N66072, erlang:get({erlang:get({This, commonStrings}), 'START_RUNNABLE'}), This, erlang:get({erlang:get({This, commonStrings}), 'RUN'})) end)(erlang:get({This, logUtil})),
            (fun(Target_N66139) -> (erlang:get({Target_N66139, '$class'})):destroyAppInRunnable(Target_N66139, false, erlang:get({This, isProgress})) end)(erlang:get({This, midlet})),
            (fun(Target_N66180) -> (erlang:get({Target_N66180, '$class'})):setDisplay(Target_N66180, erlang:get(allbinary_java:static_key('NullCanvas', 'NULL_CANVAS'))) end)(erlang:get({This, midlet})),
            (fun(Target_N66226) -> (erlang:get({Target_N66226, '$class'})):notifyDestroyed(Target_N66226) end)(erlang:get({This, midlet})),
            (fun(Target_N66253) -> (erlang:get({Target_N66253, '$class'})):putF(Target_N66253, erlang:get({erlang:get({This, commonStrings}), 'END_RUNNABLE'}), This, erlang:get({erlang:get({This, commonStrings}), 'RUN'})) end)(erlang:get({This, logUtil})),
            (fun(Target_N66320) -> (erlang:get({Target_N66320, '$class'})):process(Target_N66320) end)(erlang:get({This, processor}))
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            (fun(Target_N66355) -> (erlang:get({Target_N66355, '$class'})):put(Target_N66355, erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION'}), This, erlang:get({erlang:get({This, commonStrings}), 'RUN'}), E) end)(erlang:get({This, logUtil})),
            try
                (fun(Target_N66438) -> (erlang:get({Target_N66438, '$class'})):process(Target_N66438) end)(erlang:get({This, processor}))
            catch _:E2 when E2 =/= '$break', E2 =/= '$continue', (not is_tuple(E2) orelse element(1, E2) =/= '$return') ->
                (fun(Target_N66473) -> (erlang:get({Target_N66473, '$class'})):put(Target_N66473, erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION'}), This, erlang:get({erlang:get({This, commonStrings}), 'RUN'}), E) end)(erlang:get({This, logUtil}))
            end
        end.

