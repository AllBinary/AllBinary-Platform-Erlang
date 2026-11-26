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
% import org.allbinary.canvas.Processor
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.string.CommonStrings

-module('StartIntermissionProcessor').
-allbinary_package('org.allbinary.game.displayable.canvas').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['Processor']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('Processor', Function, Arguments).

init_fields(This) ->
    erlang:put({This, logUtil}, 'LogUtil':getInstance()),
    erlang:put({This, commonStrings}, 'CommonStrings':getInstance()),
    allbinary_java:init_field(This, gameCanvas, undefined),
    erlang:put({This, 'WAIT'}, 5000),
    ok.


new(GameCanvas) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, GameCanvas),
    This.

'$init'(This, GameCanvas) ->
    'Processor':'$init'(This),
    init_fields(This),
        erlang:put({This, gameCanvas}, GameCanvas).

% throws Exception
process(This) ->
        case (fun(Target_N65929) -> (erlang:get({Target_N65929, '$class'})):isElapsedTNT(Target_N65929, erlang:get({This, 'WAIT'})) end)((fun(Target_N65936) -> (erlang:get({Target_N65936, '$class'})):getTimeDelayHelper(Target_N65936) end)((fun(Target_N65943) -> (erlang:get({Target_N65943, '$class'})):getStartIntermissionInterface(Target_N65943) end)(erlang:get({This, gameCanvas})))) of
            true ->
            (fun(Target_N65986) -> (erlang:get({Target_N65986, '$class'})):putF(Target_N65986, "Intermission End", This, erlang:get({erlang:get({This, commonStrings}), 'PROCESS'})) end)(erlang:get({This, logUtil})),
            (fun(Target_N66038) -> (erlang:get({Target_N66038, '$class'})):setEnabled(Target_N66038, false) end)((fun(Target_N66045) -> (erlang:get({Target_N66045, '$class'})):getStartIntermissionInterface(Target_N66045) end)(erlang:get({This, gameCanvas})));
            false -> ok
        end.

