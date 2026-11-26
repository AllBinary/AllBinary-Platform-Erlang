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
% import java.util.HashMap
% import org.allbinary.util.BasicArrayList
% import org.allbinary.util.BasicArrayListD
% import org.allbinary.business.category.Category
% import org.allbinary.business.category.CategoryInterface
% import org.allbinary.business.category.properties.CategoryPropertiesFactoryInterface
% import org.allbinary.data.tree.dom.DomSearchHelper
% import org.allbinary.logic.StdUtil
% import org.allbinary.logic.visual.theme.ThemeData
% import org.allbinary.logic.visual.theme.ThemeValidation
% import org.allbinary.logic.visual.theme.ThemesData
% import org.allbinary.logic.visual.transform.info.TransformInfoInterface
% import org.w3c.dom.Node
% import org.w3c.dom.NodeList

-module('StoreThemeCategory').
-allbinary_package('org.allbinary.business.category.store.theme').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
% implements StoreThemeCategoryInterface
-allbinary_super(['Category']).
-allbinary_implements(['StoreThemeCategoryInterface']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('Category', Function, Arguments).

init_fields(This) ->
    allbinary_java:init_field(This, transformInfoInterface, undefined),
    allbinary_java:init_field(This, themeVector, undefined),
    ok.


new(TransformInfoInterface, CategoryPropertiesFactoryInterface, Level) when is_integer(Level) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, TransformInfoInterface, CategoryPropertiesFactoryInterface, Level),
    This.

'$init'(This, TransformInfoInterface, CategoryPropertiesFactoryInterface, Level) when is_integer(Level) ->
        'Category':'$init'(This, CategoryPropertiesFactoryInterface, Level),
        init_fields(This),
        erlang:put({This, transformInfoInterface}, TransformInfoInterface),
        erlang:put({This, themeVector}, 'BasicArrayListD':new()).

new(TransformInfoInterface, Node, CategoryPropertiesFactoryInterface, Level) when is_integer(Level) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, TransformInfoInterface, Node, CategoryPropertiesFactoryInterface, Level),
    This;
new(TransformInfoInterface, RootCategoryInterface, ParentCategoryInterface, CategoryPropertiesFactoryInterface) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, TransformInfoInterface, RootCategoryInterface, ParentCategoryInterface, CategoryPropertiesFactoryInterface),
    This.

'$init'(This, TransformInfoInterface, Node, CategoryPropertiesFactoryInterface, Level) when is_integer(Level) ->
        'Category':'$init'(This, CategoryPropertiesFactoryInterface, Level),
        init_fields(This),
        erlang:put({This, transformInfoInterface}, TransformInfoInterface),
        erlang:put({This, themeVector}, 'BasicArrayListD':new()),
        (erlang:get({This, '$class'})):addThemes(This, Node);
'$init'(This, TransformInfoInterface, RootCategoryInterface, ParentCategoryInterface, CategoryPropertiesFactoryInterface) ->
        'Category':'$init'(This, RootCategoryInterface, ParentCategoryInterface, CategoryPropertiesFactoryInterface),
        init_fields(This),
        erlang:put({This, transformInfoInterface}, TransformInfoInterface),
        erlang:put({This, themeVector}, 'BasicArrayListD':new()).


new(TransformInfoInterface, Node, RootCategoryInterface, ParentCategoryInterface, CategoryPropertiesFactoryInterface) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, TransformInfoInterface, Node, RootCategoryInterface, ParentCategoryInterface, CategoryPropertiesFactoryInterface),
    This.

'$init'(This, TransformInfoInterface, Node, RootCategoryInterface, ParentCategoryInterface, CategoryPropertiesFactoryInterface) ->
        'Category':'$init'(This, RootCategoryInterface, ParentCategoryInterface, CategoryPropertiesFactoryInterface),
        init_fields(This),
        erlang:put({This, transformInfoInterface}, TransformInfoInterface),
        erlang:put({This, themeVector}, 'BasicArrayListD':new()),
        (erlang:get({This, '$class'})):addThemes(This, Node).

getTransformInfoInterface(This) ->
        erlang:get({This, transformInfoInterface}).

% throws Exception
addThemes(This, Node) ->
        ThemesNode = 'DomSearchHelper':getNode(erlang:get({'ThemesData':getInstance(), 'NAME'}), (erlang:get({Node, '$class'})):getChildNodes(Node)),
        NodeList = (erlang:get({ThemesNode, '$class'})):getChildNodes(ThemesNode),
        lists:foreach(fun(Index) ->
            ThemeNode = (erlang:get({NodeList, '$class'})):item(NodeList, Index),
            case ((fun(Target_N67174) -> (erlang:get({Target_N67174, '$class'})):compareTo(Target_N67174, erlang:get({'ThemeData':getInstance(), 'NAME'})) end)((erlang:get({ThemeNode, '$class'})):getNodeName(ThemeNode)) =:= 0) of
                true ->
                (fun(Target_N67238) -> (erlang:get({Target_N67238, '$class'})):add(Target_N67238, 'ThemeValidation':new(This, ThemeNode)) end)(erlang:get({This, themeVector}));
                false -> ok
            end
        end, lists:seq(0, (erlang:get({NodeList, '$class'})):getLength(NodeList) - 1)).

addTheme(This, ThemeValidation) ->
        (fun(Target_N67423) -> (erlang:get({Target_N67423, '$class'})):add(Target_N67423, ThemeValidation) end)(erlang:get({This, themeVector})).

getThemes(This) ->
        erlang:get({This, themeVector}).

% throws Exception
isValid(This) ->
        try
        case (not (fun(Target_N67559) -> (erlang:get({Target_N67559, '$class'})):booleanValue(Target_N67559) end)('Category':isValid(This))) of
            true ->
            throw({'$return', false});
            false -> ok
        end,
        true
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

% throws Exception
toHashMap(This) ->
        CategoryHashMap = 'Category':toHashMap(This),
        (erlang:get({CategoryHashMap, '$class'})):put(CategoryHashMap, erlang:get({'ThemesData':getInstance(), 'NAME'}), erlang:get({This, themeVector})),
        CategoryHashMap.

% throws Exception
toVector(This) ->
        CategoryVector = 'Category':toVector(This),
        CategoryVector.

