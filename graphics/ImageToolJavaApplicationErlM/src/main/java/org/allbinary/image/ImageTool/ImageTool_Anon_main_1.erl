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
% package org.allbinary.image.ImageTool
% import org.allbinary.thread.ARunnable
% import org.allbinary.image.gui.ImageToolJFrame
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.string.CommonStrings
% import java.awt.EventQueue
% import org.allbinary.image.ImageTool

-module('ImageTool_Anon_main_1').
-allbinary_package('org.allbinary.image.ImageTool').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['ARunnable']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('ARunnable', Function, Arguments).

init_fields(This) ->
    ok.


new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
        'ARunnable':'$init'(This),
        init_fields(This).

run(This) ->
        LogUtil = 'LogUtil':getInstance(),
        CommonStrings = 'CommonStrings':getInstance(),
        try
            (erlang:get({LogUtil, '$class'})):putF(LogUtil, erlang:get({CommonStrings, 'START'}), This, erlang:get({CommonStrings, 'RUN'})),
            (fun(Target_N65923) -> (erlang:get({Target_N65923, '$class'})):setVisible(Target_N65923, true) end)('ImageToolJFrame':new())
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            (erlang:get({LogUtil, '$class'})):put(LogUtil, erlang:get({CommonStrings, 'EXCEPTION'}), This, erlang:get({CommonStrings, 'RUN'}), E)
        end.

