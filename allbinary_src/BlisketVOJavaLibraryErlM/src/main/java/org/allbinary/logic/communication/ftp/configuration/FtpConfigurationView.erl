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
% package org.allbinary.logic.communication.ftp.configuration
% import java.util.HashMap
% import org.allbinary.data.tree.dom.DomNodeHelper
% import org.allbinary.data.tree.dom.DomNodeInterface
% import org.allbinary.data.tree.dom.ModDomHelper
% import org.w3c.dom.Document
% import org.w3c.dom.Node
% import org.w3c.dom.NodeList

-module('FtpConfigurationView').
-allbinary_package('org.allbinary.logic.communication.ftp.configuration').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
% implements DomNodeInterface
-allbinary_implements(['DomNodeInterface']).

init_fields(This) ->
    allbinary_java:init_field(This, ftpConfigurationInterface, undefined),
    ok.


new(Node) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Node),
    This.

'$init'(This, Node) ->
    case lists:keyfind(true, 1, [{(allbinary_java:instance_of(Node, 'FtpConfigurationInterface')), '$ctor_N66388'}, {false, undefined}]) of
        {true, AllBinaryCtor_N65834} -> apply(?MODULE, AllBinaryCtor_N65834, [This, Node]);
        false ->
    init_fields(This),
        (erlang:get({This, '$class'})):setFtpConfigurationInterface(This, 'FtpConfiguration':new()),
        ChileNodeList = (erlang:get({Node, '$class'})):getChildNodes(Node),
        Server = 'DomNodeHelper':getTextNodeValue(erlang:get(allbinary_java:static_key('FtpConfigurationData', 'SERVER')), ChileNodeList),
        (fun(Target_N66000) -> (erlang:get({Target_N66000, '$class'})):setServer(Target_N66000, Server) end)((erlang:get({This, '$class'})):getFtpConfigurationInterface(This)),
        UserName = 'DomNodeHelper':getTextNodeValue(erlang:get(allbinary_java:static_key('FtpConfigurationData', 'USERNAME')), ChileNodeList),
        (fun(Target_N66104) -> (erlang:get({Target_N66104, '$class'})):setUserName(Target_N66104, UserName) end)((erlang:get({This, '$class'})):getFtpConfigurationInterface(This)),
        Password = 'DomNodeHelper':getTextNodeValue(erlang:get(allbinary_java:static_key('FtpConfigurationData', 'PASSWORD')), ChileNodeList),
        (fun(Target_N66208) -> (erlang:get({Target_N66208, '$class'})):setPassword(Target_N66208, Password) end)((erlang:get({This, '$class'})):getFtpConfigurationInterface(This)),
        Path = 'DomNodeHelper':getTextNodeValue(erlang:get(allbinary_java:static_key('FtpConfigurationData', 'PATH')), ChileNodeList),
        (fun(Target_N66312) -> (erlang:get({Target_N66312, '$class'})):setPath(Target_N66312, Path) end)((erlang:get({This, '$class'})):getFtpConfigurationInterface(This))
    end
% no separate public constructor clause for guards already emitted
.

'$ctor_N66388'(This, FtpConfigurationInterface) ->
    init_fields(This),
        (erlang:get({This, '$class'})):setFtpConfigurationInterface(This, FtpConfigurationInterface).


% throws Exception
toXmlNode(This, Document) ->
        FtpConfigurationMapping = 'FtpConfigurationMapping':new((erlang:get({This, '$class'})):getFtpConfigurationInterface(This)),
        HashMap = (erlang:get({FtpConfigurationMapping, '$class'})):toHashMap(FtpConfigurationMapping),
        Node = 'ModDomHelper':createNameValueNodes(Document, erlang:get(allbinary_java:static_key('FtpConfigurationData', 'NAME')), HashMap),
        Node.

getFtpConfigurationInterface(This) ->
        erlang:get({This, ftpConfigurationInterface}).

setFtpConfigurationInterface(This, FtpConfigurationInterface) ->
        erlang:put({This, ftpConfigurationInterface}, FtpConfigurationInterface).

