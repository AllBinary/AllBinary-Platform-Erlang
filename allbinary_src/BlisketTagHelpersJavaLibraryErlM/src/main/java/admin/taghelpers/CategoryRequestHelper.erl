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
% package admin.taghelpers
% import java.util.HashMap
% import java.util.Map
% import java.util.Set
% import javax.servlet.http.HttpServletRequest
% import javax.servlet.jsp.PageContext
% import org.allbinary.business.category.CategoryComponent
% import org.allbinary.business.category.CategoryData
% import org.allbinary.business.category.CategoryInterface
% import org.allbinary.business.category.store.StoreCategoryFactory
% import org.allbinary.business.context.modules.storefront.StoreFrontData
% import org.allbinary.business.context.modules.storefront.StoreFrontFactory
% import org.allbinary.business.context.modules.storefront.StoreFrontInterface
% import org.allbinary.data.tree.category.CategoryLoaderFactory
% import org.allbinary.data.tree.category.CategoryLoaderInterface
% import org.allbinary.data.tree.dom.DomNodeHelper
% import org.allbinary.data.tree.dom.DomSearchHelper
% import org.allbinary.data.tree.dom.document.DomDocumentHelper
% import org.allbinary.data.tree.dom.document.XmlDocumentHelper
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.logic.string.StringUtil
% import org.allbinary.logic.visual.transform.info.TransformInfoBasic
% import org.allbinary.logic.visual.transform.info.TransformInfoInterface
% import org.w3c.dom.Document
% import org.w3c.dom.Node
% import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory
% import org.allbinary.logic.communication.log.config.type.LogConfigTypes

-module('CategoryRequestHelper').
-allbinary_package('admin.taghelpers').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['ModifyTable']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('ModifyTable', Function, Arguments).

static_init() ->
    erlang:put({?MODULE, categoryRequest}, (fun(Target_N67107) -> (erlang:get({Target_N67107, '$class'})):toString(Target_N67107) end)((fun(Target_N67114) -> (erlang:get({Target_N67114, '$class'})):append(Target_N67114, ">") end)((fun(Target_N67121) -> (erlang:get({Target_N67121, '$class'})):append(Target_N67121, erlang:get({'CategoryData':getInstance(), 'REQUEST'})) end)((fun(Target_N67128) -> (erlang:get({Target_N67128, '$class'})):append(Target_N67128, "<") end)('StringMaker':new()))))),
    ok.

init_fields(This) ->
    erlang:put({This, logUtil}, 'LogUtil':getInstance()),
    allbinary_java:init_field(This, pageContext, undefined),
    allbinary_java:init_field(This, hashMap, undefined),
    allbinary_java:init_field(This, request, undefined),
    allbinary_java:init_field(This, categoryLoaderInterface, undefined),
    allbinary_java:init_field(This, categoryInterface, undefined),
    allbinary_java:init_field(This, childCategoryInterface, undefined),
    allbinary_java:init_field(This, transformInfoInterface, undefined),
    ok.


new(HashMap, PageContext) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, HashMap, PageContext),
    This.

