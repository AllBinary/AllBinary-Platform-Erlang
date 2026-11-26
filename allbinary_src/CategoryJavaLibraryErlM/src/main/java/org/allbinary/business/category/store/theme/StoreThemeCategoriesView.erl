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
% package org.allbinary.business.category.store.theme
% import org.allbinary.business.category.CategoryInterface
% import org.allbinary.data.tree.dom.DomNodeInterface
% import org.w3c.dom.Document
% import org.w3c.dom.Node

-module('StoreThemeCategoriesView').
-allbinary_package('org.allbinary.business.category.store.theme').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
% implements DomNodeInterface
-allbinary_implements(['DomNodeInterface']).

init_fields(This) ->
    allbinary_java:init_field(This, categoryInterface, undefined),
    ok.


new(CategoryInterface) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, CategoryInterface),
    This.

'$init'(This, CategoryInterface) ->
    init_fields(This),
        erlang:put({This, categoryInterface}, CategoryInterface).

% throws Exception
toXmlNode(This, Document) ->
        Node = (fun(Target_N65838) -> (erlang:get({Target_N65838, '$class'})):toXmlNode(Target_N65838, Document) end)('StoreThemeCategoryView':new(erlang:get({This, categoryInterface}))),
        ChildArray = (fun(Target_N65910) -> (erlang:get({Target_N65910, '$class'})):toArray(Target_N65910) end)((fun(Target_N65917) -> (erlang:get({Target_N65917, '$class'})):getChildNodes(Target_N65917) end)(erlang:get({This, categoryInterface}))),
        Size = array:size(ChildArray),
        lists:foreach(fun(I) ->
            ChildCategoryInterface = array:get(I, ChildArray),
            ChildCategoryNode = (fun(Target_N66075) -> (erlang:get({Target_N66075, '$class'})):toXmlNode(Target_N66075, Document) end)('StoreThemeCategoriesView':new(ChildCategoryInterface)),
            (erlang:get({Node, '$class'})):appendChild(Node, ChildCategoryNode)
        end, lists:seq(0, Size - 1)),
        Node.

