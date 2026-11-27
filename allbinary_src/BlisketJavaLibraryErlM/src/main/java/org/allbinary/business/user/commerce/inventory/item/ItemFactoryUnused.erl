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
% import java.util.HashMap
% import javax.servlet.http.HttpServletRequest
% import org.allbinary.business.user.commerce.money.MoneyException
% import org.allbinary.data.tables.TableMappingInterface
% import org.allbinary.logic.communication.http.request.RequestParams

-module('ItemFactoryUnused').
-allbinary_package('org.allbinary.business.user.commerce.inventory.item').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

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

% throws MoneyException
getInstance(HashMap) ->
    case lists:keyfind(true, 1, [{(allbinary_java:instance_of(HashMap, 'HttpServletRequest')), getInstance__LHttpServletRequest_2}, {false, undefined}]) of
        {true, AllBinaryOverload_N65771} -> apply(?MODULE, AllBinaryOverload_N65771, [HashMap]);
        false -> getInstance__LHashMap_2(HashMap)
    end
% unreachable Java overload getInstance(HttpServletRequest request) has the same guards as an earlier clause
.

% throws MoneyException
getInstance__LHashMap_2(HashMap) ->
        'Item':new(HashMap).

% throws Exception, MoneyException
getInstance__LHttpServletRequest_2(Request) ->
        'Item':new((fun(Target_N65902) -> (erlang:get({Target_N65902, '$class'})):toHashMap(Target_N65902) end)('RequestParams':new(Request))).


