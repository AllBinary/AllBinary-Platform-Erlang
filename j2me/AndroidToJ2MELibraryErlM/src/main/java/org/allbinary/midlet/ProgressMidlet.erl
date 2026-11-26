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
% import org.allbinary.TsUtil
% import org.allbinary.canvas.Processor
% import org.allbinary.globals.Globals
% import org.allbinary.logic.string.StringUtil
% import org.allbinary.logic.system.security.licensing.AbeClientInformationInterface
% import org.allbinary.logic.system.security.licensing.ClientInformationFactory
% import org.allbinary.thread.PrimaryThreadPool
% import org.allbinary.thread.ThreadPool

-module('ProgressMidlet').
-allbinary_package('org.allbinary.midlet').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['AllBinaryMidlet']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('AllBinaryMidlet', Function, Arguments).

init_fields(This) ->
    allbinary_java:init_field(This, abeClientInformation, undefined),
    ok.


new(ClientInformationFactory) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, ClientInformationFactory),
    This.

'$init'(This, ClientInformationFactory) ->
    'AllBinaryMidlet':'$init'(This),
    init_fields(This),
        (fun(Target_N65868) -> (erlang:get({Target_N65868, '$class'})):init(Target_N65868, (fun(Target_N65893) -> (erlang:get({Target_N65893, '$class'})):getClassClassLoader(Target_N65893, This) end)('TsUtil':getInstance()), erlang:get({'StringUtil':getInstance(), 'EMPTY_STRING'})) end)('Globals':getInstance()),
        (erlang:get({This, '$class'})):preInit(This),
        erlang:put({This, abeClientInformation}, (erlang:get({ClientInformationFactory, '$class'})):getInstance(ClientInformationFactory)).

preInit(This) ->
        ok.

exitProgress(This, IsProgress) when is_boolean(IsProgress) ->
        Processor = (fun(Target_N66089) -> (erlang:get({Target_N66089, '$class'})):getExitInstance(Target_N66089, This) end)('MidletExitProcessorFactory':getInstance()),
        try
            PrimaryThreadPool = 'PrimaryThreadPool':getInstance(),
            Runnable = 'ExitRunnable':new(This, Processor, IsProgress),
            (erlang:get({PrimaryThreadPool, '$class'})):runTask(PrimaryThreadPool, Runnable)
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            (fun(Target_N66311) -> (erlang:get({Target_N66311, '$class'})):put(Target_N66311, erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION'}), This, "exit", E) end)(erlang:get({This, logUtil})),
            try
                (erlang:get({Processor, '$class'})):process(Processor)
            catch _:E2 when E2 =/= '$break', E2 =/= '$continue', (not is_tuple(E2) orelse element(1, E2) =/= '$return') ->
                (fun(Target_N66411) -> (erlang:get({Target_N66411, '$class'})):put(Target_N66411, erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION'}), This, "exit", E) end)(erlang:get({This, logUtil}))
            end
        end;
exitProgress(This, Argument1) ->
    'AllBinaryMidlet':exitProgress(This, Argument1).

