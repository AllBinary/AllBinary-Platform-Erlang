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
% package org.allbinary.business.category
% import org.allbinary.util.BasicArrayList
% import org.allbinary.util.BasicArrayListD
% import org.allbinary.business.category.properties.CategoryPropertiesInterface
% import org.allbinary.business.category.properties.CategoryPropertiesView
% import org.allbinary.data.tree.dom.DomNodeInterface
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.logic.java.anyType.InterfaceUtil
% import org.allbinary.string.CommonSeps
% import org.w3c.dom.Document
% import org.w3c.dom.Node
% import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory
% import org.allbinary.logic.communication.log.config.type.LogConfigTypes

-module('CategoryView').
-allbinary_package('org.allbinary.business.category').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
% implements DomNodeInterface
-allbinary_implements(['DomNodeInterface']).

init_fields(This) ->
    erlang:put({This, logUtil}, 'LogUtil':getInstance()),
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

getCategoryInterface(This) ->
        erlang:get({This, categoryInterface}).

% throws Exception
toXmlNode(This, Document) ->
        Node = (erlang:get({Document, '$class'})):createElement(Document, erlang:get({'CategoryData':getInstance(), 'NAME'})),
        ChildCategoryVector = (fun(Target_N66268) -> (erlang:get({Target_N66268, '$class'})):getChildNodes(Target_N66268) end)(erlang:get({This, categoryInterface})),
        case (fun(Target_N66310) -> (erlang:get({Target_N66310, '$class'})):contains(Target_N66310, erlang:get({'LogConfigTypeFactory':getInstance(), 'CATEGORY'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
            true ->
            (fun(Target_N66369) -> (erlang:get({Target_N66369, '$class'})):putF(Target_N66369, allbinary_java:string_concat(["Number Of Children: ", (erlang:get({ChildCategoryVector, '$class'})):size(ChildCategoryVector)]), This, "toXmlNode") end)(erlang:get({This, logUtil}));
            false -> ok
        end,
        Size = (erlang:get({ChildCategoryVector, '$class'})):size(ChildCategoryVector),
        lists:foreach(fun(I) ->
            AnyType = (erlang:get({ChildCategoryVector, '$class'})):get(ChildCategoryVector, I),
            erlang:put({local, ?MODULE, 'N66179', categoryPropertiesInterface}, undefined),
            case 'InterfaceUtil':isImplemented("CategoryPropertiesInterface", AnyType) of
                true ->
                erlang:put({local, ?MODULE, 'N66179', categoryPropertiesInterface}, AnyType);
                false ->
                case 'InterfaceUtil':isImplemented("CategoryInterface", AnyType) of
                true ->
                CategoryInterface = AnyType,
                erlang:put({local, ?MODULE, 'N66179', categoryPropertiesInterface}, (erlang:get({CategoryInterface, '$class'})):getProperties(CategoryInterface));
                false ->
                IsImpl = 'InterfaceUtil':viewAll(erlang:get({AnyType, '$class'}), erlang:get({'CommonSeps':getInstance(), 'NEW_LINE'})),
                erlang:error({'Exception', allbinary_java:string_concat([allbinary_java:string_concat(["CategoryView found unknown object.\n", "Show Testing:"]), IsImpl])})
            end
            end,
            ChildCategoryNode = (fun(Target_N66912) -> (erlang:get({Target_N66912, '$class'})):toXmlNode(Target_N66912, Document) end)('CategoryPropertiesView':new(erlang:get({local, ?MODULE, 'N66179', categoryPropertiesInterface}))),
            (erlang:get({Node, '$class'})):appendChild(Node, ChildCategoryNode)
        end, lists:seq(0, Size - 1)),
        Node.

