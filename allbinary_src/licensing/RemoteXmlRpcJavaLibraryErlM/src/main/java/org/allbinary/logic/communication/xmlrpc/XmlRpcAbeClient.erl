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
% package org.allbinary.logic.communication.xmlrpc
% import org.allbinary.game.rand.MyRandomFactory
% import org.allbinary.logic.NullUtil
% import org.allbinary.logic.communication.log.ForcedLogUtil
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.logic.system.security.licensing.AbeClientInformationInterface
% import org.allbinary.string.CommonLabels
% import org.allbinary.string.CommonSeps
% import org.allbinary.string.CommonStrings
% import org.apache.xmlrpc.NullXmlRpcHandler
% import org.apache.xmlrpc.XmlRpcClient
% import org.apache.xmlrpc.XmlRpcHandler

-module('XmlRpcAbeClient').
-allbinary_package('org.allbinary.logic.communication.xmlrpc').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

static_init() ->
    erlang:put({?MODULE, isOnline}, true),
    ok.

init_fields(This) ->
    erlang:put({This, logUtil}, 'LogUtil':getInstance()),
    erlang:put({This, commonStrings}, 'CommonStrings':getInstance()),
    allbinary_java:init_field(This, remoteMethod, undefined),
    allbinary_java:init_field(This, clientInfo, undefined),
    erlang:put({This, client}, erlang:get(allbinary_java:static_key('NullXmlRpcHandler', 'NULL_XML_RPC_HANDLER'))),
    allbinary_java:init_field(This, server, 0),
    allbinary_java:init_field(This, start, 0),
    allbinary_java:init_field(This, maxServers, 0),
    allbinary_java:init_field(This, isDone, false),
    erlang:put({This, 'START_SERVER'}, "Start With Server #"),
    erlang:put({This, 'TRYING'}, "Trying Server #"),
    erlang:put({This, 'SEP'}, erlang:get({'CommonLabels':getInstance(), 'COLON_SEP'})),
    erlang:put({This, 'CLIENT_INFO'}, "Client Info: \n"),
    erlang:put({This, 'RESULT'}, (erlang:get({'CommonLabels':getInstance(), 'RESULT_'}) + erlang:get({'CommonSeps':getInstance(), 'NEW_LINE'}))),
    erlang:put({This, 'INVALID'}, "License data is Invalid Trying Other Servers"),
    erlang:put({This, 'EXCEPTION_IN_CLIENT'}, "Exception in client"),
    erlang:put({This, 'SERVER_REPORTED_ERROR'}, "Server reported error"),
    erlang:put({This, 'UNKNOWN_ERROR'}, "Unknown License Retrieval Failure"),
    erlang:put({This, 'TRYING_OTHER_SERVERS'}, "IOException Trying Other Servers"),
    erlang:put({This, 'HOST_NOT_RESOLVED_MSG'}, "Not Trying Again Since Host Unresolved"),
    erlang:put({This, 'HOST_NOT_RESOLVED'}, "Host is unresolved"),
    erlang:put({This, myRandomFactory}, 'MyRandomFactory':getInstance()),
    ok.


new(ClientInfo, RemoteMethod) when (is_list(RemoteMethod) orelse RemoteMethod =:= undefined) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, ClientInfo, RemoteMethod),
    This.

'$init'(This, ClientInfo, RemoteMethod) when (is_list(RemoteMethod) orelse RemoteMethod =:= undefined) ->
    init_fields(This),
        erlang:put({This, remoteMethod}, RemoteMethod),
        erlang:put({This, clientInfo}, ClientInfo),
        case ((erlang:get({ClientInfo, '$class'})):getNumberOfLicenseServers(ClientInfo) > 1) of
            true ->
            erlang:put({This, maxServers}, ((erlang:get({ClientInfo, '$class'})):getNumberOfLicenseServers(ClientInfo) - 2)),
            erlang:put({This, start}, ((fun(Target_N67112) -> (erlang:get({Target_N67112, '$class'})):getAbsoluteNextInt(Target_N67112, erlang:get({This, maxServers})) end)(erlang:get({This, myRandomFactory})) + 1));
            false ->
            case ((erlang:get({ClientInfo, '$class'})):getNumberOfLicenseServers(ClientInfo) =:= 1) of
            true ->
            erlang:put({This, maxServers}, 0),
            erlang:put({This, start}, 0);
            false -> ok
        end
        end,
        erlang:put({This, isDone}, false),
        erlang:put({This, server}, erlang:get({This, start})),
        StringBuffer = 'StringMaker':new(),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({This, 'START_SERVER'})),
        (erlang:get({StringBuffer, '$class'})):appendint(StringBuffer, (erlang:get({This, '$class'})):getServer(This)),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({This, 'SEP'})),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, (erlang:get({ClientInfo, '$class'})):getLicenseServer(ClientInfo, (erlang:get({This, '$class'})):getServer(This))),
        (fun(Target_N67418) -> (erlang:get({Target_N67418, '$class'})):putF(Target_N67418, (erlang:get({StringBuffer, '$class'})):toString(StringBuffer), This, erlang:get({erlang:get({This, commonStrings}), 'CONSTRUCTOR'})) end)(erlang:get({This, logUtil})).

% throws Exception
get(This, AnyType) ->
        'ForcedLogUtil':log(erlang:get({erlang:get({This, commonStrings}), 'NOT_IMPLEMENTED'}), This),
        erlang:get({'NullUtil':getInstance(), 'NULL_OBJECT'}).

% throws Exception
tryAnother(This, AnyType) ->
        try
        case ((erlang:get({This, '$class'})):getServer(This) < (erlang:get({This, '$class'})):getMaxServers(This)) of
            true ->
            (erlang:get({This, '$class'})):setServer(This, ((erlang:get({This, '$class'})):getServer(This) + 1));
            false ->
            (erlang:get({This, '$class'})):setServer(This, 0)
        end,
        case (((erlang:get({This, '$class'})):getServer(This) =/= (erlang:get({This, '$class'})):getStart(This)) andalso (not (erlang:get({This, '$class'})):isIsDone(This))) of
            true ->
            throw({'$return', (erlang:get({This, '$class'})):get(This, AnyType)});
            false ->
            (erlang:get({This, '$class'})):setIsDone(This, true)
        end,
        erlang:error({'Exception', "Tried All Servers But Still Failed"})
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

getClientInfo(This) ->
        erlang:get({This, clientInfo}).

getClient(This) ->
        erlang:get({This, client}).

setClient(This, Client) ->
        erlang:put({This, client}, Client).

getServer(This) ->
        erlang:get({This, server}).

setServer(This, Server) when is_integer(Server) ->
        erlang:put({This, server}, Server).

getStart(This) ->
        erlang:get({This, start}).

setStart(This, Start) when is_integer(Start) ->
        erlang:put({This, start}, Start).

getMaxServers(This) ->
        erlang:get({This, maxServers}).

setMaxServers(This, MaxServers) when is_integer(MaxServers) ->
        erlang:put({This, maxServers}, MaxServers).

isIsDone(This) ->
        erlang:get({This, isDone}).

setIsDone(This, IsDone) when is_boolean(IsDone) ->
        erlang:put({This, isDone}, IsDone).

getRemoteMethod(This) ->
        erlang:get({This, remoteMethod}).

