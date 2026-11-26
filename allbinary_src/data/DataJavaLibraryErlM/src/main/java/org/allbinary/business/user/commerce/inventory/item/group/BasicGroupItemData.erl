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
% package org.allbinary.business.user.commerce.inventory.item.group

-module('BasicGroupItemData').
-allbinary_package('org.allbinary.business.user.commerce.inventory.item.group').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

static_init() ->
    erlang:put({?MODULE, 'ITEM_ONE'}, "BASICGROUPITEM_ONE"),
    erlang:put({?MODULE, 'ITEM_TWO'}, "BASICGROUPITEM_TWO"),
    erlang:put({?MODULE, 'ITEM_THREE'}, "BASICGROUPITEM_THREE"),
    erlang:put({?MODULE, 'ITEM_FOUR'}, "BASICGROUPITEM_FOUR"),
    erlang:put({?MODULE, 'ITEM_FIVE'}, "BASICGROUPITEM_FIVE"),
    erlang:put({?MODULE, 'ITEM_SIX'}, "BASICGROUPITEM_SIX"),
    erlang:put({?MODULE, 'ITEM_SEVEN'}, "BASICGROUPITEM_SEVEN"),
    erlang:put({?MODULE, 'ITEM_EIGHT'}, "BASICGROUPITEM_EIGHT"),
    erlang:put({?MODULE, 'ITEM_NINE'}, "BASICGROUPITEM_NINE"),
    erlang:put({?MODULE, 'ITEM_TEN'}, "BASICGROUPITEM_TEN"),
    ok.

init_fields(This) ->
    ok.

new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    init_fields(This).


