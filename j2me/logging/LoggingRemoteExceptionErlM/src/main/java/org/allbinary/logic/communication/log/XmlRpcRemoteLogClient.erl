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
% package org.allbinary.logic.communication.log
% import org.allbinary.logic.string.StringUtil
% import java.io.IOException
% import org.apache.xmlrpc.XmlRpcClient
% import org.apache.xmlrpc.XmlRpcException
% import org.allbinary.util.BasicArrayList
% import org.allbinary.util.BasicArrayListD
% import org.allbinary.logic.communication.xmlrpc.XmlRpcAbeClient
% import org.allbinary.logic.system.security.crypt.jcehelper.NoCrypt
% import org.allbinary.logic.system.security.licensing.AbeClientInformationInterface
% import org.allbinary.string.CommonLabels
% import org.allbinary.string.CommonSeps
% import org.allbinary.util.ABHashtable

-module('XmlRpcRemoteLogClient').
-allbinary_package('org.allbinary.logic.communication.log').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['XmlRpcAbeClient']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('XmlRpcAbeClient', Function, Arguments).

init_fields(This) ->
    erlang:put({This, noCrypt}, 'NoCrypt':new()),
    ok.


new(ClientInfo) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, ClientInfo),
    This.

'$init'(This, ClientInfo) ->
        'XmlRpcAbeClient':'$init'(This, ClientInfo, "SSLLogServ.logUtil"),
        init_fields(This).

% throws Exception
get(This, AnyType) ->
        try
        try
            Param = 'BasicArrayListD':new(),
            erlang:put({local, ?MODULE, 'N66063', serverUrl}, (fun(Target_N66133) -> (erlang:get({Target_N66133, '$class'})):getLicenseServer(Target_N66133, (erlang:get({This, '$class'})):getServer(This)) end)((erlang:get({This, '$class'})):getClientInfo(This))),
            Index = allbinary_java:last_index_of(erlang:get({local, ?MODULE, 'N66063', serverUrl}), "/"),
            erlang:put({local, ?MODULE, 'N66063', serverUrl}, allbinary_java:string_concat([string:slice(erlang:get({local, ?MODULE, 'N66063', serverUrl}), 0, ((Index + 1)) - (0)), "logservssl.php"])),
            XmlRpcClient = 'XmlRpcClient':new(erlang:get({local, ?MODULE, 'N66063', serverUrl})),
            (erlang:get({This, '$class'})):setClient(This, XmlRpcClient),
            (erlang:get({XmlRpcClient, '$class'})):setBasicAuthentication(XmlRpcClient, erlang:get({'StringUtil':getInstance(), 'EMPTY_STRING'}), erlang:get({'StringUtil':getInstance(), 'EMPTY_STRING'})),
            Hashtable = AnyType,
            (erlang:get({Param, '$class'})):add(Param, Hashtable),
            Result = (erlang:get({XmlRpcClient, '$class'})):executeWithCrypt(XmlRpcClient, (erlang:get({This, '$class'})):getRemoteMethod(This), Param, erlang:get({This, noCrypt})),
            io:format("~ts~n", [allbinary_java:to_string(allbinary_java:string_concat([(erlang:get({'CommonLabels':getInstance(), 'RESULT_'}) + erlang:get({'CommonSeps':getInstance(), 'NEW_LINE'})), (erlang:get({Result, '$class'})):toString(Result)]))]),
            throw({'$return', Result})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            io:format("~ts~n", [allbinary_java:to_string("IOException Trying Other Servers")]),
            case (not (fun(Target_N66832) -> (erlang:get({Target_N66832, '$class'})):startsWith(Target_N66832, erlang:get(allbinary_java:static_key('XmlRpcAbeClient', 'HOST_NOT_RESOLVED'))) end)(allbinary_java:to_string(E))) of
                true ->
                throw({'$return', (erlang:get({This, '$class'})):tryAnother(This, AnyType)});
                false ->
                erlang:error({'Exception', erlang:get(allbinary_java:static_key('XmlRpcAbeClient', 'HOST_NOT_RESOLVED_MSG'))})
            end
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

