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
% package org.allbinary.osgi.service
% import org.allbinary.util.BasicArrayList
% import org.allbinary.util.BasicArrayListD
% import org.osgi.framework.BundleContext
% import org.osgi.framework.ServiceReference
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.osgi.OSGIServiceInterface
% import org.allbinary.osgi.OSGIServiceVisitorInterface
% import org.allbinary.string.CommonStrings

-module('InputAutomationServiceConsumer').
-allbinary_package('org.allbinary.osgi.service').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

init_fields(This) ->
    erlang:put({This, logUtil}, 'LogUtil':getInstance()),
    erlang:put({This, commonStrings}, 'CommonStrings':getInstance()),
    erlang:put({This, osgiServiceUtil}, 'OSGIServiceUtil':getInstance()),
    allbinary_java:init_field(This, registryName, undefined),
    allbinary_java:init_field(This, bundleContext, undefined),
    allbinary_java:init_field(This, osgiServiceVisitorInterface, undefined),
    ok.


new(RegistryName, BundleContext, OsgiServiceVisitorInterface) when (is_list(RegistryName) orelse RegistryName =:= undefined) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, RegistryName, BundleContext, OsgiServiceVisitorInterface),
    This.

'$init'(This, RegistryName, BundleContext, OsgiServiceVisitorInterface) when (is_list(RegistryName) orelse RegistryName =:= undefined) ->
    init_fields(This),
        (erlang:get({This, '$class'})):setRegistryName(This, RegistryName),
        (erlang:get({This, '$class'})):setBundleContext(This, BundleContext),
        (erlang:get({This, '$class'})):setOsgiServiceVisitorInterface(This, OsgiServiceVisitorInterface).

% throws Exception
process(This) ->
        (fun(Target_N66219) -> (erlang:get({Target_N66219, '$class'})):putF(Target_N66219, erlang:get({erlang:get({This, commonStrings}), 'START'}), This, erlang:get({erlang:get({This, commonStrings}), 'PROCESS'})) end)(erlang:get({This, logUtil})),
        Vector = (fun(Target_N66301) -> (erlang:get({Target_N66301, '$class'})):getServicesObjectVector(Target_N66301, (erlang:get({This, '$class'})):getBundleContext(This), (erlang:get({This, '$class'})):getServiceReferences(This)) end)(erlang:get({This, osgiServiceUtil})),
        (fun(Target_N66364) -> (erlang:get({Target_N66364, '$class'})):putF(Target_N66364, allbinary_java:string_concat([allbinary_java:string_concat(["Processing ", (erlang:get({Vector, '$class'})):size(Vector)]), " Services"]), This, erlang:get({erlang:get({This, commonStrings}), 'PROCESS'})) end)(erlang:get({This, logUtil})),
        Size = (erlang:get({Vector, '$class'})):size(Vector),
        erlang:put({local, ?MODULE, 'N66208', osgiServiceInterface}, undefined),
        lists:foreach(fun(Index) ->
            erlang:put({local, ?MODULE, 'N66208', osgiServiceInterface}, (erlang:get({Vector, '$class'})):get(Vector, Index)),
            case (not (fun(Target_N66587) -> (erlang:get({Target_N66587, '$class'})):visit(Target_N66587, erlang:get({local, ?MODULE, 'N66208', osgiServiceInterface})) end)((erlang:get({This, '$class'})):getOsgiServiceVisitorInterface(This))) of
                true ->
                erlang:error({'Exception', allbinary_java:string_concat(["Unable to process service: ", erlang:get({local, ?MODULE, 'N66208', osgiServiceInterface})])});
                false -> ok
            end
        end, lists:seq(0, Size - 1)).

% throws Exception
getServiceReferences(This) ->
        (fun(Target_N66764) -> (erlang:get({Target_N66764, '$class'})):getServiceReferences(Target_N66764, (erlang:get({This, '$class'})):getRegistryName(This), undefined) end)((erlang:get({This, '$class'})):getBundleContext(This)).

getBundleContext(This) ->
        erlang:get({This, bundleContext}).

setBundleContext(This, ABundleContext) ->
        erlang:put({This, bundleContext}, ABundleContext).

getRegistryName(This) ->
        erlang:get({This, registryName}).

setRegistryName(This, RegistryName) when (is_list(RegistryName) orelse RegistryName =:= undefined) ->
        erlang:put({This, registryName}, RegistryName).

getOsgiServiceVisitorInterface(This) ->
        erlang:get({This, osgiServiceVisitorInterface}).

setOsgiServiceVisitorInterface(This, OsgiServiceVisitorInterface) ->
        erlang:put({This, osgiServiceVisitorInterface}, OsgiServiceVisitorInterface).

