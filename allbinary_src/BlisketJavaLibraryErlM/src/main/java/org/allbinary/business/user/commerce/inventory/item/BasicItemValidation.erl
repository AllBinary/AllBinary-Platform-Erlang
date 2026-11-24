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
% package org.allbinary.business.user.commerce.inventory.item
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.logic.communication.sql.AbSqlData
% import org.allbinary.logic.control.validate.Validation
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.logic.string.StringValidationUtil
% import org.w3c.dom.Document
% import org.w3c.dom.Node
% import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory
% import org.allbinary.logic.communication.log.config.type.LogConfigTypes

-module('BasicItemValidation').
-allbinary_package('org.allbinary.business.user.commerce.inventory.item').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['Validation']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('Validation', Function, Arguments).

init_fields(This) ->
    put({This, logUtil}, 'LogUtil':getInstance()),
    put({This, 'MAXWEIGHT'}, 14),
    put({This, 'MAXPRICE'}, 14),
    allbinary_java:init_field(This, itemInterface, undefined),
    ok.


new(ItemInterface) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    put({This, '$class'}, ?MODULE),
    '$init'(This, ItemInterface),
    This.

'$init'(This, ItemInterface) ->
    'Validation':'$init'(This),
    init_fields(This),
        put({This, itemInterface}, ItemInterface).

