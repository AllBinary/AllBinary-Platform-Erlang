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
% package org.allbinary.business.quoterequest

-module('QuoteRequestData').
-allbinary_package('org.allbinary.business.quoterequest').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

static_init() ->
    erlang:put({?MODULE, instance}, 'QuoteRequestData':new()),
    ok.

init_fields(This) ->
    erlang:put({This, 'ID'}, "QUOTEREQUEST_ID"),
    erlang:put({This, 'PROJECT_INFO'}, "QUOTEREQUEST_PROJECT_INFO"),
    erlang:put({This, 'CUSTOMER_COMMENTS'}, "QUOTEREQUEST_CUSTOMER_COMMENTS"),
    erlang:put({This, 'BUDGET'}, "QUOTEREQUEST_BUDGET"),
    erlang:put({This, 'TIMEFRAME'}, "QUOTEREQUEST_TIMEFRAME"),
    erlang:put({This, 'COMMENTS'}, "QUOTEREQUEST_COMMENTS"),
    ok.


getInstance() ->
        erlang:get(allbinary_java:static_key('QuoteRequestData', instance)).

new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    init_fields(This),
        ok.

