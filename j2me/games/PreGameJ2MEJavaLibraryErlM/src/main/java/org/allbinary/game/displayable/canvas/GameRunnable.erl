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
% import org.allbinary.graphics.displayable.DisplayInfoSingleton

-module('GameRunnable').
-allbinary_package('org.allbinary.game.displayable.canvas').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
% implements Runnable
-allbinary_implements(['Runnable']).

init_fields(This) ->
    erlang:put({This, 'WAIT'}, 240),
    erlang:put({This, 'FAST'}, 60),
    erlang:put({This, waitInMillis}, erlang:get({This, 'WAIT'})),
    ok.


new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    init_fields(This),
        ok.

run(This) ->
        (fun(Target_N65771) -> (erlang:get({Target_N65771, '$class'})):process(Target_N65771) end)('DisplayInfoSingleton':getInstance()).

% throws Exception
processLoopSleep(This) ->
        timer:sleep(erlang:get({This, waitInMillis})).