'$init'(This, HashMap, PageContext) ->
    'ModifyTable':'$init'(This),
    init_fields(This),
        try
            erlang:put({This, request}, (erlang:get({PageContext, '$class'})):getRequest(PageContext)),
            erlang:put({This, pageContext}, PageContext),
            erlang:put({This, hashMap}, HashMap),
            (erlang:get({This, '$class'})):getXmlData(This)
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            case (fun(Target_N66892) -> (erlang:get({Target_N66892, '$class'})):contains(Target_N66892, erlang:get({'LogConfigTypeFactory':getInstance(), 'TAGHELPERERROR'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N66951) -> (erlang:get({Target_N66951, '$class'})):put(Target_N66951, erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION'}), This, "CategoryRequestHelper()", E) end)(erlang:get({This, logUtil}));
                false -> ok
            end
        end.

getXmlData(This) ->
        try
            Map = (fun(Target_N67234) -> (erlang:get({Target_N67234, '$class'})):getParameterMap(Target_N67234) end)(erlang:get({This, request})),
            CategoryData = 'CategoryData':getInstance(),
            Keys = (erlang:get({Map, '$class'})):keySet(Map),
            KeyArray = (erlang:get({Keys, '$class'})):toArray(Keys),
            Size = array:size(KeyArray),
            case (Size > 0) of
                true ->
                erlang:put({local, ?MODULE, 'N67207', xmlRequest}, array:get(0, KeyArray)),
                Index = 1,
                try (fun Loop() -> case ((Index < Size) andalso (not lists:prefix(erlang:get(allbinary_java:static_key('CategoryRequestHelper', categoryRequest)), erlang:get({local, ?MODULE, 'N67207', xmlRequest})))) of true ->
                    erlang:put({local, ?MODULE, 'N67207', xmlRequest}, array:get(Index, KeyArray)),
                    case lists:prefix(erlang:get(allbinary_java:static_key('CategoryRequestHelper', categoryRequest)), erlang:get({local, ?MODULE, 'N67207', xmlRequest})) of
                        true ->
                        throw('$break');
                        false -> ok
                    end,
                    Loop();
                false -> ok end end)() catch throw:'$break' -> ok end,
                case (fun(Target_N67748) -> (erlang:get({Target_N67748, '$class'})):contains(Target_N67748, erlang:get({'LogConfigTypeFactory':getInstance(), 'TAGHELPER'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                    true ->
                    (fun(Target_N67807) -> (erlang:get({Target_N67807, '$class'})):putF(Target_N67807, erlang:get({local, ?MODULE, 'N67207', xmlRequest}), This, "getXmlData()") end)(erlang:get({This, logUtil}));
                    false -> ok
                end,
                Document = 'DomDocumentHelper':create(erlang:get({local, ?MODULE, 'N67207', xmlRequest})),
                RequestNode = 'DomSearchHelper':getNode(erlang:get({CategoryData, 'REQUEST'}), (erlang:get({Document, '$class'})):getChildNodes(Document)),
                case (fun(Target_N67983) -> (erlang:get({Target_N67983, '$class'})):contains(Target_N67983, erlang:get({'LogConfigTypeFactory':getInstance(), 'TAGHELPER'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                    true ->
                    (fun(Target_N68042) -> (erlang:get({Target_N68042, '$class'})):putF(Target_N68042, 'XmlDocumentHelper':toString(Document), This, "getXmlData()") end)(erlang:get({This, logUtil}));
                    false -> ok
                end,
                (erlang:get({This, '$class'})):setCategoryLoader(This, RequestNode),
                ParentCategoryNode = 'DomSearchHelper':getNode(erlang:get({CategoryData, 'PARENT'}), (erlang:get({RequestNode, '$class'})):getChildNodes(RequestNode)),
                CategoryNode = 'DomSearchHelper':getNode(erlang:get({CategoryData, 'NAME'}), (erlang:get({ParentCategoryNode, '$class'})):getChildNodes(ParentCategoryNode)),
                erlang:put({This, categoryInterface}, (fun(Target_N68305) -> (erlang:get({Target_N68305, '$class'})):getRootInstanceFromNode(Target_N68305, CategoryNode) end)('StoreCategoryFactory':new(erlang:get({This, transformInfoInterface})))),
                erlang:put({This, categoryInterface}, (fun(Target_N68383) -> (erlang:get({Target_N68383, '$class'})):get(Target_N68383, erlang:get({This, categoryInterface})) end)(erlang:get({This, categoryLoaderInterface}))),
                case (fun(Target_N68425) -> (erlang:get({Target_N68425, '$class'})):contains(Target_N68425, erlang:get({'LogConfigTypeFactory':getInstance(), 'TAGHELPER'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                    true ->
                    (fun(Target_N68484) -> (erlang:get({Target_N68484, '$class'})):log(Target_N68484) end)(erlang:get({This, categoryInterface})),
                    (fun(Target_N68507) -> (erlang:get({Target_N68507, '$class'})):putF(Target_N68507, "Loaded Parent Category", This, "getXmlData()") end)(erlang:get({This, logUtil}));
                    false -> ok
                end,
                ChildCategoryNode = 'DomSearchHelper':getNodeNoThrow(erlang:get({CategoryData, 'NAME'}), (erlang:get({RequestNode, '$class'})):getChildNodes(RequestNode)),
                case (ChildCategoryNode =/= undefined) of
                    true ->
                    case (fun(Target_N68687) -> (erlang:get({Target_N68687, '$class'})):contains(Target_N68687, erlang:get({'LogConfigTypeFactory':getInstance(), 'TAGHELPER'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                        true ->
                        (fun(Target_N68746) -> (erlang:get({Target_N68746, '$class'})):putF(Target_N68746, "Loading Child Category", This, "getXmlData()") end)(erlang:get({This, logUtil}));
                        false -> ok
                    end,
                    erlang:put({This, childCategoryInterface}, (fun(Target_N68804) -> (erlang:get({Target_N68804, '$class'})):getInstance(Target_N68804, ChildCategoryNode) end)('StoreCategoryFactory':new(erlang:get({This, transformInfoInterface})))),
                    case (fun(Target_N68863) -> (erlang:get({Target_N68863, '$class'})):contains(Target_N68863, erlang:get({'LogConfigTypeFactory':getInstance(), 'TAGHELPER'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                        true ->
                        (fun(Target_N68922) -> (erlang:get({Target_N68922, '$class'})):log(Target_N68922) end)(erlang:get({This, childCategoryInterface})),
                        (fun(Target_N68945) -> (erlang:get({Target_N68945, '$class'})):putF(Target_N68945, "Loaded Child Category", This, "getXmlData()") end)(erlang:get({This, logUtil}));
                        false -> ok
                    end;
                    false ->
                    erlang:put({This, childCategoryInterface}, erlang:get({This, categoryInterface}))
                end;
                false -> ok
            end
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            case (fun(Target_N69007) -> (erlang:get({Target_N69007, '$class'})):contains(Target_N69007, erlang:get({'LogConfigTypeFactory':getInstance(), 'TAGHELPERERROR'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N69066) -> (erlang:get({Target_N69066, '$class'})):put(Target_N69066, erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION'}), This, "getXmlData()", E) end)(erlang:get({This, logUtil}));
                false -> ok
            end
        end.

% throws Exception
setCategoryLoader(This, RequestNode) ->
        StoreNameNode = 'DomSearchHelper':getNode(erlang:get({'StoreFrontData':getInstance(), 'NAME'}), (erlang:get({RequestNode, '$class'})):getChildNodes(RequestNode)),
        case (StoreNameNode =/= undefined) of
            true ->
            StoreName = 'DomNodeHelper':getTextNodeValue(StoreNameNode),
            case (StoreName =/= undefined) of
                true ->
                StoreFrontInterface = 'StoreFrontFactory':getInstance(StoreName),
                erlang:put({This, transformInfoInterface}, 'TransformInfoBasic':new(StoreFrontInterface, erlang:get({This, hashMap}), erlang:get({This, pageContext}))),
                case (erlang:get({This, transformInfoInterface}) =:= undefined) of
                    true ->
                    erlang:error({'Exception', "TransformInfo null"});
                    false -> ok
                end,
                StoreCategoryFactory = 'StoreCategoryFactory':new(erlang:get({This, transformInfoInterface})),
                erlang:put({This, categoryLoaderInterface}, 'CategoryLoaderFactory':getInstance(StoreCategoryFactory));
                false ->
                erlang:error({'Exception', allbinary_java:string_concat(["Store Name Error: ", StoreName])})
            end;
            false -> ok
        end.

insert(This) ->
        try
        try
            Success = "Successfully Added the following to the Category table",
            case (fun(Target_N69793) -> (erlang:get({Target_N69793, '$class'})):contains(Target_N69793, erlang:get({'LogConfigTypeFactory':getInstance(), 'SQLTAGS'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N69852) -> (erlang:get({Target_N69852, '$class'})):putF(Target_N69852, "inserting", This, "insert()") end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            (fun(Target_N69892) -> (erlang:get({Target_N69892, '$class'})):insert(Target_N69892, erlang:get({This, categoryInterface}), erlang:get({This, childCategoryInterface})) end)(erlang:get({This, categoryLoaderInterface})),
            case (fun(Target_N69940) -> (erlang:get({Target_N69940, '$class'})):contains(Target_N69940, erlang:get({'LogConfigTypeFactory':getInstance(), 'SQLTAGS'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N69999) -> (erlang:get({Target_N69999, '$class'})):putF(Target_N69999, Success, This, "insert()") end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            throw({'$return', Success})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            Error = "Failed to add item to Category",
            case (fun(Target_N70098) -> (erlang:get({Target_N70098, '$class'})):contains(Target_N70098, erlang:get({'LogConfigTypeFactory':getInstance(), 'SQLTAGSERROR'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N70157) -> (erlang:get({Target_N70157, '$class'})):put(Target_N70157, erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION'}), This, "insert()", E) end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            throw({'$return', Error})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

delete(This) ->
        try
        try
            Success = allbinary_java:string_concat([allbinary_java:string_concat([allbinary_java:string_concat(["Successfully Removed ", erlang:get({'CategoryData':getInstance(), 'NAME'})]), "="]), (fun(Target_N70350) -> (erlang:get({Target_N70350, '$class'})):getPath(Target_N70350) end)(erlang:get({This, childCategoryInterface}))]),
            case (fun(Target_N70389) -> (erlang:get({Target_N70389, '$class'})):contains(Target_N70389, erlang:get({'LogConfigTypeFactory':getInstance(), 'SQLTAGS'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N70448) -> (erlang:get({Target_N70448, '$class'})):putF(Target_N70448, "Deleting", This, "delete()") end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            (fun(Target_N70488) -> (erlang:get({Target_N70488, '$class'})):delete(Target_N70488, erlang:get({This, categoryInterface}), erlang:get({This, childCategoryInterface})) end)(erlang:get({This, categoryLoaderInterface})),
            case (fun(Target_N70536) -> (erlang:get({Target_N70536, '$class'})):contains(Target_N70536, erlang:get({'LogConfigTypeFactory':getInstance(), 'SQLTAGS'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N70595) -> (erlang:get({Target_N70595, '$class'})):putF(Target_N70595, Success, This, "delete()") end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            throw({'$return', Success})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            try
                erlang:put({local, ?MODULE, 'N70277', error}, allbinary_java:string_concat(["Failed to remove category: ", (fun(Target_N70687) -> (erlang:get({Target_N70687, '$class'})):getPath(Target_N70687) end)(erlang:get({This, childCategoryInterface}))])),
                case (fun(Target_N70726) -> (erlang:get({Target_N70726, '$class'})):contains(Target_N70726, erlang:get({'LogConfigTypeFactory':getInstance(), 'SQLTAGSERROR'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                    true ->
                    (fun(Target_N70785) -> (erlang:get({Target_N70785, '$class'})):put(Target_N70785, erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION'}), This, "delete()", E) end)(erlang:get({This, logUtil}));
                    false -> ok
                end,
                throw({'$return', erlang:get({local, ?MODULE, 'N70277', error})})
            catch _:E2 when E2 =/= '$break', E2 =/= '$continue', (not is_tuple(E2) orelse element(1, E2) =/= '$return') ->
                erlang:put({local, ?MODULE, 'N70277', error}, "Failed to remove category and show the path of the failed category"),
                case (fun(Target_N70903) -> (erlang:get({Target_N70903, '$class'})):contains(Target_N70903, erlang:get({'LogConfigTypeFactory':getInstance(), 'SQLTAGSERROR'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                    true ->
                    (fun(Target_N70962) -> (erlang:get({Target_N70962, '$class'})):put(Target_N70962, erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION'}), This, "delete()", E2) end)(erlang:get({This, logUtil}));
                    false -> ok
                end,
                throw({'$return', erlang:get({local, ?MODULE, 'N70277', error})})
            end
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

viewCategory(This) ->
        try
        try
            Document = (fun(Target_N71127) -> (erlang:get({Target_N71127, '$class'})):toXmlDoc(Target_N71127) end)('CategoryComponent':new(erlang:get({This, childCategoryInterface}))),
            XmlString = 'XmlDocumentHelper':toString(Document),
            case (fun(Target_N71234) -> (erlang:get({Target_N71234, '$class'})):contains(Target_N71234, erlang:get({'LogConfigTypeFactory':getInstance(), 'SQLTAGS'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N71293) -> (erlang:get({Target_N71293, '$class'})):putF(Target_N71293, XmlString, This, "viewCategory()") end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            throw({'$return', XmlString})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            Error = "Failed to get Category",
            case (fun(Target_N71392) -> (erlang:get({Target_N71392, '$class'})):contains(Target_N71392, erlang:get({'LogConfigTypeFactory':getInstance(), 'SQLTAGSERROR'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N71451) -> (erlang:get({Target_N71451, '$class'})):put(Target_N71451, erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION'}), This, "viewCategory()", E) end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            throw({'$return', Error})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

viewCategories(This) ->
        try
        try
            Success = erlang:get({'StringUtil':getInstance(), 'EMPTY_STRING'}),
            case (fun(Target_N71637) -> (erlang:get({Target_N71637, '$class'})):contains(Target_N71637, erlang:get({'LogConfigTypeFactory':getInstance(), 'SQLTAGS'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N71696) -> (erlang:get({Target_N71696, '$class'})):putF(Target_N71696, Success, This, "viewCategories()") end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            throw({'$return', Success})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            Error = "Failed to view Categories table",
            case (fun(Target_N71799) -> (erlang:get({Target_N71799, '$class'})):contains(Target_N71799, erlang:get({'LogConfigTypeFactory':getInstance(), 'SQLTAGSERROR'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N71858) -> (erlang:get({Target_N71858, '$class'})):put(Target_N71858, erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION'}), This, "viewCategories()", E) end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            throw({'$return', Error})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

update(This) ->
        try
        try
            Success = "New Item Successfully added",
            case (fun(Target_N72028) -> (erlang:get({Target_N72028, '$class'})):contains(Target_N72028, erlang:get({'LogConfigTypeFactory':getInstance(), 'SQLTAGS'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N72087) -> (erlang:get({Target_N72087, '$class'})):putF(Target_N72087, Success, This, "update()") end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            throw({'$return', Success})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            Error = "Failed to add Item",
            case (fun(Target_N72186) -> (erlang:get({Target_N72186, '$class'})):contains(Target_N72186, erlang:get({'LogConfigTypeFactory':getInstance(), 'SQLTAGSERROR'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N72245) -> (erlang:get({Target_N72245, '$class'})):put(Target_N72245, erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION'}), This, "update()", E) end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            throw({'$return', Error})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

