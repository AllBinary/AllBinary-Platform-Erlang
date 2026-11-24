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
% package org.allbinary.business.context.modules.storefront.statistics.advertisements
% import java.util.HashMap
% import org.allbinary.data.tree.dom.DomNodeInterface
% import org.allbinary.data.tree.dom.ModDomHelper
% import org.w3c.dom.Document
% import org.w3c.dom.Node

-module('StoreFrontAdvertisementsStatisticsView').
-allbinary_package('org.allbinary.business.context.modules.storefront.statistics.advertisements').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
% implements DomNodeInterface
-allbinary_implements(['DomNodeInterface']).

init_fields(This) ->
    allbinary_java:init_field(This, storeFrontAdvertisementsStatisticsInterface, undefined),
    ok.


new(StoreFrontAdvertisementsStatisticsInterface) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    put({This, '$class'}, ?MODULE),
    '$init'(This, StoreFrontAdvertisementsStatisticsInterface),
    This.

'$init'(This, StoreFrontAdvertisementsStatisticsInterface) ->
    init_fields(This),
        put({This, storeFrontAdvertisementsStatisticsInterface}, StoreFrontAdvertisementsStatisticsInterface).

% throws Exception
toXmlNode(This, Document) ->
        HashMap = (get({get({This, storeFrontAdvertisementsStatisticsInterface}), '$class'})):toHashMap(get({This, storeFrontAdvertisementsStatisticsInterface})),
        Node = 'ModDomHelper':createNameValueNodes(Document, get({'StoreFrontAdvertisementsStatisticsData':getInstance(), 'NAME'}), HashMap),
        Node.

