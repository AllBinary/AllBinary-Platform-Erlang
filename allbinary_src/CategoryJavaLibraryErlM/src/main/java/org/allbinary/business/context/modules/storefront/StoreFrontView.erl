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
    put({This, logUtil}, 'LogUtil':getInstance()),
    allbinary_java:init_field(This, storeFrontInterface, undefined),
    ok.


new(StoreFrontInterface) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    put({This, '$class'}, ?MODULE),
    '$init'(This, StoreFrontInterface),
    This.

'$init'(This, StoreFrontInterface) ->
    init_fields(This),
        case (fun(Target_N66030) -> (get({Target_N66030, '$class'})):contains(Target_N66030, get({'LogConfigTypeFactory':getInstance(), 'VIEW'})) end)(get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
            true ->
            CommonStrings = 'CommonStrings':getInstance(),
            (get({get({This, logUtil}), '$class'})):putF(get({This, logUtil}), allbinary_java:string_concat(["Constructing: StoreFrontView for: ", (get({StoreFrontInterface, '$class'})):getName(StoreFrontInterface)]), This, get({CommonStrings, 'GET_INSTANCE'}));
            false -> ok
        end,
        put({This, storeFrontInterface}, StoreFrontInterface).

% throws Exception
toXmlNode(This, Document) ->
        HashMap = (get({get({This, storeFrontInterface}), '$class'})):toHashMap(get({This, storeFrontInterface})),
        StoreFrontData = 'StoreFrontData':getInstance(),
        (get({HashMap, '$class'})):put(HashMap, get({StoreFrontData, 'CURRENTHOMEHOSTNAME'}), (get({get({This, storeFrontInterface}), '$class'})):getCurrentHomeHostName(get({This, storeFrontInterface}))),
        (get({HashMap, '$class'})):put(HashMap, get({StoreFrontData, 'CURRENTHOMEHOSTNAMEPATH'}), (get({get({This, storeFrontInterface}), '$class'})):getCurrentHomeHostNamePath(get({This, storeFrontInterface}))),
        (get({HashMap, '$class'})):put(HashMap, get({StoreFrontData, 'CURRENTHOSTNAME'}), (get({get({This, storeFrontInterface}), '$class'})):getCurrentHostName(get({This, storeFrontInterface}))),
        (get({HashMap, '$class'})):put(HashMap, get({StoreFrontData, 'CURRENTHOSTNAMEPATH'}), (get({get({This, storeFrontInterface}), '$class'})):getCurrentHostNamePath(get({This, storeFrontInterface}))),
        (get({HashMap, '$class'})):put(HashMap, get(allbinary_java:static_key('BasketData', 'NAME')), (get({get({This, storeFrontInterface}), '$class'})):getBasketName(get({This, storeFrontInterface}))),
        Node = 'ModDomHelper':createNameValueNodes(Document, get({StoreFrontData, 'NAME'}), HashMap),
        Node.

