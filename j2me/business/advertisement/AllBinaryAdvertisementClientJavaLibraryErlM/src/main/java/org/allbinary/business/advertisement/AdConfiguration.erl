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
% import org.allbinary.direction.Direction
% import org.allbinary.game.state.GameState

-module('AdConfiguration').
-allbinary_package('org.allbinary.business.advertisement').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

init_fields(This) ->
    allbinary_java:init_field(This, 'INNERACTIVE', undefined),
    allbinary_java:init_field(This, 'LEADBOLT', undefined),
    allbinary_java:init_field(This, 'ADMOB', undefined),
    ok.


new(AdvertIdArray) when (is_tuple(AdvertIdArray) orelse AdvertIdArray =:= undefined) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, AdvertIdArray),
    This.

'$init'(This, AdvertIdArray) when (is_tuple(AdvertIdArray) orelse AdvertIdArray =:= undefined) ->
    init_fields(This),
        erlang:put({This, 'INNERACTIVE'}, array:get(0, AdvertIdArray)),
        erlang:put({This, 'ADMOB'}, array:get(1, AdvertIdArray)),
        erlang:put({This, 'LEADBOLT'}, array:get(2, AdvertIdArray)).

getValidAdSpots(This) ->
        array:new(0, {default, undefined}).

process(This, GameState) ->
        ok.

processDemo(This, State) when is_integer(State) ->
        ok.

setShowAds(This) ->
        ok.

setToggleAds(This, ShowAds) when is_boolean(ShowAds) ->
        ok.

isShowAds(This) ->
        true.

