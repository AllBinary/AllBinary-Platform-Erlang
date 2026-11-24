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
% package org.allbinary.game.configuration.feature
% import org.allbinary.logic.StdUtil
% import org.allbinary.util.ABHashtable
% import org.allbinary.util.BasicArrayList

-module('InGameFeatureChoiceGroups').
-allbinary_package('org.allbinary.game.configuration.feature').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

static_init() ->
    put({?MODULE, gameFeatureChoiceGroupsExclusive}, 'InGameFeatureChoiceGroups':new()),
    put({?MODULE, gameFeatureChoiceGroupsMultiple}, 'InGameFeatureChoiceGroups':new()),
    ok.

init_fields(This) ->
    put({This, hashtable}, (fun(Target_N65770) -> (get({Target_N65770, '$class'})):createHashtable(Target_N65770) end)('StdUtil':getInstance())),
    ok.


new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    init_fields(This),
        ok.

getExclusiveInstance() ->
        get(allbinary_java:static_key('InGameFeatureChoiceGroups', gameFeatureChoiceGroupsExclusive)).

getMultipleInstance() ->
        get(allbinary_java:static_key('InGameFeatureChoiceGroups', gameFeatureChoiceGroupsMultiple)).

get(This) ->
        get({This, hashtable}).

add(This, Name, List) when (is_list(Name) orelse Name =:= undefined) ->
        (get({get({This, hashtable}), '$class'})):put(get({This, hashtable}), Name, List).