isValid(This) ->
        try
        try
            case ((((get({get({This, itemInterface}), '$class'})):getId(get({This, itemInterface})) =:= undefined) orelse ((fun(Target_N66190) -> (get({Target_N66190, '$class'})):length(Target_N66190) end)((get({get({This, itemInterface}), '$class'})):getId(get({This, itemInterface}))) < 1)) orelse ((fun(Target_N66227) -> (get({Target_N66227, '$class'})):length(Target_N66227) end)((get({get({This, itemInterface}), '$class'})):getId(get({This, itemInterface}))) > get(allbinary_java:static_key('AbSqlData', 'MAXNUM')))) of
                true ->
                throw({'$return', false});
                false -> ok
            end,
            StringValidationUtil = 'StringValidationUtil':getInstance(),
            case (((get({get({This, itemInterface}), '$class'})):getId(get({This, itemInterface})) =/= undefined) andalso (not (get({StringValidationUtil, '$class'})):isNumber(StringValidationUtil, (get({get({This, itemInterface}), '$class'})):getId(get({This, itemInterface}))))) of
                true ->
                throw({'$return', false});
                false -> ok
            end,
            case ((((get({get({This, itemInterface}), '$class'})):getNumber(get({This, itemInterface})) =:= undefined) orelse ((fun(Target_N66491) -> (get({Target_N66491, '$class'})):length(Target_N66491) end)((get({get({This, itemInterface}), '$class'})):getNumber(get({This, itemInterface}))) < 1)) orelse ((fun(Target_N66528) -> (get({Target_N66528, '$class'})):length(Target_N66528) end)((get({get({This, itemInterface}), '$class'})):getNumber(get({This, itemInterface}))) > get(allbinary_java:static_key('AbSqlData', 'MAXNUM')))) of
                true ->
                throw({'$return', false});
                false -> ok
            end,
            case (((get({get({This, itemInterface}), '$class'})):getNumber(get({This, itemInterface})) =/= undefined) andalso (not (get({StringValidationUtil, '$class'})):isNumber(StringValidationUtil, (get({get({This, itemInterface}), '$class'})):getNumber(get({This, itemInterface}))))) of
                true ->
                throw({'$return', false});
                false -> ok
            end,
            case ((((get({get({This, itemInterface}), '$class'})):getInBaskets(get({This, itemInterface})) =:= undefined) orelse ((fun(Target_N66749) -> (get({Target_N66749, '$class'})):length(Target_N66749) end)((get({get({This, itemInterface}), '$class'})):getInBaskets(get({This, itemInterface}))) < 1)) orelse ((fun(Target_N66786) -> (get({Target_N66786, '$class'})):length(Target_N66786) end)((get({get({This, itemInterface}), '$class'})):getInBaskets(get({This, itemInterface}))) > get(allbinary_java:static_key('AbSqlData', 'MAXNUM')))) of
                true ->
                throw({'$return', false});
                false -> ok
            end,
            case (((get({get({This, itemInterface}), '$class'})):getInBaskets(get({This, itemInterface})) =/= undefined) andalso (not (get({StringValidationUtil, '$class'})):isNumber(StringValidationUtil, (get({get({This, itemInterface}), '$class'})):getInBaskets(get({This, itemInterface}))))) of
                true ->
                throw({'$return', false});
                false -> ok
            end,
            case ((((get({get({This, itemInterface}), '$class'})):getWeight(get({This, itemInterface})) =:= undefined) orelse ((fun(Target_N67007) -> (get({Target_N67007, '$class'})):length(Target_N67007) end)((get({get({This, itemInterface}), '$class'})):getWeight(get({This, itemInterface}))) < 1)) orelse ((fun(Target_N67044) -> (get({Target_N67044, '$class'})):length(Target_N67044) end)((get({get({This, itemInterface}), '$class'})):getWeight(get({This, itemInterface}))) > get({This, 'MAXWEIGHT'}))) of
                true ->
                throw({'$return', false});
                false -> ok
            end,
            case (((get({get({This, itemInterface}), '$class'})):getWeight(get({This, itemInterface})) =/= undefined) andalso (not (get({StringValidationUtil, '$class'})):isNumber(StringValidationUtil, (get({get({This, itemInterface}), '$class'})):getWeight(get({This, itemInterface}))))) of
                true ->
                throw({'$return', false});
                false -> ok
            end,
            case ((((get({get({This, itemInterface}), '$class'})):getEnabled(get({This, itemInterface})) =:= undefined) orelse ((fun(Target_N67260) -> (get({Target_N67260, '$class'})):length(Target_N67260) end)((get({get({This, itemInterface}), '$class'})):getEnabled(get({This, itemInterface}))) < 1)) orelse ((fun(Target_N67297) -> (get({Target_N67297, '$class'})):length(Target_N67297) end)((get({get({This, itemInterface}), '$class'})):getEnabled(get({This, itemInterface}))) > get(allbinary_java:static_key('AbSqlData', 'MAXSTRING')))) of
                true ->
                throw({'$return', false});
                false -> ok
            end,
            case ((((get({get({This, itemInterface}), '$class'})):getNewOrUsed(get({This, itemInterface})) =:= undefined) orelse ((fun(Target_N67412) -> (get({Target_N67412, '$class'})):length(Target_N67412) end)((get({get({This, itemInterface}), '$class'})):getNewOrUsed(get({This, itemInterface}))) < 1)) orelse ((fun(Target_N67449) -> (get({Target_N67449, '$class'})):length(Target_N67449) end)((get({get({This, itemInterface}), '$class'})):getNewOrUsed(get({This, itemInterface}))) > get(allbinary_java:static_key('AbSqlData', 'MAXSTRING')))) of
                true ->
                throw({'$return', false});
                false -> ok
            end,
            case ((((get({get({This, itemInterface}), '$class'})):getSummary(get({This, itemInterface})) =:= undefined) orelse ((fun(Target_N67564) -> (get({Target_N67564, '$class'})):length(Target_N67564) end)((get({get({This, itemInterface}), '$class'})):getSummary(get({This, itemInterface}))) < 1)) orelse ((fun(Target_N67601) -> (get({Target_N67601, '$class'})):length(Target_N67601) end)((get({get({This, itemInterface}), '$class'})):getSummary(get({This, itemInterface}))) > get(allbinary_java:static_key('AbSqlData', 'MAXSTRING')))) of
                true ->
                throw({'$return', false});
                false -> ok
            end,
            case ((((get({get({This, itemInterface}), '$class'})):getDescription(get({This, itemInterface})) =:= undefined) orelse ((fun(Target_N67716) -> (get({Target_N67716, '$class'})):length(Target_N67716) end)((get({get({This, itemInterface}), '$class'})):getDescription(get({This, itemInterface}))) < 1)) orelse ((fun(Target_N67753) -> (get({Target_N67753, '$class'})):length(Target_N67753) end)((get({get({This, itemInterface}), '$class'})):getDescription(get({This, itemInterface}))) > get(allbinary_java:static_key('AbSqlData', 'MAXBLOB')))) of
                true ->
                throw({'$return', false});
                false -> ok
            end,
            case ((((get({get({This, itemInterface}), '$class'})):getKeywords(get({This, itemInterface})) =:= undefined) orelse ((fun(Target_N67872) -> (get({Target_N67872, '$class'})):length(Target_N67872) end)((get({get({This, itemInterface}), '$class'})):getKeywords(get({This, itemInterface}))) < 1)) orelse ((fun(Target_N67909) -> (get({Target_N67909, '$class'})):length(Target_N67909) end)((get({get({This, itemInterface}), '$class'})):getKeywords(get({This, itemInterface}))) > get(allbinary_java:static_key('AbSqlData', 'MAXSTRING')))) of
                true ->
                throw({'$return', false});
                false -> ok
            end,
            case ((((get({get({This, itemInterface}), '$class'})):getCategory(get({This, itemInterface})) =:= undefined) orelse ((fun(Target_N68024) -> (get({Target_N68024, '$class'})):length(Target_N68024) end)((get({get({This, itemInterface}), '$class'})):getCategory(get({This, itemInterface}))) < 1)) orelse ((fun(Target_N68061) -> (get({Target_N68061, '$class'})):length(Target_N68061) end)((get({get({This, itemInterface}), '$class'})):getCategory(get({This, itemInterface}))) > get(allbinary_java:static_key('AbSqlData', 'MAXSTRING')))) of
                true ->
                throw({'$return', false});
                false -> ok
            end,
            case ((((get({get({This, itemInterface}), '$class'})):getType(get({This, itemInterface})) =:= undefined) orelse ((fun(Target_N68176) -> (get({Target_N68176, '$class'})):length(Target_N68176) end)((get({get({This, itemInterface}), '$class'})):getType(get({This, itemInterface}))) < 1)) orelse ((fun(Target_N68213) -> (get({Target_N68213, '$class'})):length(Target_N68213) end)((get({get({This, itemInterface}), '$class'})):getType(get({This, itemInterface}))) > get(allbinary_java:static_key('AbSqlData', 'MAXSTRING')))) of
                true ->
                throw({'$return', false});
                false -> ok
            end,
            case (((get({get({This, itemInterface}), '$class'})):getPrice(get({This, itemInterface})) =:= undefined) orelse (not (fun(Target_N68324) -> (get({Target_N68324, '$class'})):isValid(Target_N68324) end)((get({get({This, itemInterface}), '$class'})):getPrice(get({This, itemInterface}))))) of
                true ->
                throw({'$return', false});
                false -> ok
            end,
            case ((((get({get({This, itemInterface}), '$class'})):getCustoms(get({This, itemInterface})) =:= undefined) orelse ((fun(Target_N68427) -> (get({Target_N68427, '$class'})):length(Target_N68427) end)((get({get({This, itemInterface}), '$class'})):getCustoms(get({This, itemInterface}))) < 1)) orelse ((fun(Target_N68464) -> (get({Target_N68464, '$class'})):length(Target_N68464) end)((get({get({This, itemInterface}), '$class'})):getCustoms(get({This, itemInterface}))) > get(allbinary_java:static_key('AbSqlData', 'MAXNUM')))) of
                true ->
                throw({'$return', false});
                false -> ok
            end,
            case ((((get({get({This, itemInterface}), '$class'})):getDownloads(get({This, itemInterface})) =:= undefined) orelse ((fun(Target_N68583) -> (get({Target_N68583, '$class'})):length(Target_N68583) end)((get({get({This, itemInterface}), '$class'})):getDownloads(get({This, itemInterface}))) < 1)) orelse ((fun(Target_N68620) -> (get({Target_N68620, '$class'})):length(Target_N68620) end)((get({get({This, itemInterface}), '$class'})):getDownloads(get({This, itemInterface}))) > get(allbinary_java:static_key('AbSqlData', 'MAXNUM')))) of
                true ->
                throw({'$return', false});
                false -> ok
            end,
            case ((((get({get({This, itemInterface}), '$class'})):getGroups(get({This, itemInterface})) =:= undefined) orelse ((fun(Target_N68735) -> (get({Target_N68735, '$class'})):length(Target_N68735) end)((get({get({This, itemInterface}), '$class'})):getGroups(get({This, itemInterface}))) < 1)) orelse ((fun(Target_N68772) -> (get({Target_N68772, '$class'})):length(Target_N68772) end)((get({get({This, itemInterface}), '$class'})):getGroups(get({This, itemInterface}))) > get(allbinary_java:static_key('AbSqlData', 'MAXNUM')))) of
                true ->
                throw({'$return', false});
                false -> ok
            end,
            case ((((get({get({This, itemInterface}), '$class'})):getOptions(get({This, itemInterface})) =:= undefined) orelse ((fun(Target_N68887) -> (get({Target_N68887, '$class'})):length(Target_N68887) end)((get({get({This, itemInterface}), '$class'})):getOptions(get({This, itemInterface}))) < 1)) orelse ((fun(Target_N68924) -> (get({Target_N68924, '$class'})):length(Target_N68924) end)((get({get({This, itemInterface}), '$class'})):getOptions(get({This, itemInterface}))) > get(allbinary_java:static_key('AbSqlData', 'MAXNUM')))) of
                true ->
                throw({'$return', false});
                false -> ok
            end,
            case ((((get({get({This, itemInterface}), '$class'})):getPermissions(get({This, itemInterface})) =:= undefined) orelse ((fun(Target_N69039) -> (get({Target_N69039, '$class'})):length(Target_N69039) end)((get({get({This, itemInterface}), '$class'})):getPermissions(get({This, itemInterface}))) < 1)) orelse ((fun(Target_N69076) -> (get({Target_N69076, '$class'})):length(Target_N69076) end)((get({get({This, itemInterface}), '$class'})):getPermissions(get({This, itemInterface}))) > get(allbinary_java:static_key('AbSqlData', 'MAXNUM')))) of
                true ->
                throw({'$return', false});
                false -> ok
            end,
            case ((((get({get({This, itemInterface}), '$class'})):getSpecials(get({This, itemInterface})) =:= undefined) orelse ((fun(Target_N69191) -> (get({Target_N69191, '$class'})):length(Target_N69191) end)((get({get({This, itemInterface}), '$class'})):getSpecials(get({This, itemInterface}))) < 1)) orelse ((fun(Target_N69228) -> (get({Target_N69228, '$class'})):length(Target_N69228) end)((get({get({This, itemInterface}), '$class'})):getSpecials(get({This, itemInterface}))) > get(allbinary_java:static_key('AbSqlData', 'MAXNUM')))) of
                true ->
                throw({'$return', false});
                false -> ok
            end,
            throw({'$return', true})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            case (fun(Target_N69336) -> (get({Target_N69336, '$class'})):contains(Target_N69336, get({'LogConfigTypeFactory':getInstance(), 'SQLTAGSERROR'})) end)(get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (get({get({This, logUtil}), '$class'})):put(get({This, logUtil}), "Failed to validate form", This, get({get({This, commonStrings}), 'IS_VALID'}), E);
                false -> ok
            end,
            throw({'$return', false})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

validationInfo(This) ->
        try
        try
            StringBuffer = 'StringMaker':new(),
            case ((((get({get({This, itemInterface}), '$class'})):getId(get({This, itemInterface})) =:= undefined) orelse ((fun(Target_N69616) -> (get({Target_N69616, '$class'})):length(Target_N69616) end)((get({get({This, itemInterface}), '$class'})):getId(get({This, itemInterface}))) < 1)) orelse ((fun(Target_N69653) -> (get({Target_N69653, '$class'})):length(Target_N69653) end)((get({get({This, itemInterface}), '$class'})):getId(get({This, itemInterface}))) > get(allbinary_java:static_key('AbSqlData', 'MAXNUM')))) of
                true ->
                (get({StringBuffer, '$class'})):append(StringBuffer, allbinary_java:string_concat([allbinary_java:string_concat(["Id is invalid. Must be number < ", get(allbinary_java:static_key('AbSqlData', 'MAXNUM'))]), " and > 0 digits.<br />"]));
                false -> ok
            end,
            StringValidationUtil = 'StringValidationUtil':getInstance(),
            case (((get({get({This, itemInterface}), '$class'})):getId(get({This, itemInterface})) =/= undefined) andalso (not (get({StringValidationUtil, '$class'})):isNumber(StringValidationUtil, (get({get({This, itemInterface}), '$class'})):getId(get({This, itemInterface}))))) of
                true ->
                (get({StringBuffer, '$class'})):append(StringBuffer, "Id is invalid. Must be > 0.<br />");
                false -> ok
            end,
            case ((((get({get({This, itemInterface}), '$class'})):getNumber(get({This, itemInterface})) =:= undefined) orelse ((fun(Target_N69961) -> (get({Target_N69961, '$class'})):length(Target_N69961) end)((get({get({This, itemInterface}), '$class'})):getNumber(get({This, itemInterface}))) < 1)) orelse ((fun(Target_N69998) -> (get({Target_N69998, '$class'})):length(Target_N69998) end)((get({get({This, itemInterface}), '$class'})):getNumber(get({This, itemInterface}))) > get(allbinary_java:static_key('AbSqlData', 'MAXNUM')))) of
                true ->
                (get({StringBuffer, '$class'})):append(StringBuffer, allbinary_java:string_concat([allbinary_java:string_concat(["Number of items is invalid. Must be number < ", get(allbinary_java:static_key('AbSqlData', 'MAXNUM'))]), " and > 0 digits.<br />"]));
                false -> ok
            end,
            case (((get({get({This, itemInterface}), '$class'})):getNumber(get({This, itemInterface})) =/= undefined) andalso (not (get({StringValidationUtil, '$class'})):isNumber(StringValidationUtil, (get({get({This, itemInterface}), '$class'})):getNumber(get({This, itemInterface}))))) of
                true ->
                (get({StringBuffer, '$class'})):append(StringBuffer, "Number of items value is not a valid number.<br />");
                false -> ok
            end,
            case ((((get({get({This, itemInterface}), '$class'})):getInBaskets(get({This, itemInterface})) =:= undefined) orelse ((fun(Target_N70263) -> (get({Target_N70263, '$class'})):length(Target_N70263) end)((get({get({This, itemInterface}), '$class'})):getInBaskets(get({This, itemInterface}))) < 1)) orelse ((fun(Target_N70300) -> (get({Target_N70300, '$class'})):length(Target_N70300) end)((get({get({This, itemInterface}), '$class'})):getInBaskets(get({This, itemInterface}))) > get(allbinary_java:static_key('AbSqlData', 'MAXNUM')))) of
                true ->
                (get({StringBuffer, '$class'})):append(StringBuffer, allbinary_java:string_concat([allbinary_java:string_concat(["Number in baskets is invalid. Must be < ", get(allbinary_java:static_key('AbSqlData', 'MAXNUM'))]), " and > 0 digits.<br />"]));
                false -> ok
            end,
            case (((get({get({This, itemInterface}), '$class'})):getInBaskets(get({This, itemInterface})) =/= undefined) andalso (not (get({StringValidationUtil, '$class'})):isNumber(StringValidationUtil, (get({get({This, itemInterface}), '$class'})):getInBaskets(get({This, itemInterface}))))) of
                true ->
                (get({StringBuffer, '$class'})):append(StringBuffer, "In Baskets value is not a valid number.<br />");
                false -> ok
            end,
            case ((((get({get({This, itemInterface}), '$class'})):getWeight(get({This, itemInterface})) =:= undefined) orelse ((fun(Target_N70565) -> (get({Target_N70565, '$class'})):length(Target_N70565) end)((get({get({This, itemInterface}), '$class'})):getWeight(get({This, itemInterface}))) < 1)) orelse ((fun(Target_N70602) -> (get({Target_N70602, '$class'})):length(Target_N70602) end)((get({get({This, itemInterface}), '$class'})):getWeight(get({This, itemInterface}))) > get({This, 'MAXWEIGHT'}))) of
                true ->
                (get({StringBuffer, '$class'})):append(StringBuffer, allbinary_java:string_concat([allbinary_java:string_concat(["Weight value is invalid. Must be < ", get({This, 'MAXWEIGHT'})]), " and > 0 digits.<br />"]));
                false -> ok
            end,
            case (((get({get({This, itemInterface}), '$class'})):getWeight(get({This, itemInterface})) =/= undefined) andalso (not (get({StringValidationUtil, '$class'})):isNumber(StringValidationUtil, (get({get({This, itemInterface}), '$class'})):getWeight(get({This, itemInterface}))))) of
                true ->
                (get({StringBuffer, '$class'})):append(StringBuffer, "Weight value is not a valid number.<br />");
                false -> ok
            end,
            case ((((get({get({This, itemInterface}), '$class'})):getEnabled(get({This, itemInterface})) =:= undefined) orelse ((fun(Target_N70857) -> (get({Target_N70857, '$class'})):length(Target_N70857) end)((get({get({This, itemInterface}), '$class'})):getEnabled(get({This, itemInterface}))) < 1)) orelse ((fun(Target_N70894) -> (get({Target_N70894, '$class'})):length(Target_N70894) end)((get({get({This, itemInterface}), '$class'})):getEnabled(get({This, itemInterface}))) > get(allbinary_java:static_key('AbSqlData', 'MAXSTRING')))) of
                true ->
                (get({StringBuffer, '$class'})):append(StringBuffer, allbinary_java:string_concat([allbinary_java:string_concat(["For Sale value is invalid. Must be < ", get(allbinary_java:static_key('AbSqlData', 'MAXSTRING'))]), " and > 0 characters long.<br />"]));
                false -> ok
            end,
            case ((((get({get({This, itemInterface}), '$class'})):getNewOrUsed(get({This, itemInterface})) =:= undefined) orelse ((fun(Target_N71046) -> (get({Target_N71046, '$class'})):length(Target_N71046) end)((get({get({This, itemInterface}), '$class'})):getNewOrUsed(get({This, itemInterface}))) < 1)) orelse ((fun(Target_N71083) -> (get({Target_N71083, '$class'})):length(Target_N71083) end)((get({get({This, itemInterface}), '$class'})):getNewOrUsed(get({This, itemInterface}))) > get(allbinary_java:static_key('AbSqlData', 'MAXSTRING')))) of
                true ->
                (get({StringBuffer, '$class'})):append(StringBuffer, allbinary_java:string_concat([allbinary_java:string_concat(["New Or Used value is invalid. Must be < ", get(allbinary_java:static_key('AbSqlData', 'MAXSTRING'))]), " and > 0 characters long.<br />"]));
                false -> ok
            end,
            case ((((get({get({This, itemInterface}), '$class'})):getSummary(get({This, itemInterface})) =:= undefined) orelse ((fun(Target_N71235) -> (get({Target_N71235, '$class'})):length(Target_N71235) end)((get({get({This, itemInterface}), '$class'})):getSummary(get({This, itemInterface}))) < 1)) orelse ((fun(Target_N71272) -> (get({Target_N71272, '$class'})):length(Target_N71272) end)((get({get({This, itemInterface}), '$class'})):getSummary(get({This, itemInterface}))) > get(allbinary_java:static_key('AbSqlData', 'MAXSTRING')))) of
                true ->
                (get({StringBuffer, '$class'})):append(StringBuffer, allbinary_java:string_concat([allbinary_java:string_concat(["Summary value is invalid. Must be < ", get(allbinary_java:static_key('AbSqlData', 'MAXSTRING'))]), " and > 0 characters long.<br />"]));
                false -> ok
            end,
            case ((((get({get({This, itemInterface}), '$class'})):getDescription(get({This, itemInterface})) =:= undefined) orelse ((fun(Target_N71424) -> (get({Target_N71424, '$class'})):length(Target_N71424) end)((get({get({This, itemInterface}), '$class'})):getDescription(get({This, itemInterface}))) < 1)) orelse ((fun(Target_N71461) -> (get({Target_N71461, '$class'})):length(Target_N71461) end)((get({get({This, itemInterface}), '$class'})):getDescription(get({This, itemInterface}))) > get(allbinary_java:static_key('AbSqlData', 'MAXBLOB')))) of
                true ->
                (get({StringBuffer, '$class'})):append(StringBuffer, allbinary_java:string_concat([allbinary_java:string_concat(["Description value is invalid. Must be < ", get(allbinary_java:static_key('AbSqlData', 'MAXBLOB'))]), " and > 0 characters long.<br />"]));
                false -> ok
            end,
            case ((((get({get({This, itemInterface}), '$class'})):getKeywords(get({This, itemInterface})) =:= undefined) orelse ((fun(Target_N71617) -> (get({Target_N71617, '$class'})):length(Target_N71617) end)((get({get({This, itemInterface}), '$class'})):getKeywords(get({This, itemInterface}))) < 1)) orelse ((fun(Target_N71654) -> (get({Target_N71654, '$class'})):length(Target_N71654) end)((get({get({This, itemInterface}), '$class'})):getKeywords(get({This, itemInterface}))) > get(allbinary_java:static_key('AbSqlData', 'MAXSTRING')))) of
                true ->
                (get({StringBuffer, '$class'})):append(StringBuffer, allbinary_java:string_concat([allbinary_java:string_concat(["Keywords value is invalid. Must be < ", get(allbinary_java:static_key('AbSqlData', 'MAXSTRING'))]), " and > 0 characters long.<br />"]));
                false -> ok
            end,
            case ((((get({get({This, itemInterface}), '$class'})):getCategory(get({This, itemInterface})) =:= undefined) orelse ((fun(Target_N71806) -> (get({Target_N71806, '$class'})):length(Target_N71806) end)((get({get({This, itemInterface}), '$class'})):getCategory(get({This, itemInterface}))) < 1)) orelse ((fun(Target_N71843) -> (get({Target_N71843, '$class'})):length(Target_N71843) end)((get({get({This, itemInterface}), '$class'})):getCategory(get({This, itemInterface}))) > get(allbinary_java:static_key('AbSqlData', 'MAXSTRING')))) of
                true ->
                (get({StringBuffer, '$class'})):append(StringBuffer, allbinary_java:string_concat([allbinary_java:string_concat(["Category value is invalid. Must be < ", get(allbinary_java:static_key('AbSqlData', 'MAXSTRING'))]), " and > 0 characters long.<br />"]));
                false -> ok
            end,
            case ((((get({get({This, itemInterface}), '$class'})):getType(get({This, itemInterface})) =:= undefined) orelse ((fun(Target_N71999) -> (get({Target_N71999, '$class'})):length(Target_N71999) end)((get({get({This, itemInterface}), '$class'})):getType(get({This, itemInterface}))) < 1)) orelse ((fun(Target_N72036) -> (get({Target_N72036, '$class'})):length(Target_N72036) end)((get({get({This, itemInterface}), '$class'})):getType(get({This, itemInterface}))) > get(allbinary_java:static_key('AbSqlData', 'MAXSTRING')))) of
                true ->
                (get({StringBuffer, '$class'})):append(StringBuffer, allbinary_java:string_concat([allbinary_java:string_concat(["Type value is invalid. Must be < ", get(allbinary_java:static_key('AbSqlData', 'MAXSTRING'))]), " and > 0 characters long.<br />"]));
                false -> ok
            end,
            case (((get({get({This, itemInterface}), '$class'})):getPrice(get({This, itemInterface})) =:= undefined) orelse (not (fun(Target_N72184) -> (get({Target_N72184, '$class'})):isValid(Target_N72184) end)((get({get({This, itemInterface}), '$class'})):getPrice(get({This, itemInterface}))))) of
                true ->
                (get({StringBuffer, '$class'})):append(StringBuffer, allbinary_java:string_concat([allbinary_java:string_concat(["Price value is invalid. Must be < ", get({This, 'MAXPRICE'})]), " and > 0 in length.<br />"]));
                false -> ok
            end,
            case ((((get({get({This, itemInterface}), '$class'})):getCustoms(get({This, itemInterface})) =:= undefined) orelse ((fun(Target_N72319) -> (get({Target_N72319, '$class'})):length(Target_N72319) end)((get({get({This, itemInterface}), '$class'})):getCustoms(get({This, itemInterface}))) < 1)) orelse ((fun(Target_N72356) -> (get({Target_N72356, '$class'})):length(Target_N72356) end)((get({get({This, itemInterface}), '$class'})):getCustoms(get({This, itemInterface}))) > get(allbinary_java:static_key('AbSqlData', 'MAXNUM')))) of
                true ->
                (get({StringBuffer, '$class'})):append(StringBuffer, allbinary_java:string_concat([allbinary_java:string_concat(["Custom items value is invalid. Must be number < ", get(allbinary_java:static_key('AbSqlData', 'MAXNUM'))]), " and > 0 digits.<br />"]));
                false -> ok
            end,
            case ((((get({get({This, itemInterface}), '$class'})):getDownloads(get({This, itemInterface})) =:= undefined) orelse ((fun(Target_N72512) -> (get({Target_N72512, '$class'})):length(Target_N72512) end)((get({get({This, itemInterface}), '$class'})):getDownloads(get({This, itemInterface}))) < 1)) orelse ((fun(Target_N72549) -> (get({Target_N72549, '$class'})):length(Target_N72549) end)((get({get({This, itemInterface}), '$class'})):getDownloads(get({This, itemInterface}))) > get(allbinary_java:static_key('AbSqlData', 'MAXNUM')))) of
                true ->
                (get({StringBuffer, '$class'})):append(StringBuffer, allbinary_java:string_concat([allbinary_java:string_concat(["Downloadable item value is invalid. Must be number < ", get(allbinary_java:static_key('AbSqlData', 'MAXNUM'))]), " and > 0 digits.<br />"]));
                false -> ok
            end,
            case ((((get({get({This, itemInterface}), '$class'})):getGroups(get({This, itemInterface})) =:= undefined) orelse ((fun(Target_N72701) -> (get({Target_N72701, '$class'})):length(Target_N72701) end)((get({get({This, itemInterface}), '$class'})):getGroups(get({This, itemInterface}))) < 1)) orelse ((fun(Target_N72738) -> (get({Target_N72738, '$class'})):length(Target_N72738) end)((get({get({This, itemInterface}), '$class'})):getGroups(get({This, itemInterface}))) > get(allbinary_java:static_key('AbSqlData', 'MAXNUM')))) of
                true ->
                (get({StringBuffer, '$class'})):append(StringBuffer, allbinary_java:string_concat([allbinary_java:string_concat(["Group item value is invalid. Must be number < ", get(allbinary_java:static_key('AbSqlData', 'MAXNUM'))]), " and > 0 digits.<br />"]));
                false -> ok
            end,
            case ((((get({get({This, itemInterface}), '$class'})):getOptions(get({This, itemInterface})) =:= undefined) orelse ((fun(Target_N72890) -> (get({Target_N72890, '$class'})):length(Target_N72890) end)((get({get({This, itemInterface}), '$class'})):getOptions(get({This, itemInterface}))) < 1)) orelse ((fun(Target_N72927) -> (get({Target_N72927, '$class'})):length(Target_N72927) end)((get({get({This, itemInterface}), '$class'})):getOptions(get({This, itemInterface}))) > get(allbinary_java:static_key('AbSqlData', 'MAXNUM')))) of
                true ->
                (get({StringBuffer, '$class'})):append(StringBuffer, allbinary_java:string_concat([allbinary_java:string_concat(["Option item value is invalid. Must be number < ", get(allbinary_java:static_key('AbSqlData', 'MAXNUM'))]), " and > 0 digits.<br />"]));
                false -> ok
            end,
            case ((((get({get({This, itemInterface}), '$class'})):getPermissions(get({This, itemInterface})) =:= undefined) orelse ((fun(Target_N73079) -> (get({Target_N73079, '$class'})):length(Target_N73079) end)((get({get({This, itemInterface}), '$class'})):getPermissions(get({This, itemInterface}))) < 1)) orelse ((fun(Target_N73116) -> (get({Target_N73116, '$class'})):length(Target_N73116) end)((get({get({This, itemInterface}), '$class'})):getPermissions(get({This, itemInterface}))) > get(allbinary_java:static_key('AbSqlData', 'MAXNUM')))) of
                true ->
                (get({StringBuffer, '$class'})):append(StringBuffer, allbinary_java:string_concat([allbinary_java:string_concat(["Permission item value is invalid. Must be number < ", get(allbinary_java:static_key('AbSqlData', 'MAXNUM'))]), " and > 0 digits.<br />"]));
                false -> ok
            end,
            case ((((get({get({This, itemInterface}), '$class'})):getSpecials(get({This, itemInterface})) =:= undefined) orelse ((fun(Target_N73268) -> (get({Target_N73268, '$class'})):length(Target_N73268) end)((get({get({This, itemInterface}), '$class'})):getSpecials(get({This, itemInterface}))) < 1)) orelse ((fun(Target_N73305) -> (get({Target_N73305, '$class'})):length(Target_N73305) end)((get({get({This, itemInterface}), '$class'})):getSpecials(get({This, itemInterface}))) > get(allbinary_java:static_key('AbSqlData', 'MAXNUM')))) of
                true ->
                (get({StringBuffer, '$class'})):append(StringBuffer, allbinary_java:string_concat([allbinary_java:string_concat(["Special item value is invalid. Must be number < ", get(allbinary_java:static_key('AbSqlData', 'MAXNUM'))]), " and > 0 digits.<br />"]));
                false -> ok
            end,
            throw({'$return', (get({StringBuffer, '$class'})):toString(StringBuffer)})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            case (fun(Target_N73450) -> (get({Target_N73450, '$class'})):contains(Target_N73450, get({'LogConfigTypeFactory':getInstance(), 'SQLTAGSERROR'})) end)(get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (get({get({This, logUtil}), '$class'})):put(get({This, logUtil}), "Failed to generate validation error info", This, "validationInfo()", E);
                false -> ok
            end,
            throw({'$return', "Error Validating Form"})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

toValidationInfoDoc(This) ->
        undefined.

toValidationInfoNode(This, Document) ->
        undefined.

