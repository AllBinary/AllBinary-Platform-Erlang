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
% package org.allbinary.bundle.logic.preloader
% import org.osgi.framework.BundleActivator
% import org.osgi.framework.BundleContext
% import org.osgi.framework.ServiceReference
% import org.osgi.framework.ServiceRegistration
% import org.allbinary.bundle.logic.system.loader.CryptServiceFactory
% import org.allbinary.logic.StdUtil
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.string.CommonStrings
% import org.allbinary.util.ABHashtable

-module('AllBinaryPreloaderActivator').
-allbinary_package('org.allbinary.bundle.logic.preloader').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
% implements BundleActivator
-allbinary_implements(['BundleActivator']).

static_init() ->
    erlang:put({?MODULE, context}, undefined),
    erlang:put({?MODULE, 'CRYPT_REGISTRY_NAME'}, "bundle.abcs.logic.system.loader.CryptService"),
    ok.

init_fields(This) ->
    erlang:put({This, logUtil}, 'LogUtil':getInstance()),
    erlang:put({This, commonStrings}, 'CommonStrings':getInstance()),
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

getBundleContext() ->
        erlang:get(allbinary_java:static_key('AllBinaryPreloaderActivator', context)).

% throws Exception
start(This, Context) ->
        try
            (fun(Target_N66116) -> (erlang:get({Target_N66116, '$class'})):putF(Target_N66116, erlang:get({erlang:get({This, commonStrings}), 'START'}), This, "start") end)(erlang:get({This, logUtil})),
            erlang:put(allbinary_java:static_key('AllBinaryPreloaderActivator', context), Context),
            (erlang:get({This, '$class'})):registerAsService(This)
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            (fun(Target_N66228) -> (erlang:get({Target_N66228, '$class'})):put(Target_N66228, erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION'}), This, "start", E) end)(erlang:get({This, logUtil})),
            erlang:error(E)
        end.

% throws Exception
registerAsService(This) ->
        Properties = (fun(Target_N66393) -> (erlang:get({Target_N66393, '$class'})):createHashtable(Target_N66393) end)('StdUtil':getInstance()),
        ServiceRegistration = (fun(Target_N66470) -> (erlang:get({Target_N66470, '$class'})):registerService(Target_N66470, erlang:get(allbinary_java:static_key('AllBinaryPreloaderActivator', 'CRYPT_REGISTRY_NAME')), 'CryptServiceFactory':new(), Properties) end)(erlang:get(allbinary_java:static_key('AllBinaryPreloaderActivator', context))),
        erlang:put({local, ?MODULE, 'N66367', serviceReference}, (erlang:get({ServiceRegistration, '$class'})):getReference(ServiceRegistration)),
        erlang:put({local, ?MODULE, 'N66367', serviceReference}, (fun(Target_N66599) -> (erlang:get({Target_N66599, '$class'})):getServiceReference(Target_N66599, erlang:get(allbinary_java:static_key('AllBinaryPreloaderActivator', 'CRYPT_REGISTRY_NAME'))) end)(erlang:get(allbinary_java:static_key('AllBinaryPreloaderActivator', context)))),
        case (erlang:get({local, ?MODULE, 'N66367', serviceReference}) =:= undefined) of
            true ->
            erlang:error({'Exception', "No Such Service Reference"});
            false -> ok
        end.

% throws Exception
stop(This, Context) ->
        (fun(Target_N66718) -> (erlang:get({Target_N66718, '$class'})):putF(Target_N66718, erlang:get({erlang:get({This, commonStrings}), 'START'}), This, "stop") end)(erlang:get({This, logUtil})).

