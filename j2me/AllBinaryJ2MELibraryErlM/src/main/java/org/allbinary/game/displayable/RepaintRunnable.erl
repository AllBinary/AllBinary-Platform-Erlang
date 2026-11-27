% 
% AllBinary Open License Version 1 
% Copyright (c) 2022 AllBinary 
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
% package org.allbinary.game.displayable
% import javax.microedition.lcdui.MidpCanvas
% import org.allbinary.graphics.displayable.DisplayInfoSingleton
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.string.CommonStrings
% import org.allbinary.thread.ARunnable

-module('RepaintRunnable').
-allbinary_package('org.allbinary.game.displayable').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['ARunnable']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('ARunnable', Function, Arguments).

init_fields(This) ->
    allbinary_java:init_field(This, canvas, undefined),
    ok.


new(Canvas) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Canvas),
    This.

'$init'(This, Canvas) ->
    'ARunnable':'$init'(This),
    init_fields(This),
        erlang:put({This, canvas}, Canvas).

run(This) ->
        try
            (fun(Target_N65871) -> (erlang:get({Target_N65871, '$class'})):repaint(Target_N65871) end)(erlang:get({This, canvas})),
            (fun(Target_N65898) -> (erlang:get({Target_N65898, '$class'})):process(Target_N65898) end)('DisplayInfoSingleton':getInstance())
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            CommonStrings = 'CommonStrings':getInstance(),
            LogUtil = 'LogUtil':getInstance(),
            (erlang:get({LogUtil, '$class'})):put(LogUtil, erlang:get({CommonStrings, 'EXCEPTION'}), This, erlang:get({CommonStrings, 'RUN'}), E)
        end.

