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
    erlang:put({This, logUtil}, 'LogUtil':getInstance()),
    ok.


new(CategoryFactoryInterface) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, CategoryFactoryInterface),
    This.

'$init'(This, CategoryFactoryInterface) ->
        'CategoryModifierTree':'$init'(This, CategoryFactoryInterface),
        init_fields(This),
        case (fun(Target_N66232) -> (erlang:get({Target_N66232, '$class'})):contains(Target_N66232, erlang:get({'LogConfigTypeFactory':getInstance(), 'CATEGORY'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
            true ->
            (fun(Target_N66291) -> (erlang:get({Target_N66291, '$class'})):putF(Target_N66291, erlang:get({erlang:get({This, commonStrings}), 'START'}), This, "CategoryLoader(CategoryFactoryInterface categoryFactoryInterface)") end)(erlang:get({This, logUtil}));
            false -> ok
        end.

getDoc(This, CategoryInterface) ->
        try
        try
            case ((fun(Target_N66400) -> (erlang:get({Target_N66400, '$class'})):getPath(Target_N66400, (erlang:get({CategoryInterface, '$class'})):getHierarchy(CategoryInterface)) end)((erlang:get({CategoryInterface, '$class'})):getProperties(CategoryInterface)) =/= undefined) of
                true ->
                case ((fun(Target_N66489) -> (erlang:get({Target_N66489, '$class'})):getLevel(Target_N66489) end)((erlang:get({CategoryInterface, '$class'})):getHierarchy(CategoryInterface)) =:= 1) of
                    true ->
                    RootAbFile = 'AbFile':createAbFileFromAbPath((erlang:get({CategoryInterface, '$class'})):getRootFilePath(CategoryInterface)),
                    case (not (erlang:get({RootAbFile, '$class'})):isDirectory(RootAbFile)) of
                        true ->
                        (erlang:get({RootAbFile, '$class'})):mkdirs(RootAbFile),
                        case (not (erlang:get({RootAbFile, '$class'})):isDirectory(RootAbFile)) of
                            true ->
                            erlang:error({'Exception', "Could Not Create Directory"});
                            false -> ok
                        end,
                        (erlang:get({This, '$class'})):save(This, CategoryInterface);
                        false -> ok
                    end;
                    false -> ok
                end,
                FileAbPath = (erlang:get({CategoryInterface, '$class'})):getFilePath(CategoryInterface),
                CryptFileReader = 'CryptFileReader':new(erlang:get({'CategoryData':getInstance(), 'UNCRYPTED_EXTENSION'}), erlang:get({'CategoryData':getInstance(), 'ENCRYPTED_EXTENSION'})),
                Document = 'DomDocumentHelper':create((erlang:get({CryptFileReader, '$class'})):get(CryptFileReader, FileAbPath)),
                throw({'$return', Document});
                false ->
                erlang:error({'Exception', "Null Category"})
            end
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            case (fun(Target_N66961) -> (erlang:get({Target_N66961, '$class'})):contains(Target_N66961, erlang:get({'LogConfigTypeFactory':getInstance(), 'SQLLOGGING'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                try
                    (erlang:get({CategoryInterface, '$class'})):log(CategoryInterface)
                catch _:E2 when E2 =/= '$break', E2 =/= '$continue', (not is_tuple(E2) orelse element(1, E2) =/= '$return') ->
                    (fun(Target_N67060) -> (erlang:get({Target_N67060, '$class'})):put(Target_N67060, "Could Not Log Category", This, "getDoc", E) end)(erlang:get({This, logUtil}))
                end,
                (fun(Target_N67127) -> (erlang:get({Target_N67127, '$class'})):put(Target_N67127, erlang:get({erlang:get({This, commonStrings}), 'FAILURE'}), This, "getDoc", E) end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            throw({'$return', undefined})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

get(This, CategoryInterface) ->
        try
        try
            Document = (erlang:get({This, '$class'})):getDoc(This, CategoryInterface),
            CategoryNode = 'DomSearchHelper':getNode(erlang:get({'CategoryData':getInstance(), 'NAME'}), (erlang:get({Document, '$class'})):getChildNodes(Document)),
            throw({'$return', (erlang:get({This, '$class'})):addProperties(This, CategoryInterface, (erlang:get({CategoryNode, '$class'})):getChildNodes(CategoryNode))})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            case (fun(Target_N67474) -> (erlang:get({Target_N67474, '$class'})):contains(Target_N67474, erlang:get({'LogConfigTypeFactory':getInstance(), 'SQLLOGGING'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N67533) -> (erlang:get({Target_N67533, '$class'})):put(Target_N67533, erlang:get({erlang:get({This, commonStrings}), 'FAILURE'}), This, erlang:get({erlang:get({This, commonStrings}), 'GET'}), E) end)(erlang:get({This, logUtil}));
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
            Document = (erlang:get({This, '$class'})):getDoc(This, CategoryInterface),
            CategoryNode = 'DomSearchHelper':getNode(erlang:get({'CategoryData':getInstance(), 'NAME'}), (erlang:get({Document, '$class'})):getChildNodes(Document)),
            throw({'$return', (erlang:get({This, '$class'})):addProperties(This, CategoryInterface, (erlang:get({CategoryNode, '$class'})):getChildNodes(CategoryNode))})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            case (fun(Target_N67474) -> (erlang:get({Target_N67474, '$class'})):contains(Target_N67474, erlang:get({'LogConfigTypeFactory':getInstance(), 'SQLLOGGING'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N67533) -> (erlang:get({Target_N67533, '$class'})):put(Target_N67533, erlang:get({erlang:get({This, commonStrings}), 'FAILURE'}), This, erlang:get({erlang:get({This, commonStrings}), 'GET'}), E) end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            throw({'$return', undefined})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

get__LDocument_2(This, Document) ->
        try
        try
            CategoryNode = 'DomSearchHelper':getNode(erlang:get({'CategoryData':getInstance(), 'NAME'}), (erlang:get({Document, '$class'})):getChildNodes(Document)),
            LoadedCategoryInterface = (fun(Target_N67800) -> (erlang:get({Target_N67800, '$class'})):getRootInstanceFromNode(Target_N67800, CategoryNode) end)(erlang:get({This, categoryFactoryInterface})),
            throw({'$return', (erlang:get({This, '$class'})):addProperties(This, LoadedCategoryInterface, (erlang:get({CategoryNode, '$class'})):getChildNodes(CategoryNode))})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            case (fun(Target_N67903) -> (erlang:get({Target_N67903, '$class'})):contains(Target_N67903, erlang:get({'LogConfigTypeFactory':getInstance(), 'SQLLOGGING'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N67962) -> (erlang:get({Target_N67962, '$class'})):put(Target_N67962, erlang:get({erlang:get({This, commonStrings}), 'FAILURE'}), This, erlang:get({erlang:get({This, commonStrings}), 'GET'}), E) end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            throw({'$return', undefined})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.


getAll(This, CategoryInterface) ->
        try
        try
            Document = (erlang:get({This, '$class'})):getDoc(This, CategoryInterface),
            throw({'$return', (erlang:get({This, '$class'})):getAll(This, Document)})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            case (fun(Target_N68222) -> (erlang:get({Target_N68222, '$class'})):contains(Target_N68222, erlang:get({'LogConfigTypeFactory':getInstance(), 'SQLLOGGING'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N68281) -> (erlang:get({Target_N68281, '$class'})):put(Target_N68281, erlang:get({erlang:get({This, commonStrings}), 'FAILURE'}), This, erlang:get({erlang:get({This, commonStrings}), 'GET'}), E) end)(erlang:get({This, logUtil}));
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
            Document = (erlang:get({This, '$class'})):getDoc(This, CategoryInterface),
            throw({'$return', (erlang:get({This, '$class'})):getAll(This, Document)})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            case (fun(Target_N68222) -> (erlang:get({Target_N68222, '$class'})):contains(Target_N68222, erlang:get({'LogConfigTypeFactory':getInstance(), 'SQLLOGGING'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N68281) -> (erlang:get({Target_N68281, '$class'})):put(Target_N68281, erlang:get({erlang:get({This, commonStrings}), 'FAILURE'}), This, erlang:get({erlang:get({This, commonStrings}), 'GET'}), E) end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            throw({'$return', undefined})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

getAll__LDocument_2(This, Document) ->
        try
        try
            CategoryNode = 'DomSearchHelper':getNode(erlang:get({'CategoryData':getInstance(), 'NAME'}), (erlang:get({Document, '$class'})):getChildNodes(Document)),
            LoadedCategoryInterface = (fun(Target_N68548) -> (erlang:get({Target_N68548, '$class'})):getRootInstanceFromNode(Target_N68548, CategoryNode) end)(erlang:get({This, categoryFactoryInterface})),
            throw({'$return', (erlang:get({This, '$class'})):addProperties(This, LoadedCategoryInterface, (erlang:get({CategoryNode, '$class'})):getChildNodes(CategoryNode))})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            case (fun(Target_N68655) -> (erlang:get({Target_N68655, '$class'})):contains(Target_N68655, erlang:get({'LogConfigTypeFactory':getInstance(), 'SQLLOGGING'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N68714) -> (erlang:get({Target_N68714, '$class'})):put(Target_N68714, erlang:get({erlang:get({This, commonStrings}), 'FAILURE'}), This, erlang:get({erlang:get({This, commonStrings}), 'GET'}), E) end)(erlang:get({This, logUtil}));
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
                    CategoryNode = (erlang:get({CategoryNodeList, '$class'})):item(CategoryNodeList, Index),
                    case ((CategoryNode =/= undefined) andalso ((fun(Target_N68993) -> (erlang:get({Target_N68993, '$class'})):compareTo(Target_N68993, erlang:get({'CategoryData':getInstance(), 'NAME'})) end)((erlang:get({CategoryNode, '$class'})):getNodeName(CategoryNode)) =:= 0)) of
                        true ->
                        CategoryInterface = (fun(Target_N69069) -> (erlang:get({Target_N69069, '$class'})):getInstance(Target_N69069, (fun(Target_N69089) -> (erlang:get({Target_N69089, '$class'})):getRoot(Target_N69089) end)((erlang:get({ParentCategoryInterface, '$class'})):getHierarchy(ParentCategoryInterface)), ParentCategoryInterface, CategoryNode) end)(erlang:get({This, categoryFactoryInterface})),
                        (erlang:get({ParentCategoryInterface, '$class'})):addChild(ParentCategoryInterface, CategoryInterface);
                        false -> ok
                    end
                end, lists:seq(0, (erlang:get({CategoryNodeList, '$class'})):getLength(CategoryNodeList) - 1));
                false -> ok
            end,
            throw({'$return', ParentCategoryInterface})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            case (fun(Target_N69294) -> (erlang:get({Target_N69294, '$class'})):contains(Target_N69294, erlang:get({'LogConfigTypeFactory':getInstance(), 'SQLLOGGING'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N69353) -> (erlang:get({Target_N69353, '$class'})):put(Target_N69353, erlang:get({erlang:get({This, commonStrings}), 'FAILURE'}), This, erlang:get({erlang:get({This, commonStrings}), 'GET'}), E) end)(erlang:get({This, logUtil}));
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
                    CategoryNode = (erlang:get({CategoryNodeList, '$class'})):item(CategoryNodeList, Index),
                    case ((CategoryNode =/= undefined) andalso ((fun(Target_N69649) -> (erlang:get({Target_N69649, '$class'})):compareTo(Target_N69649, erlang:get({'CategoryData':getInstance(), 'NAME'})) end)((erlang:get({CategoryNode, '$class'})):getNodeName(CategoryNode)) =:= 0)) of
                        true ->
                        CategoryPropertiesInterface = 'CategoryProperties':new(CategoryNode),
                        (erlang:get({LoadedCategoryInterface, '$class'})):addChildProperty(LoadedCategoryInterface, CategoryPropertiesInterface);
                        false -> ok
                    end
                end, lists:seq(0, (erlang:get({CategoryNodeList, '$class'})):getLength(CategoryNodeList) - 1));
                false -> ok
            end,
            throw({'$return', LoadedCategoryInterface})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            case (fun(Target_N69911) -> (erlang:get({Target_N69911, '$class'})):contains(Target_N69911, erlang:get({'LogConfigTypeFactory':getInstance(), 'SQLLOGGING'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N69970) -> (erlang:get({Target_N69970, '$class'})):put(Target_N69970, erlang:get({erlang:get({This, commonStrings}), 'FAILURE'}), This, erlang:get({erlang:get({This, commonStrings}), 'GET'}), E) end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            throw({'$return', undefined})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

