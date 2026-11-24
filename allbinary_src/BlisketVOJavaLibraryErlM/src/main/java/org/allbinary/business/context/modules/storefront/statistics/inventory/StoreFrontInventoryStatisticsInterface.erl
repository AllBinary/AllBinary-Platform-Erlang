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
% package org.allbinary.business.context.modules.storefront.statistics.inventory
% import org.allbinary.business.user.commerce.money.Money
% import org.allbinary.data.tables.TableMappingInterface

-module('StoreFrontInventoryStatisticsInterface').
-allbinary_package('org.allbinary.business.context.modules.storefront.statistics.inventory').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['TableMappingInterface']).
% Java interface

'$handle_undefined_function'(Function, Arguments) ->
    apply('TableMappingInterface', Function, Arguments).


getNumber(This) ->
    erlang:error({abstract_method, getNumber}).

getTotal(This) ->
    erlang:error({abstract_method, getTotal}).

