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
% import org.allbinary.util.BasicArrayList
% import org.allbinary.util.BasicArrayListD
% import org.allbinary.business.advertisement.AdvertisementInterface
% import org.allbinary.business.advertisement.AdvertisementsInterface
% import org.allbinary.business.advertisement.search.AdvertisementSearchInterface

-module('AdvertisementCampaigns').
-allbinary_package('org.allbinary.business.advertisement.campaign').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
% implements AdvertisementCampaignsInterface
-allbinary_implements(['AdvertisementCampaignsInterface']).

init_fields(This) ->
    allbinary_java:init_field(This, advertisementsVector, undefined),
    ok.


new(Vector) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Vector),
    This.

'$init'(This, Vector) ->
    init_fields(This),
        erlang:put({This, advertisementsVector}, erlang:get({This, advertisementsVector})).

add(This, AdvertisementInterface) ->
        (fun(Target_N65858) -> (erlang:get({Target_N65858, '$class'})):add(Target_N65858, AdvertisementInterface) end)(erlang:get({This, advertisementsVector})).

get(This, Index) when is_integer(Index) ->
        (fun(Target_N65940) -> (erlang:get({Target_N65940, '$class'})):get(Target_N65940, Index) end)(erlang:get({This, advertisementsVector})).

size(This) ->
        (fun(Target_N66029) -> (erlang:get({Target_N66029, '$class'})):size(Target_N66029) end)(erlang:get({This, advertisementsVector})).

isEnabled(This) ->
        true.

search(This, AdvertisementSearchInterface) ->
        undefined.

