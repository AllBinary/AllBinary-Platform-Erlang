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
% package taghelpers.transform.info
% import java.util.HashMap
% import org.allbinary.util.BasicArrayList
% import org.allbinary.util.BasicArrayListD
% import javax.servlet.jsp.PageContext
% import admin.taghelpers.ModifyTable
% import org.allbinary.data.tables.transform.info.TransformInfoEntityBuilder
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.logic.visual.transform.info.TransformInfoHttpInterface
% import org.allbinary.logic.visual.transform.info.TransformInfoHttpStoreNoManipulation
% import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory
% import org.allbinary.logic.communication.log.config.type.LogConfigTypes

-module('TransformInfoRequestHelper').
-allbinary_package('taghelpers.transform.info').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['ModifyTable']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('ModifyTable', Function, Arguments).

init_fields(This) ->
    put({This, logUtil}, 'LogUtil':getInstance()),
    allbinary_java:init_field(This, transformInfoInterface, undefined),
    ok.


new(PropertiesHashMap, PageContext) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    put({This, '$class'}, ?MODULE),
    '$init'(This, PropertiesHashMap, PageContext),
    This.

'$init'(This, PropertiesHashMap, PageContext) ->
    'ModifyTable':'$init'(This),
    init_fields(This),
        put({This, transformInfoInterface}, 'TransformInfoHttpStoreNoManipulation':new(PropertiesHashMap, PageContext)).

update(This) ->
        try
        try
            Success = "Updated Successfully",
            HashMapData = (get({get({This, transformInfoInterface}), '$class'})):toHashMap(get({This, transformInfoInterface})),
            (fun(Target_N66250) -> (get({Target_N66250, '$class'})):update(Target_N66250, HashMapData) end)('TransformInfoEntityBuilder':getInstance()),
            case (fun(Target_N66289) -> (get({Target_N66289, '$class'})):contains(Target_N66289, get({'LogConfigTypeFactory':getInstance(), 'SQLTAGS'})) end)(get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (get({get({This, logUtil}), '$class'})):putF(get({This, logUtil}), Success, This, "update()");
                false -> ok
            end,
            throw({'$return', Success})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            Error = "Failed to update storefronts table",
            case (fun(Target_N66447) -> (get({Target_N66447, '$class'})):contains(Target_N66447, get({'LogConfigTypeFactory':getInstance(), 'SQLTAGSERROR'})) end)(get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (get({get({This, logUtil}), '$class'})):put(get({This, logUtil}), get({get({This, commonStrings}), 'EXCEPTION'}), This, "update()", E);
                false -> ok
            end,
            throw({'$return', Error})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

insert(This) ->
        try
        try
            Success = "Added TransformInfo Successfully",
            Values = (get({get({This, transformInfoInterface}), '$class'})):toVector(get({This, transformInfoInterface})),
            (fun(Target_N66718) -> (get({Target_N66718, '$class'})):insert(Target_N66718, Values) end)('TransformInfoEntityBuilder':getInstance()),
            case (fun(Target_N66757) -> (get({Target_N66757, '$class'})):contains(Target_N66757, get({'LogConfigTypeFactory':getInstance(), 'SQLTAGS'})) end)(get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (get({get({This, logUtil}), '$class'})):putF(get({This, logUtil}), Success, This, "insert()");
                false -> ok
            end,
            throw({'$return', Success})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            Error = "Failed to add storefronts table",
            case (fun(Target_N66915) -> (get({Target_N66915, '$class'})):contains(Target_N66915, get({'LogConfigTypeFactory':getInstance(), 'SQLTAGSERROR'})) end)(get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (get({get({This, logUtil}), '$class'})):put(get({This, logUtil}), get({get({This, commonStrings}), 'EXCEPTION'}), This, "insert()", E);
                false -> ok
            end,
            throw({'$return', Error})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

delete(This) ->
        try
        try
            Success = "Delete Successfully",
            (fun(Target_N67140) -> (get({Target_N67140, '$class'})):delete(Target_N67140, (get({get({This, transformInfoInterface}), '$class'})):getKey(get({This, transformInfoInterface}))) end)('TransformInfoEntityBuilder':getInstance()),
            case (fun(Target_N67202) -> (get({Target_N67202, '$class'})):contains(Target_N67202, get({'LogConfigTypeFactory':getInstance(), 'SQLTAGS'})) end)(get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (get({get({This, logUtil}), '$class'})):putF(get({This, logUtil}), Success, This, "delete()");
                false -> ok
            end,
            throw({'$return', Success})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            Error = "Failed to delete storefronts table",
            case (fun(Target_N67360) -> (get({Target_N67360, '$class'})):contains(Target_N67360, get({'LogConfigTypeFactory':getInstance(), 'SQLTAGSERROR'})) end)(get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (get({get({This, logUtil}), '$class'})):put(get({This, logUtil}), get({get({This, commonStrings}), 'EXCEPTION'}), This, "delete()", E);
                false -> ok
            end,
            throw({'$return', Error})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

