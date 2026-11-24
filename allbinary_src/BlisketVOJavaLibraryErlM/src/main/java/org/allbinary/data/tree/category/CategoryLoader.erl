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
% package org.allbinary.data.tree.category
% import org.allbinary.business.category.CategoryData
% import org.allbinary.business.category.CategoryFactoryInterface
% import org.allbinary.business.category.CategoryInterface
% import org.allbinary.business.category.properties.CategoryProperties
% import org.allbinary.business.category.properties.CategoryPropertiesInterface
% import org.allbinary.data.tree.dom.DomSearchHelper
% import org.allbinary.data.tree.dom.document.DomDocumentHelper
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.logic.control.crypt.file.CryptFileReader
% import org.allbinary.logic.io.file.AbFile
% import org.allbinary.logic.io.path.AbPath
% import org.w3c.dom.Document
% import org.w3c.dom.Node
% import org.w3c.dom.NodeList
% import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory
% import org.allbinary.logic.communication.log.config.type.LogConfigTypes

-module('CategoryLoader').
-allbinary_package('org.allbinary.data.tree.category').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
% implements CategoryLoaderInterface
-allbinary_super(['CategoryModifierTree']).
-allbinary_implements(['CategoryLoaderInterface']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('CategoryModifierTree', Function, Arguments).

init_fields(This) ->
    put({This, logUtil}, 'LogUtil':getInstance()),
    ok.


new(CategoryFactoryInterface) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    put({This, '$class'}, ?MODULE),
    '$init'(This, CategoryFactoryInterface),
    This.

'$init'(This, CategoryFactoryInterface) ->
        'CategoryModifierTree':'$init'(This, CategoryFactoryInterface),
        init_fields(This),
        case (fun(Target_N66232) -> (get({Target_N66232, '$class'})):contains(Target_N66232, get({'LogConfigTypeFactory':getInstance(), 'CATEGORY'})) end)(get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
            true ->
            (get({get({This, logUtil}), '$class'})):putF(get({This, logUtil}), get({get({This, commonStrings}), 'START'}), This, "CategoryLoader(CategoryFactoryInterface categoryFactoryInterface)");
            false -> ok
        end.

getDoc(This, CategoryInterface) ->
        try
        try
            case ((fun(Target_N66400) -> (get({Target_N66400, '$class'})):getPath(Target_N66400, (get({CategoryInterface, '$class'})):getHierarchy(CategoryInterface)) end)((get({CategoryInterface, '$class'})):getProperties(CategoryInterface)) =/= undefined) of
                true ->
                case ((fun(Target_N66489) -> (get({Target_N66489, '$class'})):getLevel(Target_N66489) end)((get({CategoryInterface, '$class'})):getHierarchy(CategoryInterface)) =:= 1) of
                    true ->
                    RootAbFile = 'AbFile':createAbFileFromAbPath((get({CategoryInterface, '$class'})):getRootFilePath(CategoryInterface)),
                    case (not (get({RootAbFile, '$class'})):isDirectory(RootAbFile)) of
                        true ->
                        (get({RootAbFile, '$class'})):mkdirs(RootAbFile),
                        case (not (get({RootAbFile, '$class'})):isDirectory(RootAbFile)) of
                            true ->
                            erlang:error({'Exception', "Could Not Create Directory"});
                            false -> ok
                        end,
                        (get({This, '$class'})):save(This, CategoryInterface);
                        false -> ok
                    end;
                    false -> ok
                end,
                FileAbPath = (get({CategoryInterface, '$class'})):getFilePath(CategoryInterface),
                CryptFileReader = 'CryptFileReader':new(get({'CategoryData':getInstance(), 'UNCRYPTED_EXTENSION'}), get({'CategoryData':getInstance(), 'ENCRYPTED_EXTENSION'})),
                Document = 'DomDocumentHelper':create((get({CryptFileReader, '$class'})):get(CryptFileReader, FileAbPath)),
                throw({'$return', Document});
                false ->
                erlang:error({'Exception', "Null Category"})
            end
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            case (fun(Target_N66961) -> (get({Target_N66961, '$class'})):contains(Target_N66961, get({'LogConfigTypeFactory':getInstance(), 'SQLLOGGING'})) end)(get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                try
                    (get({CategoryInterface, '$class'})):log(CategoryInterface)
                catch _:E2 when E2 =/= '$break', E2 =/= '$continue', (not is_tuple(E2) orelse element(1, E2) =/= '$return') ->
                    (get({get({This, logUtil}), '$class'})):put(get({This, logUtil}), "Could Not Log Category", This, "getDoc", E)
                end,
                (get({get({This, logUtil}), '$class'})):put(get({This, logUtil}), get({get({This, commonStrings}), 'FAILURE'}), This, "getDoc", E);
                false -> ok
            end,
            throw({'$return', undefined})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

get(This, CategoryInterface) ->
        try
        try
            Document = (get({This, '$class'})):getDoc(This, CategoryInterface),
            CategoryNode = 'DomSearchHelper':getNode(get({'CategoryData':getInstance(), 'NAME'}), (get({Document, '$class'})):getChildNodes(Document)),
            throw({'$return', (get({This, '$class'})):addProperties(This, CategoryInterface, (get({CategoryNode, '$class'})):getChildNodes(CategoryNode))})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            case (fun(Target_N67474) -> (get({Target_N67474, '$class'})):contains(Target_N67474, get({'LogConfigTypeFactory':getInstance(), 'SQLLOGGING'})) end)(get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (get({get({This, logUtil}), '$class'})):put(get({This, logUtil}), get({get({This, commonStrings}), 'FAILURE'}), This, get({get({This, commonStrings}), 'GET'}), E);
                false -> ok
            end,
            throw({'$return', undefined})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end
% unreachable Java overload get(Document document) has the same guards as an earlier clause
.

get__LCategoryInterface_2(This, CategoryInterface) ->
        try
        try
            Document = (get({This, '$class'})):getDoc(This, CategoryInterface),
            CategoryNode = 'DomSearchHelper':getNode(get({'CategoryData':getInstance(), 'NAME'}), (get({Document, '$class'})):getChildNodes(Document)),
            throw({'$return', (get({This, '$class'})):addProperties(This, CategoryInterface, (get({CategoryNode, '$class'})):getChildNodes(CategoryNode))})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            case (fun(Target_N67474) -> (get({Target_N67474, '$class'})):contains(Target_N67474, get({'LogConfigTypeFactory':getInstance(), 'SQLLOGGING'})) end)(get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (get({get({This, logUtil}), '$class'})):put(get({This, logUtil}), get({get({This, commonStrings}), 'FAILURE'}), This, get({get({This, commonStrings}), 'GET'}), E);
                false -> ok
            end,
            throw({'$return', undefined})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

get__LDocument_2(This, Document) ->
        try
        try
            CategoryNode = 'DomSearchHelper':getNode(get({'CategoryData':getInstance(), 'NAME'}), (get({Document, '$class'})):getChildNodes(Document)),
            LoadedCategoryInterface = (get({get({This, categoryFactoryInterface}), '$class'})):getRootInstanceFromNode(get({This, categoryFactoryInterface}), CategoryNode),
            throw({'$return', (get({This, '$class'})):addProperties(This, LoadedCategoryInterface, (get({CategoryNode, '$class'})):getChildNodes(CategoryNode))})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            case (fun(Target_N67903) -> (get({Target_N67903, '$class'})):contains(Target_N67903, get({'LogConfigTypeFactory':getInstance(), 'SQLLOGGING'})) end)(get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (get({get({This, logUtil}), '$class'})):put(get({This, logUtil}), get({get({This, commonStrings}), 'FAILURE'}), This, get({get({This, commonStrings}), 'GET'}), E);
                false -> ok
            end,
            throw({'$return', undefined})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.


getAll(This, CategoryInterface) ->
        try
        try
            Document = (get({This, '$class'})):getDoc(This, CategoryInterface),
            throw({'$return', (get({This, '$class'})):getAll(This, Document)})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            case (fun(Target_N68222) -> (get({Target_N68222, '$class'})):contains(Target_N68222, get({'LogConfigTypeFactory':getInstance(), 'SQLLOGGING'})) end)(get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (get({get({This, logUtil}), '$class'})):put(get({This, logUtil}), get({get({This, commonStrings}), 'FAILURE'}), This, get({get({This, commonStrings}), 'GET'}), E);
                false -> ok
            end,
            throw({'$return', undefined})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end
% unreachable Java overload getAll(Document document) has the same guards as an earlier clause
.

getAll__LCategoryInterface_2(This, CategoryInterface) ->
        try
        try
            Document = (get({This, '$class'})):getDoc(This, CategoryInterface),
            throw({'$return', (get({This, '$class'})):getAll(This, Document)})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            case (fun(Target_N68222) -> (get({Target_N68222, '$class'})):contains(Target_N68222, get({'LogConfigTypeFactory':getInstance(), 'SQLLOGGING'})) end)(get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (get({get({This, logUtil}), '$class'})):put(get({This, logUtil}), get({get({This, commonStrings}), 'FAILURE'}), This, get({get({This, commonStrings}), 'GET'}), E);
                false -> ok
            end,
            throw({'$return', undefined})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

getAll__LDocument_2(This, Document) ->
        try
        try
            CategoryNode = 'DomSearchHelper':getNode(get({'CategoryData':getInstance(), 'NAME'}), (get({Document, '$class'})):getChildNodes(Document)),
            LoadedCategoryInterface = (get({get({This, categoryFactoryInterface}), '$class'})):getRootInstanceFromNode(get({This, categoryFactoryInterface}), CategoryNode),
            throw({'$return', (get({This, '$class'})):addProperties(This, LoadedCategoryInterface, (get({CategoryNode, '$class'})):getChildNodes(CategoryNode))})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            case (fun(Target_N68655) -> (get({Target_N68655, '$class'})):contains(Target_N68655, get({'LogConfigTypeFactory':getInstance(), 'SQLLOGGING'})) end)(get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (get({get({This, logUtil}), '$class'})):put(get({This, logUtil}), get({get({This, commonStrings}), 'FAILURE'}), This, get({get({This, commonStrings}), 'GET'}), E);
                false -> ok
            end,
            throw({'$return', undefined})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.


getAll(This, ParentCategoryInterface, CategoryNodeList) ->
        try
        try
            case (CategoryNodeList =/= undefined) of
                true ->
                lists:foreach(fun(Index) ->
                    CategoryNode = (get({CategoryNodeList, '$class'})):item(CategoryNodeList, Index),
                    case ((CategoryNode =/= undefined) andalso ((fun(Target_N68993) -> (get({Target_N68993, '$class'})):compareTo(Target_N68993, get({'CategoryData':getInstance(), 'NAME'})) end)((get({CategoryNode, '$class'})):getNodeName(CategoryNode)) =:= 0)) of
                        true ->
                        CategoryInterface = (get({get({This, categoryFactoryInterface}), '$class'})):getInstance(get({This, categoryFactoryInterface}), (fun(Target_N69089) -> (get({Target_N69089, '$class'})):getRoot(Target_N69089) end)((get({ParentCategoryInterface, '$class'})):getHierarchy(ParentCategoryInterface)), ParentCategoryInterface, CategoryNode),
                        (get({ParentCategoryInterface, '$class'})):addChild(ParentCategoryInterface, CategoryInterface);
                        false -> ok
                    end
                end, lists:seq(0, (get({CategoryNodeList, '$class'})):getLength(CategoryNodeList) - 1));
                false -> ok
            end,
            throw({'$return', ParentCategoryInterface})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            case (fun(Target_N69294) -> (get({Target_N69294, '$class'})):contains(Target_N69294, get({'LogConfigTypeFactory':getInstance(), 'SQLLOGGING'})) end)(get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (get({get({This, logUtil}), '$class'})):put(get({This, logUtil}), get({get({This, commonStrings}), 'FAILURE'}), This, get({get({This, commonStrings}), 'GET'}), E);
                false -> ok
            end,
            throw({'$return', undefined})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

addProperties(This, LoadedCategoryInterface, CategoryNodeList) ->
        try
        try
            case (CategoryNodeList =/= undefined) of
                true ->
                lists:foreach(fun(Index) ->
                    CategoryNode = (get({CategoryNodeList, '$class'})):item(CategoryNodeList, Index),
                    case ((CategoryNode =/= undefined) andalso ((fun(Target_N69649) -> (get({Target_N69649, '$class'})):compareTo(Target_N69649, get({'CategoryData':getInstance(), 'NAME'})) end)((get({CategoryNode, '$class'})):getNodeName(CategoryNode)) =:= 0)) of
                        true ->
                        CategoryPropertiesInterface = 'CategoryProperties':new(CategoryNode),
                        (get({LoadedCategoryInterface, '$class'})):addChildProperty(LoadedCategoryInterface, CategoryPropertiesInterface);
                        false -> ok
                    end
                end, lists:seq(0, (get({CategoryNodeList, '$class'})):getLength(CategoryNodeList) - 1));
                false -> ok
            end,
            throw({'$return', LoadedCategoryInterface})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            case (fun(Target_N69911) -> (get({Target_N69911, '$class'})):contains(Target_N69911, get({'LogConfigTypeFactory':getInstance(), 'SQLLOGGING'})) end)(get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (get({get({This, logUtil}), '$class'})):put(get({This, logUtil}), get({get({This, commonStrings}), 'FAILURE'}), This, get({get({This, commonStrings}), 'GET'}), E);
                false -> ok
            end,
            throw({'$return', undefined})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

