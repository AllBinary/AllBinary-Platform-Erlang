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
% package org.allbinary.logic.system.security.licensing.client
% import org.allbinary.logic.string.StringUtil
% import java.io.IOException
% import org.allbinary.util.BasicArrayList
% import org.allbinary.util.BasicArrayListD
% import org.allbinary.init.crypt.jcehelper.CryptInterface
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.logic.communication.xmlrpc.XmlRpcAbeClient
% import org.allbinary.logic.java.exception.ExceptionUtil
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.logic.system.security.licensing.AbeClientInformationInterface
% import org.allbinary.logic.system.security.licensing.AbeClientLicense
% import org.allbinary.logic.system.security.licensing.AbeLicenseInterface
% import org.allbinary.string.CommonLabels
% import org.allbinary.util.ABHashtable
% import org.apache.xmlrpc.XmlRpcClient
% import org.apache.xmlrpc.XmlRpcException

-module('XmlRpcAbeLicenseRetrievalClient').
-allbinary_package('org.allbinary.logic.system.security.licensing.client').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['XmlRpcAbeClient']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('XmlRpcAbeClient', Function, Arguments).

init_fields(This) ->
    erlang:put({This, logUtil}, 'LogUtil':getInstance()),
    ok.


new(ClientInfo) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, ClientInfo),
    This.

'$init'(This, ClientInfo) ->
        'XmlRpcAbeClient':'$init'(This, ClientInfo, "LicServ.getLicense"),
        init_fields(This).

% throws Exception
get(This, AnyType, CryptInterface) ->
        try
        try
            Server = (fun(Target_N66245) -> (erlang:get({Target_N66245, '$class'})):getLicenseServer(Target_N66245, (erlang:get({This, '$class'})):getServer(This)) end)((erlang:get({This, '$class'})):getClientInfo(This)),
            StringBuffer = 'StringMaker':new(),
            (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get(allbinary_java:static_key('XmlRpcAbeClient', 'TRYING'))),
            (erlang:get({StringBuffer, '$class'})):appendint(StringBuffer, trunc((erlang:get({This, '$class'})):getServer(This))),
            (erlang:get({StringBuffer, '$class'})):append(StringBuffer, 'SEP'),
            (erlang:get({StringBuffer, '$class'})):append(StringBuffer, Server),
            (fun(Target_N66471) -> (erlang:get({Target_N66471, '$class'})):putF(Target_N66471, allbinary_java:string_concat([erlang:get({'CommonLabels':getInstance(), 'START_LABEL'}), (erlang:get({StringBuffer, '$class'})):toString(StringBuffer)]), This, erlang:get({erlang:get({This, commonStrings}), 'GET'})) end)(erlang:get({This, logUtil})),
            Param = 'BasicArrayListD':new(),
            XmlRpcClient = 'XmlRpcClient':new(Server),
            (erlang:get({This, '$class'})):setClient(This, XmlRpcClient),
            (erlang:get({XmlRpcClient, '$class'})):setBasicAuthentication(XmlRpcClient, erlang:get({'StringUtil':getInstance(), 'EMPTY_STRING'}), erlang:get({'StringUtil':getInstance(), 'EMPTY_STRING'})),
            Hashtable = (fun(Target_N66783) -> (erlang:get({Target_N66783, '$class'})):toHashtable(Target_N66783) end)((erlang:get({This, '$class'})):getClientInfo(This)),
            (fun(Target_N66840) -> (erlang:get({Target_N66840, '$class'})):putF(Target_N66840, allbinary_java:string_concat([erlang:get(allbinary_java:static_key('XmlRpcAbeClient', 'CLIENT_INFO')), (erlang:get({Hashtable, '$class'})):toString(Hashtable)]), This, erlang:get({erlang:get({This, commonStrings}), 'GET'})) end)(erlang:get({This, logUtil})),
            (erlang:get({Param, '$class'})):add(Param, Hashtable),
            Result = (erlang:get({XmlRpcClient, '$class'})):executeWithCrypt(XmlRpcClient, (erlang:get({This, '$class'})):getRemoteMethod(This), Param, CryptInterface),
            (fun(Target_N67040) -> (erlang:get({Target_N67040, '$class'})):putF(Target_N67040, allbinary_java:string_concat([erlang:get(allbinary_java:static_key('XmlRpcAbeClient', 'RESULT')), (erlang:get({Result, '$class'})):toString(Result)]), This, erlang:get({erlang:get({This, commonStrings}), 'GET'})) end)(erlang:get({This, logUtil})),
            ResultHashtable = Result,
            case (not 'AbeClientLicense':hasRequiredKeys(ResultHashtable)) of
                true ->
                (fun(Target_N67257) -> (erlang:get({Target_N67257, '$class'})):putF(Target_N67257, erlang:get(allbinary_java:static_key('XmlRpcAbeClient', 'INVALID')), This, erlang:get({erlang:get({This, commonStrings}), 'GET'})) end)(erlang:get({This, logUtil})),
                throw({'$return', (erlang:get({This, '$class'})):tryAnother(This, AnyType)});
                false -> ok
            end,
            AbeLicenseInterface = 'AbeClientLicense':new(ResultHashtable),
            (fun(Target_N67407) -> (erlang:get({Target_N67407, '$class'})):putF(Target_N67407, allbinary_java:string_concat([erlang:get({erlang:get({This, commonStrings}), 'END'}), (erlang:get({StringBuffer, '$class'})):toString(StringBuffer)]), This, erlang:get({erlang:get({This, commonStrings}), 'GET'})) end)(erlang:get({This, logUtil})),
            erlang:put({This, isOnline}, true),
            throw({'$return', AbeLicenseInterface})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            (fun(Target_N67548) -> (erlang:get({Target_N67548, '$class'})):put(Target_N67548, erlang:get(allbinary_java:static_key('XmlRpcAbeClient', 'EXCEPTION_IN_CLIENT')), This, erlang:get({erlang:get({This, commonStrings}), 'GET'}), E) end)(erlang:get({This, logUtil})),
            (fun(Target_N67616) -> (erlang:get({Target_N67616, '$class'})):putF(Target_N67616, (erlang:get(allbinary_java:static_key('XmlRpcAbeClient', 'TRYING_OTHER_SERVERS')) + (fun(Target_N67648) -> (erlang:get({Target_N67648, '$class'})):getStackTrace(Target_N67648, E) end)('ExceptionUtil':getInstance())), This, erlang:get({erlang:get({This, commonStrings}), 'GET'})) end)(erlang:get({This, logUtil})),
            case (not (fun(Target_N67720) -> (erlang:get({Target_N67720, '$class'})):startsWith(Target_N67720, erlang:get(allbinary_java:static_key('XmlRpcAbeClient', 'HOST_NOT_RESOLVED'))) end)(allbinary_java:to_string(E))) of
                true ->
                throw({'$return', (erlang:get({This, '$class'})):tryAnother(This, AnyType)});
                false ->
                erlang:put({This, isOnline}, false),
                erlang:error({'Exception', erlang:get(allbinary_java:static_key('XmlRpcAbeClient', 'HOST_NOT_RESOLVED_MSG'))})
            end
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

