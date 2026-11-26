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
% import java.util.HashMap
% import java.util.Set
% import org.allbinary.util.BasicArrayList
% import org.allbinary.util.BasicArrayListD
% import org.allbinary.business.context.modules.storefront.StoreFrontInterface
% import org.allbinary.business.user.UserInterface
% import org.allbinary.business.user.role.UserRole
% import org.allbinary.data.tables.user.UserEntityFactory
% import org.allbinary.data.tables.user.UserEntityInterface
% import org.allbinary.logic.StdUtil

-module('StoreFrontUsersStatistics').
-allbinary_package('org.allbinary.business.context.modules.storefront.statistics.users').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
% implements StoreFrontUsersStatisticsInterface
-allbinary_implements(['StoreFrontUsersStatisticsInterface']).

init_fields(This) ->
    allbinary_java:init_field(This, totalNumberOfUsers, undefined),
    allbinary_java:init_field(This, totalUsersByRoleHashMap, undefined),
    ok.


new(StoreFrontInterface) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, StoreFrontInterface),
    This.

'$init'(This, StoreFrontInterface) ->
    init_fields(This),
        erlang:put({This, totalUsersByRoleHashMap}, (fun(Target_N65990) -> (erlang:get({Target_N65990, '$class'})):createHashMap(Target_N65990) end)('StdUtil':getInstance())),
        UserEntityInterface = 'UserEntityFactory':getInstance(),
        UserVector = (erlang:get({UserEntityInterface, '$class'})):getCustomers(UserEntityInterface),
        erlang:put({This, totalNumberOfUsers}, (erlang:get({UserVector, '$class'})):size(UserVector)),
        Size = (erlang:get({UserVector, '$class'})):size(UserVector),
        lists:foreach(fun(Index) ->
            UserInterface = (erlang:get({UserVector, '$class'})):get(UserVector, Index),
            NextUserRole = (erlang:get({UserInterface, '$class'})):getRole(UserInterface),
            CurrentNumberOfUsersForRole = (erlang:get({This, '$class'})):getNewTotal(This, NextUserRole),
            (fun(Target_N66386) -> (erlang:get({Target_N66386, '$class'})):put(Target_N66386, NextUserRole, CurrentNumberOfUsersForRole) end)(erlang:get({This, totalUsersByRoleHashMap}))
        end, lists:seq(0, Size - 1)).

getNewTotal(This, UserRole) ->
        erlang:put({local, ?MODULE, 'N66536', numberOfUsersForRoleLong}, (fun(Target_N66558) -> (erlang:get({Target_N66558, '$class'})):get(Target_N66558, UserRole) end)(erlang:get({This, totalUsersByRoleHashMap}))),
        case (erlang:get({local, ?MODULE, 'N66536', numberOfUsersForRoleLong}) =:= undefined) of
            true ->
            erlang:put({local, ?MODULE, 'N66536', numberOfUsersForRoleLong}, 0);
            false -> ok
        end,
        ((fun(Target_N66696) -> (erlang:get({Target_N66696, '$class'})):longValue(Target_N66696) end)(erlang:get({local, ?MODULE, 'N66536', numberOfUsersForRoleLong})) + 1).

getNumberOfUsers(This) ->
        erlang:get({This, totalNumberOfUsers}).

getNumberOfUsersByRole(This, Role) when (is_list(Role) orelse Role =:= undefined) ->
        TotalForRole = (fun(Target_N66829) -> (erlang:get({Target_N66829, '$class'})):get(Target_N66829, Role) end)(erlang:get({This, totalUsersByRoleHashMap})),
        TotalForRole.

toHashMap(This) ->
        HashMap = (fun(Target_N66957) -> (erlang:get({Target_N66957, '$class'})):createHashMap(Target_N66957) end)('StdUtil':getInstance()),
        (erlang:get({HashMap, '$class'})):put(HashMap, erlang:get({'StoreFrontUsersStatisticsData':getInstance(), 'NUMBEROFUSERS'}), (fun(Target_N67041) -> (erlang:get({Target_N67041, '$class'})):toString(Target_N67041) end)((erlang:get({This, '$class'})):getNumberOfUsers(This))),
        SetOfUserRoles = (fun(Target_N67074) -> (erlang:get({Target_N67074, '$class'})):keySet(Target_N67074) end)(erlang:get({This, totalUsersByRoleHashMap})),
        erlang:put({local, ?MODULE, 'N66938', nextUserRole}, undefined),
        UserRoleArray = (erlang:get({SetOfUserRoles, '$class'})):toArray(SetOfUserRoles),
        Size = array:size(UserRoleArray),
        lists:foreach(fun(Index) ->
            erlang:put({local, ?MODULE, 'N66938', nextUserRole}, array:get(Index, UserRoleArray)),
            TotalForRole = (fun(Target_N67308) -> (erlang:get({Target_N67308, '$class'})):get(Target_N67308, erlang:get({local, ?MODULE, 'N66938', nextUserRole})) end)(erlang:get({This, totalUsersByRoleHashMap})),
            (erlang:get({HashMap, '$class'})):put(HashMap, (fun(Target_N67383) -> (erlang:get({Target_N67383, '$class'})):toString(Target_N67383) end)(erlang:get({local, ?MODULE, 'N66938', nextUserRole})), (erlang:get({TotalForRole, '$class'})):toString(TotalForRole))
        end, lists:seq(0, Size - 1)),
        HashMap.

toVector(This) ->
        undefined.

getKey(This) ->
        undefined.

