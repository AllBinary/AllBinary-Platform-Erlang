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
% import org.allbinary.logic.StdUtil
% import org.osgi.framework.BundleContext
% import org.osgi.framework.ServiceReference
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.osgi.OSGIServiceInterface

-module('OSGIServiceUtil').
-allbinary_package('org.allbinary.osgi.service').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

static_init() ->
    erlang:put({?MODULE, instance}, 'OSGIServiceUtil':new()),
    ok.

init_fields(This) ->
    erlang:put({This, logUtil}, 'LogUtil':getInstance()),
    ok.


getInstance() ->
        erlang:get(allbinary_java:static_key('OSGIServiceUtil', instance)).

new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    init_fields(This),
        ok.

% throws Exception
getServicesObjectVector(This, BundleContext, ServiceReferences) when (is_tuple(ServiceReferences) orelse ServiceReferences =:= undefined) ->
        Vector = 'BasicArrayListD':new(),
        case (ServiceReferences =/= undefined) of
            true ->
            Size = array:size(ServiceReferences),
            (fun(Target_N66071) -> (erlang:get({Target_N66071, '$class'})):putF(Target_N66071, allbinary_java:string_concat(["Service References: ", Size]), This, "getServicesObjectVector") end)(erlang:get({This, logUtil})),
            lists:foreach(fun(Index) ->
                ServiceReference = array:get(Index, ServiceReferences),
                case (ServiceReference =/= undefined) of
                    true ->
                    OsgiServiceInterface = (erlang:get({BundleContext, '$class'})):getService(BundleContext, ServiceReference),
                    case (OsgiServiceInterface =:= undefined) of
                        true ->
                        erlang:error({'Exception', "No Service For Reference"});
                        false -> ok
                    end,
                    (erlang:get({Vector, '$class'})):add(Vector, OsgiServiceInterface);
                    false -> ok
                end
            end, lists:seq(0, Size - 1));
            false -> ok
        end,
        Vector.

