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
% package org.allbinary.game.score.remote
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
% import org.allbinary.util.ABHashtable
% import org.apache.xmlrpc.XmlRpcClient
% import org.apache.xmlrpc.XmlRpcException

-module('XmlRpcRemoteHighScoresClient').
-allbinary_package('org.allbinary.game.score.remote').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['XmlRpcAbeClient']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('XmlRpcAbeClient', Function, Arguments).

init_fields(This) ->
    erlang:put({This, logUtil}, 'LogUtil':getInstance()),
    allbinary_java:init_field(This, page, undefined),
    ok.


new(ClientInfo, Page, RemoteMethod) when (is_list(Page) orelse Page =:= undefined), (is_list(RemoteMethod) orelse RemoteMethod =:= undefined) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, ClientInfo, Page, RemoteMethod),
    This.

'$init'(This, ClientInfo, Page, RemoteMethod) when (is_list(Page) orelse Page =:= undefined), (is_list(RemoteMethod) orelse RemoteMethod =:= undefined) ->
        'XmlRpcAbeClient':'$init'(This, ClientInfo, RemoteMethod),
        init_fields(This),
        erlang:put({This, page}, Page),
        (erlang:get({This, '$class'})):setServer(This, 0).

% throws Exception
get(This, AnyType, CryptInterface) ->
        try
        try
            Param = 'BasicArrayListD':new(),
            erlang:put({local, ?MODULE, 'N66218', serverUrl}, (fun(Target_N66284) -> (erlang:get({Target_N66284, '$class'})):getLicenseServer(Target_N66284, (erlang:get({This, '$class'})):getServer(This)) end)((erlang:get({This, '$class'})):getClientInfo(This))),
            Index = allbinary_java:last_index_of(erlang:get({local, ?MODULE, 'N66218', serverUrl}), $/),
            erlang:put({local, ?MODULE, 'N66218', serverUrl}, allbinary_java:string_concat([string:slice(erlang:get({local, ?MODULE, 'N66218', serverUrl}), 0, ((Index + 1)) - (0)), erlang:get({This, page})])),
            StringBuffer = 'StringMaker':new(),
            (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get(allbinary_java:static_key('XmlRpcAbeClient', 'TRYING'))),
            (erlang:get({StringBuffer, '$class'})):appendint(StringBuffer, trunc((erlang:get({This, '$class'})):getServer(This))),
            (erlang:get({StringBuffer, '$class'})):append(StringBuffer, 'SEP'),
            (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({local, ?MODULE, 'N66218', serverUrl})),
            (fun(Target_N66618) -> (erlang:get({Target_N66618, '$class'})):putF(Target_N66618, (erlang:get({StringBuffer, '$class'})):toString(StringBuffer), This, erlang:get({erlang:get({This, commonStrings}), 'GET'})) end)(erlang:get({This, logUtil})),
            XmlRpcClient = 'XmlRpcClient':new(erlang:get({local, ?MODULE, 'N66218', serverUrl})),
            (erlang:get({This, '$class'})):setClient(This, XmlRpcClient),
            (erlang:get({XmlRpcClient, '$class'})):setBasicAuthentication(XmlRpcClient, erlang:get({'StringUtil':getInstance(), 'EMPTY_STRING'}), erlang:get({'StringUtil':getInstance(), 'EMPTY_STRING'})),
            Hashtable = AnyType,
            (fun(Target_N66929) -> (erlang:get({Target_N66929, '$class'})):putF(Target_N66929, allbinary_java:string_concat([erlang:get(allbinary_java:static_key('XmlRpcAbeClient', 'CLIENT_INFO')), (erlang:get({Hashtable, '$class'})):toString(Hashtable)]), This, erlang:get({erlang:get({This, commonStrings}), 'GET'})) end)(erlang:get({This, logUtil})),
            (erlang:get({Param, '$class'})):add(Param, Hashtable),
            Result = (erlang:get({XmlRpcClient, '$class'})):executeWithCrypt(XmlRpcClient, (erlang:get({This, '$class'})):getRemoteMethod(This), Param, CryptInterface),
            (fun(Target_N67122) -> (erlang:get({Target_N67122, '$class'})):putF(Target_N67122, allbinary_java:string_concat([erlang:get(allbinary_java:static_key('XmlRpcAbeClient', 'RESULT')), (erlang:get({Result, '$class'})):toString(Result)]), This, erlang:get({erlang:get({This, commonStrings}), 'GET'})) end)(erlang:get({This, logUtil})),
            erlang:put({This, isOnline}, true),
            throw({'$return', Result})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            (fun(Target_N67252) -> (erlang:get({Target_N67252, '$class'})):put(Target_N67252, (erlang:get(allbinary_java:static_key('XmlRpcAbeClient', 'TRYING_OTHER_SERVERS')) + (fun(Target_N67284) -> (erlang:get({Target_N67284, '$class'})):getStackTrace(Target_N67284, E) end)('ExceptionUtil':getInstance())), This, erlang:get({erlang:get({This, commonStrings}), 'GET'}), E) end)(erlang:get({This, logUtil})),
            case (not (fun(Target_N67364) -> (erlang:get({Target_N67364, '$class'})):startsWith(Target_N67364, erlang:get(allbinary_java:static_key('XmlRpcAbeClient', 'HOST_NOT_RESOLVED'))) end)(allbinary_java:to_string(E))) of
                true ->
                throw({'$return', (erlang:get({This, '$class'})):tryAnother(This, AnyType)});
                false ->
                erlang:error({'Exception', erlang:get(allbinary_java:static_key('XmlRpcAbeClient', 'HOST_NOT_RESOLVED_MSG'))})
            end
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

