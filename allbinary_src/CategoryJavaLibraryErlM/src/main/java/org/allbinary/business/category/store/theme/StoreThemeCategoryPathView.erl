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
% import org.allbinary.business.category.CategoryView
% import org.allbinary.data.tree.dom.DomNodeInterface
% import org.allbinary.logic.visual.theme.ThemeInterface
% import org.allbinary.logic.visual.theme.ThemePropertiesView
% import org.allbinary.logic.visual.theme.ThemeValidation
% import org.w3c.dom.Document
% import org.w3c.dom.Node

-module('StoreThemeCategoryPathView').
-allbinary_package('org.allbinary.business.category.store.theme').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
% implements DomNodeInterface
-allbinary_super(['CategoryView']).
-allbinary_implements(['DomNodeInterface']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('CategoryView', Function, Arguments).

init_fields(This) ->
    ok.


new(CategoryInterface) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, CategoryInterface),
    This.

'$init'(This, CategoryInterface) ->
        'CategoryView':'$init'(This, CategoryInterface),
        init_fields(This).

% throws Exception
toXmlNode(This, Document) ->
        Node = 'CategoryView':toXmlNode(This, Document),
        StoreThemeCategoryInterface = (erlang:get({This, '$class'})):getCategoryInterface(This),
        ThemeArray = (fun(Target_N66023) -> (erlang:get({Target_N66023, '$class'})):toArray(Target_N66023) end)((erlang:get({StoreThemeCategoryInterface, '$class'})):getThemes(StoreThemeCategoryInterface)),
        Size = array:size(ThemeArray),
        lists:foreach(fun(I) ->
            ThemeValidation = array:get(I, ThemeArray),
            DomNodeInterface = 'ThemePropertiesView':new(ThemeValidation),
            (erlang:get({Node, '$class'})):appendChild(Node, (erlang:get({DomNodeInterface, '$class'})):toXmlNode(DomNodeInterface, Document))
        end, lists:seq(0, Size - 1)),
        Node.

