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
% package org.allbinary.business.advertisement.area
% import java.util.HashMap
% import org.allbinary.business.advertisement.campaign.AdvertisementCampaignData
% import org.allbinary.business.context.modules.storefront.StoreFrontData
% import org.allbinary.data.tree.dom.document.DomDocumentHelper
% import org.w3c.dom.Document

-module('AdvertisementArea').
-allbinary_package('org.allbinary.business.advertisement.area').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
% implements AdvertisementAreaInterface
-allbinary_implements(['AdvertisementAreaInterface']).

init_fields(This) ->
    allbinary_java:init_field(This, name, undefined),
    allbinary_java:init_field(This, storeName, undefined),
    allbinary_java:init_field(This, description, undefined),
    allbinary_java:init_field(This, advertisementAreaConstraintsInterface, undefined),
    allbinary_java:init_field(This, campaign, undefined),
    ok.


new(HashMap) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, HashMap),
    This.

'$init'(This, HashMap) ->
    init_fields(This),
        erlang:put({This, name}, (erlang:get({HashMap, '$class'})):get(HashMap, erlang:get({'AdvertisementAreaData':getInstance(), 'NAME'}))),
        erlang:put({This, storeName}, (erlang:get({HashMap, '$class'})):get(HashMap, erlang:get({'StoreFrontData':getInstance(), 'NAME'}))),
        erlang:put({This, description}, (erlang:get({HashMap, '$class'})):get(HashMap, erlang:get({'AdvertisementAreaData':getInstance(), 'DESCRIPTION'}))),
        ConstraintsDomString = (erlang:get({HashMap, '$class'})):get(HashMap, erlang:get({'AdvertisementAreaData':getInstance(), 'CONSTRAINTS'})),
        Document = 'DomDocumentHelper':create(ConstraintsDomString),
        erlang:put({This, advertisementAreaConstraintsInterface}, 'AdvertisementAreaConstraints':new(Document)),
        erlang:put({This, campaign}, (erlang:get({HashMap, '$class'})):get(HashMap, erlang:get({'AdvertisementCampaignData':getInstance(), 'NAME'}))).

getName(This) ->
        erlang:get({This, name}).

getStoreName(This) ->
        erlang:get({This, storeName}).

getDescription(This) ->
        erlang:get({This, description}).

getConstraints(This) ->
        erlang:get({This, advertisementAreaConstraintsInterface}).

getCampaign(This) ->
        erlang:get({This, campaign}).

setName(This, Name) when (is_list(Name) orelse Name =:= undefined) ->
        erlang:put({This, name}, Name).

setStoreName(This, StoreName) when (is_list(StoreName) orelse StoreName =:= undefined) ->
        erlang:put({This, storeName}, StoreName).

setDescription(This, Description) when (is_list(Description) orelse Description =:= undefined) ->
        erlang:put({This, description}, Description).

setConstraints(This, AdvertisementConstraintsInterface) ->
        erlang:put({This, advertisementAreaConstraintsInterface}, erlang:get({This, advertisementAreaConstraintsInterface})).

setCampaign(This, Campaign) when (is_list(Campaign) orelse Campaign =:= undefined) ->
        erlang:put({This, campaign}, Campaign).

