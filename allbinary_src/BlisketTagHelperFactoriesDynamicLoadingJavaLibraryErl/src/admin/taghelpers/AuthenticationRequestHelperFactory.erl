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
% package admin.taghelpers
% import java.util.HashMap
% import javax.servlet.jsp.PageContext
% import org.allbinary.logic.system.security.licensing.LicensingException
% import javax.servlet.http.HttpServletRequest

-module('AuthenticationRequestHelperFactory').
-allbinary_package('admin.taghelpers').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
% implements TagHelperFactoryInterface
-allbinary_implements(['TagHelperFactoryInterface']).

static_init() ->
    erlang:put({?MODULE, 'CLASSNAME'}, "admin.taghelpers.AuthenticationRequestHelper"),
    erlang:put({?MODULE, 'FACTORYNAME'}, "AuthenticationRequestHelperFactory"),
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
    init_fields(This),
        ok.

% throws LicensingException
getInstance(This, HashMap, PageContext) ->
    case lists:keyfind(true, 1, [{(allbinary_java:instance_of(PageContext, 'HttpServletRequest')), getInstance__LHashMap_2LHttpServletRequest_2}, {false, undefined}]) of
        {true, AllBinaryOverload_N65796} -> apply(?MODULE, AllBinaryOverload_N65796, [This, HashMap, PageContext]);
        false -> getInstance__LHashMap_2LPageContext_2(This, HashMap, PageContext)
    end
% unreachable Java overload getInstance(HashMap hashMap, HttpServletRequest httpServletRequest) has the same guards as an earlier clause
.

% throws LicensingException
getInstance__LHashMap_2LPageContext_2(This, HashMap, PageContext) ->
        'HelperFactory':getInstance(erlang:get(allbinary_java:static_key('AuthenticationRequestHelperFactory', 'FACTORYNAME')), erlang:get(allbinary_java:static_key('AuthenticationRequestHelperFactory', 'CLASSNAME')), HashMap, PageContext).

% throws LicensingException
getInstance__LHashMap_2LHttpServletRequest_2(This, HashMap, HttpServletRequest) ->
        'HelperFactory':getInstance(erlang:get(allbinary_java:static_key('AuthenticationRequestHelperFactory', 'FACTORYNAME')), erlang:get(allbinary_java:static_key('AuthenticationRequestHelperFactory', 'CLASSNAME')), HashMap, HttpServletRequest).


