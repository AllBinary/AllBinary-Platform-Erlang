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
% package org.allbinary.game.resource
% import org.allbinary.graphics.RelativeRelationship
% import org.allbinary.logic.StdUtil
% import org.allbinary.util.ABHashtable
% import org.allbinary.util.BasicArrayList
% import org.allbinary.util.BasicArrayListD
% import org.allbinary.util.BasicArrayListUtil

-module('ResourceRelativeRelationshipFactory').
-allbinary_package('org.allbinary.game.resource').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
% implements ResourceRelativeRelationshipFactoryInterface
-allbinary_implements(['ResourceRelativeRelationshipFactoryInterface']).

init_fields(This) ->
    erlang:put({This, basicArrayListUtil}, 'BasicArrayListUtil':getInstance()),
    erlang:put({This, hashtable}, (fun(Target_N65813) -> (erlang:get({Target_N65813, '$class'})):createHashtable(Target_N65813) end)('StdUtil':getInstance())),
    allbinary_java:init_field(This, initialized, false),
    ok.

new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    init_fields(This).


% throws Exception
init(This, Level) when is_integer(Level) ->
        (erlang:get({This, '$class'})):setInitialized(This, true).

% throws Exception
getResourceRelativeRelationshipList(This, Resource) when (is_list(Resource) orelse Resource =:= undefined) ->
        try
        ListCanBeNull = (fun(Target_N66008) -> (erlang:get({Target_N66008, '$class'})):get(Target_N66008, Resource) end)(erlang:get({This, hashtable})),
        case (ListCanBeNull =:= undefined) of
            true ->
            throw({'$return', (fun(Target_N66081) -> (erlang:get({Target_N66081, '$class'})):getImmutableInstance(Target_N66081) end)(erlang:get({This, basicArrayListUtil}))});
            false -> ok
        end,
        ListCanBeNull
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

% throws Exception
addResourceRelativeRelationship(This, Resource, HardPoint) when (is_list(Resource) orelse Resource =:= undefined) ->
        erlang:put({local, ?MODULE, 'N66192', list}, (erlang:get({This, '$class'})):getResourceRelativeRelationshipList(This, Resource)),
        case (erlang:get({local, ?MODULE, 'N66192', list}) =:= (fun(Target_N66264) -> (erlang:get({Target_N66264, '$class'})):getImmutableInstance(Target_N66264) end)(erlang:get({This, basicArrayListUtil}))) of
            true ->
            erlang:put({local, ?MODULE, 'N66192', list}, 'BasicArrayListD':new());
            false -> ok
        end,
        (fun(Target_N66324) -> (erlang:get({Target_N66324, '$class'})):add(Target_N66324, HardPoint) end)(erlang:get({local, ?MODULE, 'N66192', list})),
        (fun(Target_N66355) -> (erlang:get({Target_N66355, '$class'})):put(Target_N66355, Resource, erlang:get({local, ?MODULE, 'N66192', list})) end)(erlang:get({This, hashtable})).

isLoadingLevel(This, Level) when is_integer(Level) ->
        false.

isFeature(This) ->
        false.

setInitialized(This, Initialized) when is_boolean(Initialized) ->
        erlang:put({This, initialized}, Initialized).

isInitialized(This) ->
        erlang:get({This, initialized}).

