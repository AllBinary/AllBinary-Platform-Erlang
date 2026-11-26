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
% package org.allbinary.business.advertisement.campaign
% import java.util.HashMap
% import org.allbinary.business.DynamicObjectData
% import org.allbinary.business.advertisement.AdvertisementsInterface
% import org.allbinary.business.advertisement.search.AdvertisementSearchInterface

-module('AdvertisementCampaign').
-allbinary_package('org.allbinary.business.advertisement.campaign').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
% implements AdvertisementCampaignInterface
-allbinary_implements(['AdvertisementCampaignInterface']).

init_fields(This) ->
    allbinary_java:init_field(This, hashMap, undefined),
    ok.


new(HashMap) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, HashMap),
    This.

'$init'(This, HashMap) ->
    init_fields(This),
        erlang:put({This, hashMap}, HashMap).

getComponent(This) ->
        undefined.

getName(This) ->
        (fun(Target_N65864) -> (erlang:get({Target_N65864, '$class'})):get(Target_N65864, erlang:get({'AdvertisementCampaignData':getInstance(), 'NAME'})) end)(erlang:get({This, hashMap})).

setComponentName(This, Name) when (is_list(Name) orelse Name =:= undefined) ->
        (fun(Target_N65953) -> (erlang:get({Target_N65953, '$class'})):put(Target_N65953, erlang:get(allbinary_java:static_key('DynamicObjectData', 'NAME')), Name) end)(erlang:get({This, hashMap})).

setName(This, Name) when (is_list(Name) orelse Name =:= undefined) ->
        (fun(Target_N66048) -> (erlang:get({Target_N66048, '$class'})):put(Target_N66048, erlang:get({'AdvertisementCampaignData':getInstance(), 'NAME'}), Name) end)(erlang:get({This, hashMap})).

search(This, AdvertisementSearchInterface) ->
        undefined.

