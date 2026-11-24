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
    put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    init_fields(This),
        put({This, displayInBrowserContraintsInterface}, undefined).

getArtist(This) ->
        get({This, artist}).

setArtist(This, Artist) when (is_list(Artist) orelse Artist =:= undefined) ->
        put({This, artist}, Artist).

getArtistLink(This) ->
        get({This, artistLink}).

setArtistLink(This, ArtistLink) when (is_list(ArtistLink) orelse ArtistLink =:= undefined) ->
        put({This, artistLink}, ArtistLink).

getTitle(This) ->
        get({This, title}).

setTitle(This, Title) when (is_list(Title) orelse Title =:= undefined) ->
        put({This, title}, Title).

getDateAdded(This) ->
        get({This, dateAdded}).

setDateAdded(This, DateAdded) when (is_list(DateAdded) orelse DateAdded =:= undefined) ->
        put({This, dateAdded}, DateAdded).

getDirectory(This) ->
        get({This, directory}).

setDirectory(This, Directory) when (is_list(Directory) orelse Directory =:= undefined) ->
        put({This, directory}, Directory).

getFramedLink(This) ->
        get({This, framedLink}).

setFramedLink(This, FramedLink) when (is_list(FramedLink) orelse FramedLink =:= undefined) ->
        put({This, framedLink}, FramedLink).

getListPrice(This) ->
        get({This, listPrice}).

setListPrice(This, ListPrice) ->
        put({This, listPrice}, ListPrice).

getOurPrice(This) ->
        get({This, ourPrice}).

setOurPrice(This, OurPrice) ->
        put({This, ourPrice}, OurPrice).

getRank(This) ->
        get({This, rank}).

setRank(This, Rank) when is_integer(Rank) ->
        put({This, rank}, Rank).

getImage(This) ->
        get({This, image}).

setImage(This, Image) ->
        put({This, image}, Image).

getProduct(This) ->
        get({This, product}).

setProduct(This, Product) ->
        put({This, product}, Product).

getThumbnail(This) ->
        get({This, thumbnail}).

setThumbnail(This, Thumbnail) ->
        put({This, thumbnail}, Thumbnail).

getDisplayInBrowserContraintsInterface(This) ->
        get({This, displayInBrowserContraintsInterface}).

