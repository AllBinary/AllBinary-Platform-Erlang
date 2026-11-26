%
% AllBinary Open License Version 1
% Copyright (c) 2026 AllBinary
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
% import org.allbinary.graphics.canvas.transition.progress.ProgressCanvasFactory
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.string.CommonStrings

-module('InitGameProcessor').
-allbinary_package('org.allbinary.game.displayable.canvas').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['Processor']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('Processor', Function, Arguments).

init_fields(This) ->
    allbinary_java:init_field(This, gameCanvas, undefined),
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
        case (fun(Target_N65835) -> (erlang:get({Target_N65835, '$class'})):isInGame(Target_N65835) end)('ProgressCanvasFactory':getInstance()) of
            true ->
            (fun(Target_N65867) -> (erlang:get({Target_N65867, '$class'})):setProcessGameProcessorInit(Target_N65867) end)(erlang:get({This, gameCanvas}));
            false -> ok
        end.

