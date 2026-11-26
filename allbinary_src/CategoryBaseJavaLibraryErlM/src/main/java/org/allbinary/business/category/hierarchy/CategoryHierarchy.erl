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
% package org.allbinary.business.category.hierarchy
% import java.util.HashMap
% import org.allbinary.business.category.CategoryData
% import org.allbinary.business.category.CategoryInterface
% import org.allbinary.logic.string.StringUtil

-module('CategoryHierarchy').
-allbinary_package('org.allbinary.business.category.hierarchy').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
% implements CategoryHierarchyInterface
-allbinary_implements(['CategoryHierarchyInterface']).

init_fields(This) ->
    allbinary_java:init_field(This, rootCategoryInterface, undefined),
    allbinary_java:init_field(This, parentCategoryInterface, undefined),
    allbinary_java:init_field(This, level, 0),
    ok.


new(RootCategoryInterface, ParentCategoryInterface) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, RootCategoryInterface, ParentCategoryInterface),
    This.

'$init'(This, RootCategoryInterface, ParentCategoryInterface) ->
    init_fields(This),
        erlang:put({This, level}, 0),
        (erlang:get({This, '$class'})):setRoot(This, RootCategoryInterface),
        (erlang:get({This, '$class'})):setParent(This, ParentCategoryInterface).

new(RootCategoryInterface, ParentCategoryInterface, Level) when is_integer(Level) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, RootCategoryInterface, ParentCategoryInterface, Level),
    This;
new(RootCategoryInterface, ParentCategoryInterface, CategoryPropertiesHashMap) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, RootCategoryInterface, ParentCategoryInterface, CategoryPropertiesHashMap),
    This.

'$init'(This, RootCategoryInterface, ParentCategoryInterface, Level) when is_integer(Level) ->
    init_fields(This),
        erlang:put({This, level}, Level),
        (erlang:get({This, '$class'})):setRoot(This, RootCategoryInterface),
        (erlang:get({This, '$class'})):setParent(This, ParentCategoryInterface);
'$init'(This, RootCategoryInterface, ParentCategoryInterface, CategoryPropertiesHashMap) ->
    init_fields(This),
        LevelString = (fun(Target_N66105) -> (erlang:get({Target_N66105, '$class'})):getNonNull(Target_N66105, (erlang:get({CategoryPropertiesHashMap, '$class'})):get(CategoryPropertiesHashMap, erlang:get({'CategoryData':getInstance(), 'LEVEL'}))) end)('StringUtil':getInstance()),
        erlang:put({This, level}, (fun(Target_N66221) -> (erlang:get({Target_N66221, '$class'})):intValue(Target_N66221) end)(allbinary_java:to_string(LevelString))),
        (erlang:get({This, '$class'})):setRoot(This, RootCategoryInterface),
        (erlang:get({This, '$class'})):setParent(This, ParentCategoryInterface).


getLevel(This) ->
        erlang:get({This, level}).

getLevelString(This) ->
        allbinary_java:to_string(erlang:get({This, level})).

setLevel(This, Level) when is_integer(Level) ->
        erlang:put({This, level}, Level).

setParent(This, CategoryInterface) ->
        erlang:put({This, parentCategoryInterface}, CategoryInterface).

setRoot(This, CategoryInterface) ->
        erlang:put({This, rootCategoryInterface}, CategoryInterface).

getRoot(This) ->
        erlang:get({This, rootCategoryInterface}).

getParent(This) ->
        erlang:get({This, parentCategoryInterface}).

