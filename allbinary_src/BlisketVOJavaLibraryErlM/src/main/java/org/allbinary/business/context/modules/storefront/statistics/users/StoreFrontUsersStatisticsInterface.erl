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
% package org.allbinary.business.context.modules.storefront.statistics.users
% import org.allbinary.data.tables.TableMappingInterface

-module('StoreFrontUsersStatisticsInterface').
-allbinary_package('org.allbinary.business.context.modules.storefront.statistics.users').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['TableMappingInterface']).
% Java interface

'$handle_undefined_function'(Function, Arguments) ->
    apply('TableMappingInterface', Function, Arguments).


getNumberOfUsers(This) ->
    erlang:error({abstract_method, getNumberOfUsers}).

getNumberOfUsersByRole(This, Role) when (is_list(Role) orelse Role =:= undefined) ->
    erlang:error({abstract_method, getNumberOfUsersByRole}).

