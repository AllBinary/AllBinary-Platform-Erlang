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
% package org.allbinary.business.context.modules.storefront

-module('StoreFrontsData').
-allbinary_package('org.allbinary.business.context.modules.storefront').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

static_init() ->
    erlang:put({?MODULE, instance}, 'StoreFrontsData':new()),
    ok.

init_fields(This) ->
    erlang:put({This, 'TYPE'}, "STOREFRONTS_TYPE"),
    erlang:put({This, 'RETAIL'}, "STOREFRONTS_RETAIL"),
    erlang:put({This, 'SUBSCRIPTION'}, "STOREFRONTS_SUBSCRIPTION"),
    erlang:put({This, 'AUCTION'}, "STOREFRONTS_AUCTION"),
    erlang:put({This, 'NEWS'}, "STOREFRONTS_NEWS"),
    erlang:put({This, 'BLOG'}, "STOREFRONTS_BLOG"),
    erlang:put({This, 'FORUM'}, "STOREFRONTS_FORUM"),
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
        erlang:get(allbinary_java:static_key('StoreFrontsData', instance)).

