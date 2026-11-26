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
% package org.allbinary.business.advertisement
% import org.allbinary.business.advertisement.image.AdvertisementImageInterface
% import org.allbinary.business.advertisement.product.AdvertisementProductInterface
% import org.allbinary.business.advertisement.thumbnail.AdvertisementThumbnailInterface
% import org.allbinary.business.user.commerce.money.Money
% import org.allbinary.logic.control.contraints.display.browser.DisplayInBrowserContraintsInterface

-module('Advertisement').
-allbinary_package('org.allbinary.business.advertisement').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
% implements AdvertisementInterface
-allbinary_implements(['AdvertisementInterface']).

init_fields(This) ->
    allbinary_java:init_field(This, artist, undefined),
    allbinary_java:init_field(This, artistLink, undefined),
    allbinary_java:init_field(This, title, undefined),
    allbinary_java:init_field(This, dateAdded, undefined),
    allbinary_java:init_field(This, directory, undefined),
    allbinary_java:init_field(This, framedLink, undefined),
    allbinary_java:init_field(This, rank, 0),
    allbinary_java:init_field(This, listPrice, undefined),
    allbinary_java:init_field(This, ourPrice, undefined),
    allbinary_java:init_field(This, image, undefined),
    allbinary_java:init_field(This, product, undefined),
    allbinary_java:init_field(This, thumbnail, undefined),
    allbinary_java:init_field(This, displayInBrowserContraintsInterface, undefined),
    ok.


new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    init_fields(This),
        erlang:put({This, displayInBrowserContraintsInterface}, undefined).

getArtist(This) ->
        erlang:get({This, artist}).

setArtist(This, Artist) when (is_list(Artist) orelse Artist =:= undefined) ->
        erlang:put({This, artist}, Artist).

getArtistLink(This) ->
        erlang:get({This, artistLink}).

setArtistLink(This, ArtistLink) when (is_list(ArtistLink) orelse ArtistLink =:= undefined) ->
        erlang:put({This, artistLink}, ArtistLink).

getTitle(This) ->
        erlang:get({This, title}).

setTitle(This, Title) when (is_list(Title) orelse Title =:= undefined) ->
        erlang:put({This, title}, Title).

getDateAdded(This) ->
        erlang:get({This, dateAdded}).

setDateAdded(This, DateAdded) when (is_list(DateAdded) orelse DateAdded =:= undefined) ->
        erlang:put({This, dateAdded}, DateAdded).

getDirectory(This) ->
        erlang:get({This, directory}).

setDirectory(This, Directory) when (is_list(Directory) orelse Directory =:= undefined) ->
        erlang:put({This, directory}, Directory).

getFramedLink(This) ->
        erlang:get({This, framedLink}).

setFramedLink(This, FramedLink) when (is_list(FramedLink) orelse FramedLink =:= undefined) ->
        erlang:put({This, framedLink}, FramedLink).

getListPrice(This) ->
        erlang:get({This, listPrice}).

setListPrice(This, ListPrice) ->
        erlang:put({This, listPrice}, ListPrice).

getOurPrice(This) ->
        erlang:get({This, ourPrice}).

setOurPrice(This, OurPrice) ->
        erlang:put({This, ourPrice}, OurPrice).

getRank(This) ->
        erlang:get({This, rank}).

setRank(This, Rank) when is_integer(Rank) ->
        erlang:put({This, rank}, Rank).

getImage(This) ->
        erlang:get({This, image}).

setImage(This, Image) ->
        erlang:put({This, image}, Image).

getProduct(This) ->
        erlang:get({This, product}).

setProduct(This, Product) ->
        erlang:put({This, product}, Product).

getThumbnail(This) ->
        erlang:get({This, thumbnail}).

setThumbnail(This, Thumbnail) ->
        erlang:put({This, thumbnail}, Thumbnail).

getDisplayInBrowserContraintsInterface(This) ->
        erlang:get({This, displayInBrowserContraintsInterface}).

