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
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.string.CommonStrings
% import org.allbinary.thread.ABRunnable

-module('DemoGameStartupRunnable').
-allbinary_package('org.allbinary.game.displayable.canvas').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['ABRunnable']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('ABRunnable', Function, Arguments).

static_init() ->
    erlang:put({?MODULE, 'TYPE'}, 4),
    ok.

init_fields(This) ->
    erlang:put({This, logUtil}, 'LogUtil':getInstance()),
    allbinary_java:init_field(This, demoCanvas, undefined),
    ok.


new(DemoCanvas) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, DemoCanvas),
    This.

'$init'(This, DemoCanvas) ->
    'ABRunnable':'$init'(This),
    init_fields(This),
        erlang:put({This, demoCanvas}, DemoCanvas).

run(This) ->
        try
            (erlang:get({This, '$class'})):setRunning(This, true),
            (fun(Target_N65879) -> (erlang:get({Target_N65879, '$class'})):stopGameDemo(Target_N65879) end)(erlang:get({This, demoCanvas})),
            (fun(Target_N65906) -> (erlang:get({Target_N65906, '$class'})):create(Target_N65906) end)(erlang:get({This, demoCanvas})),
            (fun(Target_N65929) -> (erlang:get({Target_N65929, '$class'})):start(Target_N65929) end)(erlang:get({This, demoCanvas})),
            (erlang:get({This, '$class'})):setRunning(This, false)
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            (erlang:get({This, '$class'})):setRunning(This, false),
            CommonStrings = 'CommonStrings':getInstance(),
            (fun(Target_N66058) -> (erlang:get({Target_N66058, '$class'})):put(Target_N66058, erlang:get({CommonStrings, 'EXCEPTION'}), This, erlang:get({CommonStrings, 'RUN'}), E) end)(erlang:get({This, logUtil}))
        end.

getType(This) ->
        erlang:get(allbinary_java:static_key('DemoGameStartupRunnable', 'TYPE')).

