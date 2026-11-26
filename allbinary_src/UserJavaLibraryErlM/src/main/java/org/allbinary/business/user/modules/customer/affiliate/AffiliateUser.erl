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
% package org.allbinary.business.user.modules.customer.affiliate
% import java.util.HashMap
% import org.allbinary.business.advertisement.affiliate.sales.AffiliateSales
% import org.allbinary.business.user.modules.User
% import org.allbinary.logic.communication.http.request.session.WeblisketSessionInterface

-module('AffiliateUser').
-allbinary_package('org.allbinary.business.user.modules.customer.affiliate').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['User']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('User', Function, Arguments).

init_fields(This) ->
    allbinary_java:init_field(This, affiliateSales, undefined),
    ok.


new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
        'User':'$init'(This),
        init_fields(This),
        erlang:put({This, affiliateSales}, 'AffiliateSales':new()).

new(UserHashMap) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, UserHashMap),
    This.

'$init'(This, UserHashMap) ->
        'User':'$init'(This, UserHashMap),
        init_fields(This),
        erlang:put({This, affiliateSales}, 'AffiliateSales':new()).

validateSession(This, WeblisketSession) ->
        'User':validateSession(This, WeblisketSession),
        (erlang:get({This, '$class'})):updateSession(This, WeblisketSession).

updateSession(This, WeblisketSession) ->
        (erlang:get({WeblisketSession, '$class'})):setStoreName(WeblisketSession, (erlang:get({This, '$class'})):getPermissions(This)).

isSessionValid(This) ->
        (fun(Target_N66140) -> (erlang:get({Target_N66140, '$class'})):isValid(Target_N66140) end)(erlang:get({This, affiliateSales})).

