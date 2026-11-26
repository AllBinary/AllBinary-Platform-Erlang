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
% package org.allbinary.business.user.commerce.inventory.item.option

-module('BasicOptionItemData').
-allbinary_package('org.allbinary.business.user.commerce.inventory.item.option').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

static_init() ->
    erlang:put({?MODULE, 'OPTION_ONE_TITLE'}, "BASICOPTIONITEM_OPTION_ONE_TITLE"),
    erlang:put({?MODULE, 'DEFAULT_OPTION_ITEM'}, "BASICOPTIONITEM_DEFAULT_OPTION_ITEM"),
    erlang:put({?MODULE, 'DEFAULT_OPTION_VALUE'}, "BASICOPTIONITEM_DEFAULT_OPTION_VALUE"),
    erlang:put({?MODULE, 'OPTION_ONE_ONE_ITEM'}, "BASICOPTIONITEM_OPTION_ONE_ONE_ITEM"),
    erlang:put({?MODULE, 'OPTION_ONE_ONE_VALUE'}, "BASICOPTIONITEM_OPTION_ONE_ONE_VALUE"),
    erlang:put({?MODULE, 'OPTION_ONE_TWO_ITEM'}, "BASICOPTIONITEM_OPTION_ONE_TWO_ITEM"),
    erlang:put({?MODULE, 'OPTION_ONE_TWO_VALUE'}, "BASICOPTIONITEM_OPTION_ONE_TWO_VALUE"),
    erlang:put({?MODULE, 'OPTION_ONE_THREE_ITEM'}, "BASICOPTIONITEM_OPTION_ONE_THREE_ITEM"),
    erlang:put({?MODULE, 'OPTION_ONE_THREE_VALUE'}, "BASICOPTIONITEM_OPTION_ONE_THREE_VALUE"),
    erlang:put({?MODULE, 'OPTION_ONE_FOUR_ITEM'}, "BASICOPTIONITEM_OPTION_ONE_FOUR_ITEM"),
    erlang:put({?MODULE, 'OPTION_ONE_FOUR_VALUE'}, "BASICOPTIONITEM_OPTION_ONE_FOUR_VALUE"),
    erlang:put({?MODULE, 'OPTION_ONE_FIVE_ITEM'}, "BASICOPTIONITEM_OPTION_ONE_FIVE_ITEM"),
    erlang:put({?MODULE, 'OPTION_ONE_FIVE_VALUE'}, "BASICOPTIONITEM_OPTION_ONE_FIVE_VALUE"),
    erlang:put({?MODULE, 'OPTION_ONE_SIX_ITEM'}, "BASICOPTIONITEM_OPTION_ONE_SIX_ITEM"),
    erlang:put({?MODULE, 'OPTION_ONE_SIX_VALUE'}, "BASICOPTIONITEM_OPTION_ONE_SIX_VALUE"),
    erlang:put({?MODULE, 'OPTION_ONE_SEVEN_ITEM'}, "BASICOPTIONITEM_OPTION_ONE_SEVEN_ITEM"),
    erlang:put({?MODULE, 'OPTION_ONE_SEVEN_VALUE'}, "BASICOPTIONITEM_OPTION_ONE_SEVEN_VALUE"),
    erlang:put({?MODULE, 'OPTION_ONE_EIGHT_ITEM'}, "BASICOPTIONITEM_OPTION_ONE_EIGHT_ITEM"),
    erlang:put({?MODULE, 'OPTION_ONE_EIGHT_VALUE'}, "BASICOPTIONITEM_OPTION_ONE_EIGHT_VALUE"),
    erlang:put({?MODULE, 'OPTION_ONE_NINE_ITEM'}, "BASICOPTIONITEM_OPTION_ONE_NINE_ITEM"),
    erlang:put({?MODULE, 'OPTION_ONE_NINE_VALUE'}, "BASICOPTIONITEM_OPTION_ONE_NINE_VALUE"),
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


