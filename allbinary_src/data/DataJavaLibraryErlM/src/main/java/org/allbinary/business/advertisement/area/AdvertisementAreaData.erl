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
% package org.allbinary.business.advertisement.area

-module('AdvertisementAreaData').
-allbinary_package('org.allbinary.business.advertisement.area').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

static_init() ->
    erlang:put({?MODULE, instance}, 'AdvertisementAreaData':new()),
    ok.

init_fields(This) ->
    erlang:put({This, 'NAME'}, "ADVERTISEMENT_NAME"),
    erlang:put({This, 'DESCRIPTION'}, "ADVERTISEMENT_DESCRIPTION"),
    erlang:put({This, 'CONSTRAINTS'}, "ADVERTISEMENT_CONSTRAINTS"),
    ok.


getInstance() ->
        erlang:get(allbinary_java:static_key('AdvertisementAreaData', instance)).

new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    init_fields(This),
        ok.

