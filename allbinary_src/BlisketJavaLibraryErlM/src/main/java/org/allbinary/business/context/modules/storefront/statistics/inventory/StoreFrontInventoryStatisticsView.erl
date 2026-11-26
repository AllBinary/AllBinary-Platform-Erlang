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
% package org.allbinary.business.context.modules.storefront.statistics.inventory
% import java.util.HashMap
% import org.allbinary.data.tree.dom.DomNodeInterface
% import org.allbinary.data.tree.dom.ModDomHelper
% import org.w3c.dom.Document
% import org.w3c.dom.Node

-module('StoreFrontInventoryStatisticsView').
-allbinary_package('org.allbinary.business.context.modules.storefront.statistics.inventory').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
% implements DomNodeInterface
-allbinary_implements(['DomNodeInterface']).

init_fields(This) ->
    allbinary_java:init_field(This, storeFrontInventoryStatisticsInterface, undefined),
    ok.


new(StoreFrontInventoryStatisticsInterface) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, StoreFrontInventoryStatisticsInterface),
    This.

'$init'(This, StoreFrontInventoryStatisticsInterface) ->
    init_fields(This),
        erlang:put({This, storeFrontInventoryStatisticsInterface}, StoreFrontInventoryStatisticsInterface).

% throws Exception
toXmlNode(This, Document) ->
        HashMap = (fun(Target_N65884) -> (erlang:get({Target_N65884, '$class'})):toHashMap(Target_N65884) end)(erlang:get({This, storeFrontInventoryStatisticsInterface})),
        Node = 'ModDomHelper':createNameValueNodes(Document, erlang:get({'StoreFrontInventoryStatisticsData':getInstance(), 'NAME'}), HashMap),
        Node.

