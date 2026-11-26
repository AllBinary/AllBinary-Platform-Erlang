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
% package org.allbinary.business.context.modules.storefront
% import java.util.HashMap
% import org.allbinary.business.user.commerce.inventory.basket.BasketData
% import org.allbinary.data.tree.dom.DomNodeInterface
% import org.allbinary.data.tree.dom.ModDomHelper
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.string.CommonStrings
% import org.w3c.dom.Document
% import org.w3c.dom.Node
% import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory
% import org.allbinary.logic.communication.log.config.type.LogConfigTypes

-module('StoreFrontView').
-allbinary_package('org.allbinary.business.context.modules.storefront').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
% implements DomNodeInterface
-allbinary_implements(['DomNodeInterface']).

init_fields(This) ->
    erlang:put({This, logUtil}, 'LogUtil':getInstance()),
    allbinary_java:init_field(This, storeFrontInterface, undefined),
    ok.


new(StoreFrontInterface) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, StoreFrontInterface),
    This.

'$init'(This, StoreFrontInterface) ->
    init_fields(This),
        case (fun(Target_N66030) -> (erlang:get({Target_N66030, '$class'})):contains(Target_N66030, erlang:get({'LogConfigTypeFactory':getInstance(), 'VIEW'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
            true ->
            CommonStrings = 'CommonStrings':getInstance(),
            (fun(Target_N66139) -> (erlang:get({Target_N66139, '$class'})):putF(Target_N66139, allbinary_java:string_concat(["Constructing: StoreFrontView for: ", (erlang:get({StoreFrontInterface, '$class'})):getName(StoreFrontInterface)]), This, erlang:get({CommonStrings, 'GET_INSTANCE'})) end)(erlang:get({This, logUtil}));
            false -> ok
        end,
        erlang:put({This, storeFrontInterface}, StoreFrontInterface).

% throws Exception
toXmlNode(This, Document) ->
        HashMap = (fun(Target_N66290) -> (erlang:get({Target_N66290, '$class'})):toHashMap(Target_N66290) end)(erlang:get({This, storeFrontInterface})),
        StoreFrontData = 'StoreFrontData':getInstance(),
        (erlang:get({HashMap, '$class'})):put(HashMap, erlang:get({StoreFrontData, 'CURRENTHOMEHOSTNAME'}), (fun(Target_N66404) -> (erlang:get({Target_N66404, '$class'})):getCurrentHomeHostName(Target_N66404) end)(erlang:get({This, storeFrontInterface}))),
        (erlang:get({HashMap, '$class'})):put(HashMap, erlang:get({StoreFrontData, 'CURRENTHOMEHOSTNAMEPATH'}), (fun(Target_N66462) -> (erlang:get({Target_N66462, '$class'})):getCurrentHomeHostNamePath(Target_N66462) end)(erlang:get({This, storeFrontInterface}))),
        (erlang:get({HashMap, '$class'})):put(HashMap, erlang:get({StoreFrontData, 'CURRENTHOSTNAME'}), (fun(Target_N66520) -> (erlang:get({Target_N66520, '$class'})):getCurrentHostName(Target_N66520) end)(erlang:get({This, storeFrontInterface}))),
        (erlang:get({HashMap, '$class'})):put(HashMap, erlang:get({StoreFrontData, 'CURRENTHOSTNAMEPATH'}), (fun(Target_N66578) -> (erlang:get({Target_N66578, '$class'})):getCurrentHostNamePath(Target_N66578) end)(erlang:get({This, storeFrontInterface}))),
        (erlang:get({HashMap, '$class'})):put(HashMap, erlang:get(allbinary_java:static_key('BasketData', 'NAME')), (fun(Target_N66636) -> (erlang:get({Target_N66636, '$class'})):getBasketName(Target_N66636) end)(erlang:get({This, storeFrontInterface}))),
        Node = 'ModDomHelper':createNameValueNodes(Document, erlang:get({StoreFrontData, 'NAME'}), HashMap),
        Node.

