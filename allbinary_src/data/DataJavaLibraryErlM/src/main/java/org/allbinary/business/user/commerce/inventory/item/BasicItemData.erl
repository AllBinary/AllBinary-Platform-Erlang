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
% package org.allbinary.business.user.commerce.inventory.item

-module('BasicItemData').
-allbinary_package('org.allbinary.business.user.commerce.inventory.item').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

static_init() ->
    erlang:put({?MODULE, instance}, 'BasicItemData':new()),
    ok.

init_fields(This) ->
    erlang:put({This, 'ITEM'}, "BASICITEM"),
    erlang:put({This, 'TOTAL'}, "BASICITEM_TOTAL"),
    erlang:put({This, 'ID'}, "BASICITEM_ID"),
    erlang:put({This, 'NUMBER'}, "BASICITEM_NUMBER"),
    erlang:put({This, 'INBASKETS'}, "BASICITEM_IN_BASKETS"),
    erlang:put({This, 'WEIGHT'}, "BASICITEM_WEIGHT"),
    erlang:put({This, 'NEWORUSED'}, "BASICITEM_NEW_OR_USED"),
    erlang:put({This, 'SUMMARY'}, "BASICITEM_SUMMARY"),
    erlang:put({This, 'DISTRIBUTOR'}, "BASICITEM_DISTRIBUTOR"),
    erlang:put({This, 'IDUSEDBYDISTRIBUTOR'}, "BASICITEM_IDUSEDBYDISTRIBUTOR"),
    erlang:put({This, 'PRODUCEDBY'}, "BASICITEM_PRODUCEDBY"),
    erlang:put({This, 'PRODUCTIONDATE'}, "BASICITEM_PRODUCTIONDATE"),
    erlang:put({This, 'STARTPRODUCTIONDATE'}, "BASICITEM_STARTPRODUCTIONDATE"),
    erlang:put({This, 'DESCRIPTION'}, "BASICITEM_DESCRIPTION"),
    erlang:put({This, 'KEYWORDS'}, "BASICITEM_KEYWORDS"),
    erlang:put({This, 'CATEGORY'}, "BASICITEM_CATEGORY"),
    erlang:put({This, 'TYPE'}, "BASICITEM_TYPE"),
    erlang:put({This, 'IMAGE'}, "BASICITEM_IMG"),
    erlang:put({This, 'SMALLIMAGE'}, "BASICITEM_SMALL_IMG"),
    erlang:put({This, 'MEDIUMIMAGE'}, "BASICITEM_MEDIUM_IMG"),
    erlang:put({This, 'LARGEIMAGE'}, "BASICITEM_LARGE_IMG"),
    erlang:put({This, 'PRICE'}, "BASICITEM_PRICE"),
    erlang:put({This, 'COMMENT'}, "BASICITEM_COMMENT"),
    erlang:put({This, 'CUSTOMS'}, "BASICITEM_CUSTOMS"),
    erlang:put({This, 'DOWNLOADS'}, "BASICITEM_DOWNLOADS"),
    erlang:put({This, 'GROUPS'}, "BASICITEM_GROUPS"),
    erlang:put({This, 'OPTIONS'}, "BASICITEM_OPTIONS"),
    erlang:put({This, 'PERMISSIONS'}, "BASICITEM_PERMISSIONS"),
    erlang:put({This, 'SPECIALS'}, "BASICITEM_SPECIALS"),
    ok.

new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    init_fields(This).


getInstance() ->
        erlang:get(allbinary_java:static_key('BasicItemData', instance)).

