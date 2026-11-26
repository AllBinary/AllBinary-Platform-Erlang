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
    erlang:put({This, logUtil}, 'LogUtil':getInstance()),
    erlang:put({This, 'MAXWEIGHT'}, 14),
    erlang:put({This, 'MAXPRICE'}, 14),
    allbinary_java:init_field(This, itemInterface, undefined),
    ok.


new(ItemInterface) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, ItemInterface),
    This.

'$init'(This, ItemInterface) ->
    'Validation':'$init'(This),
    init_fields(This),
        erlang:put({This, itemInterface}, ItemInterface).

isValid(This) ->
        try
        try
            case ((((fun(Target_N66163) -> (erlang:get({Target_N66163, '$class'})):getId(Target_N66163) end)(erlang:get({This, itemInterface})) =:= undefined) orelse ((fun(Target_N66190) -> (erlang:get({Target_N66190, '$class'})):length(Target_N66190) end)((fun(Target_N66197) -> (erlang:get({Target_N66197, '$class'})):getId(Target_N66197) end)(erlang:get({This, itemInterface}))) < 1)) orelse ((fun(Target_N66227) -> (erlang:get({Target_N66227, '$class'})):length(Target_N66227) end)((fun(Target_N66234) -> (erlang:get({Target_N66234, '$class'})):getId(Target_N66234) end)(erlang:get({This, itemInterface}))) > erlang:get(allbinary_java:static_key('AbSqlData', 'MAXNUM')))) of
                true ->
                throw({'$return', false});
                false -> ok
            end,
            StringValidationUtil = 'StringValidationUtil':getInstance(),
            case (((fun(Target_N66354) -> (erlang:get({Target_N66354, '$class'})):getId(Target_N66354) end)(erlang:get({This, itemInterface})) =/= undefined) andalso (not (erlang:get({StringValidationUtil, '$class'})):isNumber(StringValidationUtil, (fun(Target_N66398) -> (erlang:get({Target_N66398, '$class'})):getId(Target_N66398) end)(erlang:get({This, itemInterface}))))) of
                true ->
                throw({'$return', false});
                false -> ok
            end,
            case ((((fun(Target_N66464) -> (erlang:get({Target_N66464, '$class'})):getNumber(Target_N66464) end)(erlang:get({This, itemInterface})) =:= undefined) orelse ((fun(Target_N66491) -> (erlang:get({Target_N66491, '$class'})):length(Target_N66491) end)((fun(Target_N66498) -> (erlang:get({Target_N66498, '$class'})):getNumber(Target_N66498) end)(erlang:get({This, itemInterface}))) < 1)) orelse ((fun(Target_N66528) -> (erlang:get({Target_N66528, '$class'})):length(Target_N66528) end)((fun(Target_N66535) -> (erlang:get({Target_N66535, '$class'})):getNumber(Target_N66535) end)(erlang:get({This, itemInterface}))) > erlang:get(allbinary_java:static_key('AbSqlData', 'MAXNUM')))) of
                true ->
                throw({'$return', false});
                false -> ok
            end,
            case (((fun(Target_N66612) -> (erlang:get({Target_N66612, '$class'})):getNumber(Target_N66612) end)(erlang:get({This, itemInterface})) =/= undefined) andalso (not (erlang:get({StringValidationUtil, '$class'})):isNumber(StringValidationUtil, (fun(Target_N66656) -> (erlang:get({Target_N66656, '$class'})):getNumber(Target_N66656) end)(erlang:get({This, itemInterface}))))) of
                true ->
                throw({'$return', false});
                false -> ok
            end,
            case ((((fun(Target_N66722) -> (erlang:get({Target_N66722, '$class'})):getInBaskets(Target_N66722) end)(erlang:get({This, itemInterface})) =:= undefined) orelse ((fun(Target_N66749) -> (erlang:get({Target_N66749, '$class'})):length(Target_N66749) end)((fun(Target_N66756) -> (erlang:get({Target_N66756, '$class'})):getInBaskets(Target_N66756) end)(erlang:get({This, itemInterface}))) < 1)) orelse ((fun(Target_N66786) -> (erlang:get({Target_N66786, '$class'})):length(Target_N66786) end)((fun(Target_N66793) -> (erlang:get({Target_N66793, '$class'})):getInBaskets(Target_N66793) end)(erlang:get({This, itemInterface}))) > erlang:get(allbinary_java:static_key('AbSqlData', 'MAXNUM')))) of
                true ->
                throw({'$return', false});
                false -> ok
            end,
            case (((fun(Target_N66870) -> (erlang:get({Target_N66870, '$class'})):getInBaskets(Target_N66870) end)(erlang:get({This, itemInterface})) =/= undefined) andalso (not (erlang:get({StringValidationUtil, '$class'})):isNumber(StringValidationUtil, (fun(Target_N66914) -> (erlang:get({Target_N66914, '$class'})):getInBaskets(Target_N66914) end)(erlang:get({This, itemInterface}))))) of
                true ->
                throw({'$return', false});
                false -> ok
            end,
            case ((((fun(Target_N66980) -> (erlang:get({Target_N66980, '$class'})):getWeight(Target_N66980) end)(erlang:get({This, itemInterface})) =:= undefined) orelse ((fun(Target_N67007) -> (erlang:get({Target_N67007, '$class'})):length(Target_N67007) end)((fun(Target_N67014) -> (erlang:get({Target_N67014, '$class'})):getWeight(Target_N67014) end)(erlang:get({This, itemInterface}))) < 1)) orelse ((fun(Target_N67044) -> (erlang:get({Target_N67044, '$class'})):length(Target_N67044) end)((fun(Target_N67051) -> (erlang:get({Target_N67051, '$class'})):getWeight(Target_N67051) end)(erlang:get({This, itemInterface}))) > erlang:get({This, 'MAXWEIGHT'}))) of
                true ->
                throw({'$return', false});
                false -> ok
            end,
            case (((fun(Target_N67123) -> (erlang:get({Target_N67123, '$class'})):getWeight(Target_N67123) end)(erlang:get({This, itemInterface})) =/= undefined) andalso (not (erlang:get({StringValidationUtil, '$class'})):isNumber(StringValidationUtil, (fun(Target_N67167) -> (erlang:get({Target_N67167, '$class'})):getWeight(Target_N67167) end)(erlang:get({This, itemInterface}))))) of
                true ->
                throw({'$return', false});
                false -> ok
            end,
            case ((((fun(Target_N67233) -> (erlang:get({Target_N67233, '$class'})):getEnabled(Target_N67233) end)(erlang:get({This, itemInterface})) =:= undefined) orelse ((fun(Target_N67260) -> (erlang:get({Target_N67260, '$class'})):length(Target_N67260) end)((fun(Target_N67267) -> (erlang:get({Target_N67267, '$class'})):getEnabled(Target_N67267) end)(erlang:get({This, itemInterface}))) < 1)) orelse ((fun(Target_N67297) -> (erlang:get({Target_N67297, '$class'})):length(Target_N67297) end)((fun(Target_N67304) -> (erlang:get({Target_N67304, '$class'})):getEnabled(Target_N67304) end)(erlang:get({This, itemInterface}))) > erlang:get(allbinary_java:static_key('AbSqlData', 'MAXSTRING')))) of
                true ->
                throw({'$return', false});
                false -> ok
            end,
            case ((((fun(Target_N67385) -> (erlang:get({Target_N67385, '$class'})):getNewOrUsed(Target_N67385) end)(erlang:get({This, itemInterface})) =:= undefined) orelse ((fun(Target_N67412) -> (erlang:get({Target_N67412, '$class'})):length(Target_N67412) end)((fun(Target_N67419) -> (erlang:get({Target_N67419, '$class'})):getNewOrUsed(Target_N67419) end)(erlang:get({This, itemInterface}))) < 1)) orelse ((fun(Target_N67449) -> (erlang:get({Target_N67449, '$class'})):length(Target_N67449) end)((fun(Target_N67456) -> (erlang:get({Target_N67456, '$class'})):getNewOrUsed(Target_N67456) end)(erlang:get({This, itemInterface}))) > erlang:get(allbinary_java:static_key('AbSqlData', 'MAXSTRING')))) of
                true ->
                throw({'$return', false});
                false -> ok
            end,
            case ((((fun(Target_N67537) -> (erlang:get({Target_N67537, '$class'})):getSummary(Target_N67537) end)(erlang:get({This, itemInterface})) =:= undefined) orelse ((fun(Target_N67564) -> (erlang:get({Target_N67564, '$class'})):length(Target_N67564) end)((fun(Target_N67571) -> (erlang:get({Target_N67571, '$class'})):getSummary(Target_N67571) end)(erlang:get({This, itemInterface}))) < 1)) orelse ((fun(Target_N67601) -> (erlang:get({Target_N67601, '$class'})):length(Target_N67601) end)((fun(Target_N67608) -> (erlang:get({Target_N67608, '$class'})):getSummary(Target_N67608) end)(erlang:get({This, itemInterface}))) > erlang:get(allbinary_java:static_key('AbSqlData', 'MAXSTRING')))) of
                true ->
                throw({'$return', false});
                false -> ok
            end,
            case ((((fun(Target_N67689) -> (erlang:get({Target_N67689, '$class'})):getDescription(Target_N67689) end)(erlang:get({This, itemInterface})) =:= undefined) orelse ((fun(Target_N67716) -> (erlang:get({Target_N67716, '$class'})):length(Target_N67716) end)((fun(Target_N67723) -> (erlang:get({Target_N67723, '$class'})):getDescription(Target_N67723) end)(erlang:get({This, itemInterface}))) < 1)) orelse ((fun(Target_N67753) -> (erlang:get({Target_N67753, '$class'})):length(Target_N67753) end)((fun(Target_N67760) -> (erlang:get({Target_N67760, '$class'})):getDescription(Target_N67760) end)(erlang:get({This, itemInterface}))) > erlang:get(allbinary_java:static_key('AbSqlData', 'MAXBLOB')))) of
                true ->
                throw({'$return', false});
                false -> ok
            end,
            case ((((fun(Target_N67845) -> (erlang:get({Target_N67845, '$class'})):getKeywords(Target_N67845) end)(erlang:get({This, itemInterface})) =:= undefined) orelse ((fun(Target_N67872) -> (erlang:get({Target_N67872, '$class'})):length(Target_N67872) end)((fun(Target_N67879) -> (erlang:get({Target_N67879, '$class'})):getKeywords(Target_N67879) end)(erlang:get({This, itemInterface}))) < 1)) orelse ((fun(Target_N67909) -> (erlang:get({Target_N67909, '$class'})):length(Target_N67909) end)((fun(Target_N67916) -> (erlang:get({Target_N67916, '$class'})):getKeywords(Target_N67916) end)(erlang:get({This, itemInterface}))) > erlang:get(allbinary_java:static_key('AbSqlData', 'MAXSTRING')))) of
                true ->
                throw({'$return', false});
                false -> ok
            end,
            case ((((fun(Target_N67997) -> (erlang:get({Target_N67997, '$class'})):getCategory(Target_N67997) end)(erlang:get({This, itemInterface})) =:= undefined) orelse ((fun(Target_N68024) -> (erlang:get({Target_N68024, '$class'})):length(Target_N68024) end)((fun(Target_N68031) -> (erlang:get({Target_N68031, '$class'})):getCategory(Target_N68031) end)(erlang:get({This, itemInterface}))) < 1)) orelse ((fun(Target_N68061) -> (erlang:get({Target_N68061, '$class'})):length(Target_N68061) end)((fun(Target_N68068) -> (erlang:get({Target_N68068, '$class'})):getCategory(Target_N68068) end)(erlang:get({This, itemInterface}))) > erlang:get(allbinary_java:static_key('AbSqlData', 'MAXSTRING')))) of
                true ->
                throw({'$return', false});
                false -> ok
            end,
            case ((((fun(Target_N68149) -> (erlang:get({Target_N68149, '$class'})):getType(Target_N68149) end)(erlang:get({This, itemInterface})) =:= undefined) orelse ((fun(Target_N68176) -> (erlang:get({Target_N68176, '$class'})):length(Target_N68176) end)((fun(Target_N68183) -> (erlang:get({Target_N68183, '$class'})):getType(Target_N68183) end)(erlang:get({This, itemInterface}))) < 1)) orelse ((fun(Target_N68213) -> (erlang:get({Target_N68213, '$class'})):length(Target_N68213) end)((fun(Target_N68220) -> (erlang:get({Target_N68220, '$class'})):getType(Target_N68220) end)(erlang:get({This, itemInterface}))) > erlang:get(allbinary_java:static_key('AbSqlData', 'MAXSTRING')))) of
                true ->
                throw({'$return', false});
                false -> ok
            end,
            case (((fun(Target_N68297) -> (erlang:get({Target_N68297, '$class'})):getPrice(Target_N68297) end)(erlang:get({This, itemInterface})) =:= undefined) orelse (not (fun(Target_N68324) -> (erlang:get({Target_N68324, '$class'})):isValid(Target_N68324) end)((fun(Target_N68331) -> (erlang:get({Target_N68331, '$class'})):getPrice(Target_N68331) end)(erlang:get({This, itemInterface}))))) of
                true ->
                throw({'$return', false});
                false -> ok
            end,
            case ((((fun(Target_N68400) -> (erlang:get({Target_N68400, '$class'})):getCustoms(Target_N68400) end)(erlang:get({This, itemInterface})) =:= undefined) orelse ((fun(Target_N68427) -> (erlang:get({Target_N68427, '$class'})):length(Target_N68427) end)((fun(Target_N68434) -> (erlang:get({Target_N68434, '$class'})):getCustoms(Target_N68434) end)(erlang:get({This, itemInterface}))) < 1)) orelse ((fun(Target_N68464) -> (erlang:get({Target_N68464, '$class'})):length(Target_N68464) end)((fun(Target_N68471) -> (erlang:get({Target_N68471, '$class'})):getCustoms(Target_N68471) end)(erlang:get({This, itemInterface}))) > erlang:get(allbinary_java:static_key('AbSqlData', 'MAXNUM')))) of
                true ->
                throw({'$return', false});
                false -> ok
            end,
            case ((((fun(Target_N68556) -> (erlang:get({Target_N68556, '$class'})):getDownloads(Target_N68556) end)(erlang:get({This, itemInterface})) =:= undefined) orelse ((fun(Target_N68583) -> (erlang:get({Target_N68583, '$class'})):length(Target_N68583) end)((fun(Target_N68590) -> (erlang:get({Target_N68590, '$class'})):getDownloads(Target_N68590) end)(erlang:get({This, itemInterface}))) < 1)) orelse ((fun(Target_N68620) -> (erlang:get({Target_N68620, '$class'})):length(Target_N68620) end)((fun(Target_N68627) -> (erlang:get({Target_N68627, '$class'})):getDownloads(Target_N68627) end)(erlang:get({This, itemInterface}))) > erlang:get(allbinary_java:static_key('AbSqlData', 'MAXNUM')))) of
                true ->
                throw({'$return', false});
                false -> ok
            end,
            case ((((fun(Target_N68708) -> (erlang:get({Target_N68708, '$class'})):getGroups(Target_N68708) end)(erlang:get({This, itemInterface})) =:= undefined) orelse ((fun(Target_N68735) -> (erlang:get({Target_N68735, '$class'})):length(Target_N68735) end)((fun(Target_N68742) -> (erlang:get({Target_N68742, '$class'})):getGroups(Target_N68742) end)(erlang:get({This, itemInterface}))) < 1)) orelse ((fun(Target_N68772) -> (erlang:get({Target_N68772, '$class'})):length(Target_N68772) end)((fun(Target_N68779) -> (erlang:get({Target_N68779, '$class'})):getGroups(Target_N68779) end)(erlang:get({This, itemInterface}))) > erlang:get(allbinary_java:static_key('AbSqlData', 'MAXNUM')))) of
                true ->
                throw({'$return', false});
                false -> ok
            end,
            case ((((fun(Target_N68860) -> (erlang:get({Target_N68860, '$class'})):getOptions(Target_N68860) end)(erlang:get({This, itemInterface})) =:= undefined) orelse ((fun(Target_N68887) -> (erlang:get({Target_N68887, '$class'})):length(Target_N68887) end)((fun(Target_N68894) -> (erlang:get({Target_N68894, '$class'})):getOptions(Target_N68894) end)(erlang:get({This, itemInterface}))) < 1)) orelse ((fun(Target_N68924) -> (erlang:get({Target_N68924, '$class'})):length(Target_N68924) end)((fun(Target_N68931) -> (erlang:get({Target_N68931, '$class'})):getOptions(Target_N68931) end)(erlang:get({This, itemInterface}))) > erlang:get(allbinary_java:static_key('AbSqlData', 'MAXNUM')))) of
                true ->
                throw({'$return', false});
                false -> ok
            end,
            case ((((fun(Target_N69012) -> (erlang:get({Target_N69012, '$class'})):getPermissions(Target_N69012) end)(erlang:get({This, itemInterface})) =:= undefined) orelse ((fun(Target_N69039) -> (erlang:get({Target_N69039, '$class'})):length(Target_N69039) end)((fun(Target_N69046) -> (erlang:get({Target_N69046, '$class'})):getPermissions(Target_N69046) end)(erlang:get({This, itemInterface}))) < 1)) orelse ((fun(Target_N69076) -> (erlang:get({Target_N69076, '$class'})):length(Target_N69076) end)((fun(Target_N69083) -> (erlang:get({Target_N69083, '$class'})):getPermissions(Target_N69083) end)(erlang:get({This, itemInterface}))) > erlang:get(allbinary_java:static_key('AbSqlData', 'MAXNUM')))) of
                true ->
                throw({'$return', false});
                false -> ok
            end,
            case ((((fun(Target_N69164) -> (erlang:get({Target_N69164, '$class'})):getSpecials(Target_N69164) end)(erlang:get({This, itemInterface})) =:= undefined) orelse ((fun(Target_N69191) -> (erlang:get({Target_N69191, '$class'})):length(Target_N69191) end)((fun(Target_N69198) -> (erlang:get({Target_N69198, '$class'})):getSpecials(Target_N69198) end)(erlang:get({This, itemInterface}))) < 1)) orelse ((fun(Target_N69228) -> (erlang:get({Target_N69228, '$class'})):length(Target_N69228) end)((fun(Target_N69235) -> (erlang:get({Target_N69235, '$class'})):getSpecials(Target_N69235) end)(erlang:get({This, itemInterface}))) > erlang:get(allbinary_java:static_key('AbSqlData', 'MAXNUM')))) of
                true ->
                throw({'$return', false});
                false -> ok
            end,
            throw({'$return', true})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            case (fun(Target_N69336) -> (erlang:get({Target_N69336, '$class'})):contains(Target_N69336, erlang:get({'LogConfigTypeFactory':getInstance(), 'SQLTAGSERROR'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N69395) -> (erlang:get({Target_N69395, '$class'})):put(Target_N69395, "Failed to validate form", This, erlang:get({erlang:get({This, commonStrings}), 'IS_VALID'}), E) end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            throw({'$return', false})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

validationInfo(This) ->
        try
        try
            StringBuffer = 'StringMaker':new(),
            case ((((fun(Target_N69589) -> (erlang:get({Target_N69589, '$class'})):getId(Target_N69589) end)(erlang:get({This, itemInterface})) =:= undefined) orelse ((fun(Target_N69616) -> (erlang:get({Target_N69616, '$class'})):length(Target_N69616) end)((fun(Target_N69623) -> (erlang:get({Target_N69623, '$class'})):getId(Target_N69623) end)(erlang:get({This, itemInterface}))) < 1)) orelse ((fun(Target_N69653) -> (erlang:get({Target_N69653, '$class'})):length(Target_N69653) end)((fun(Target_N69660) -> (erlang:get({Target_N69660, '$class'})):getId(Target_N69660) end)(erlang:get({This, itemInterface}))) > erlang:get(allbinary_java:static_key('AbSqlData', 'MAXNUM')))) of
                true ->
                (erlang:get({StringBuffer, '$class'})):append(StringBuffer, allbinary_java:string_concat([allbinary_java:string_concat(["Id is invalid. Must be number < ", erlang:get(allbinary_java:static_key('AbSqlData', 'MAXNUM'))]), " and > 0 digits.<br />"]));
                false -> ok
            end,
            StringValidationUtil = 'StringValidationUtil':getInstance(),
            case (((fun(Target_N69817) -> (erlang:get({Target_N69817, '$class'})):getId(Target_N69817) end)(erlang:get({This, itemInterface})) =/= undefined) andalso (not (erlang:get({StringValidationUtil, '$class'})):isNumber(StringValidationUtil, (fun(Target_N69861) -> (erlang:get({Target_N69861, '$class'})):getId(Target_N69861) end)(erlang:get({This, itemInterface}))))) of
                true ->
                (erlang:get({StringBuffer, '$class'})):append(StringBuffer, "Id is invalid. Must be > 0.<br />");
                false -> ok
            end,
            case ((((fun(Target_N69934) -> (erlang:get({Target_N69934, '$class'})):getNumber(Target_N69934) end)(erlang:get({This, itemInterface})) =:= undefined) orelse ((fun(Target_N69961) -> (erlang:get({Target_N69961, '$class'})):length(Target_N69961) end)((fun(Target_N69968) -> (erlang:get({Target_N69968, '$class'})):getNumber(Target_N69968) end)(erlang:get({This, itemInterface}))) < 1)) orelse ((fun(Target_N69998) -> (erlang:get({Target_N69998, '$class'})):length(Target_N69998) end)((fun(Target_N70005) -> (erlang:get({Target_N70005, '$class'})):getNumber(Target_N70005) end)(erlang:get({This, itemInterface}))) > erlang:get(allbinary_java:static_key('AbSqlData', 'MAXNUM')))) of
                true ->
                (erlang:get({StringBuffer, '$class'})):append(StringBuffer, allbinary_java:string_concat([allbinary_java:string_concat(["Number of items is invalid. Must be number < ", erlang:get(allbinary_java:static_key('AbSqlData', 'MAXNUM'))]), " and > 0 digits.<br />"]));
                false -> ok
            end,
            case (((fun(Target_N70119) -> (erlang:get({Target_N70119, '$class'})):getNumber(Target_N70119) end)(erlang:get({This, itemInterface})) =/= undefined) andalso (not (erlang:get({StringValidationUtil, '$class'})):isNumber(StringValidationUtil, (fun(Target_N70163) -> (erlang:get({Target_N70163, '$class'})):getNumber(Target_N70163) end)(erlang:get({This, itemInterface}))))) of
                true ->
                (erlang:get({StringBuffer, '$class'})):append(StringBuffer, "Number of items value is not a valid number.<br />");
                false -> ok
            end,
            case ((((fun(Target_N70236) -> (erlang:get({Target_N70236, '$class'})):getInBaskets(Target_N70236) end)(erlang:get({This, itemInterface})) =:= undefined) orelse ((fun(Target_N70263) -> (erlang:get({Target_N70263, '$class'})):length(Target_N70263) end)((fun(Target_N70270) -> (erlang:get({Target_N70270, '$class'})):getInBaskets(Target_N70270) end)(erlang:get({This, itemInterface}))) < 1)) orelse ((fun(Target_N70300) -> (erlang:get({Target_N70300, '$class'})):length(Target_N70300) end)((fun(Target_N70307) -> (erlang:get({Target_N70307, '$class'})):getInBaskets(Target_N70307) end)(erlang:get({This, itemInterface}))) > erlang:get(allbinary_java:static_key('AbSqlData', 'MAXNUM')))) of
                true ->
                (erlang:get({StringBuffer, '$class'})):append(StringBuffer, allbinary_java:string_concat([allbinary_java:string_concat(["Number in baskets is invalid. Must be < ", erlang:get(allbinary_java:static_key('AbSqlData', 'MAXNUM'))]), " and > 0 digits.<br />"]));
                false -> ok
            end,
            case (((fun(Target_N70421) -> (erlang:get({Target_N70421, '$class'})):getInBaskets(Target_N70421) end)(erlang:get({This, itemInterface})) =/= undefined) andalso (not (erlang:get({StringValidationUtil, '$class'})):isNumber(StringValidationUtil, (fun(Target_N70465) -> (erlang:get({Target_N70465, '$class'})):getInBaskets(Target_N70465) end)(erlang:get({This, itemInterface}))))) of
                true ->
                (erlang:get({StringBuffer, '$class'})):append(StringBuffer, "In Baskets value is not a valid number.<br />");
                false -> ok
            end,
            case ((((fun(Target_N70538) -> (erlang:get({Target_N70538, '$class'})):getWeight(Target_N70538) end)(erlang:get({This, itemInterface})) =:= undefined) orelse ((fun(Target_N70565) -> (erlang:get({Target_N70565, '$class'})):length(Target_N70565) end)((fun(Target_N70572) -> (erlang:get({Target_N70572, '$class'})):getWeight(Target_N70572) end)(erlang:get({This, itemInterface}))) < 1)) orelse ((fun(Target_N70602) -> (erlang:get({Target_N70602, '$class'})):length(Target_N70602) end)((fun(Target_N70609) -> (erlang:get({Target_N70609, '$class'})):getWeight(Target_N70609) end)(erlang:get({This, itemInterface}))) > erlang:get({This, 'MAXWEIGHT'}))) of
                true ->
                (erlang:get({StringBuffer, '$class'})):append(StringBuffer, allbinary_java:string_concat([allbinary_java:string_concat(["Weight value is invalid. Must be < ", erlang:get({This, 'MAXWEIGHT'})]), " and > 0 digits.<br />"]));
                false -> ok
            end,
            case (((fun(Target_N70713) -> (erlang:get({Target_N70713, '$class'})):getWeight(Target_N70713) end)(erlang:get({This, itemInterface})) =/= undefined) andalso (not (erlang:get({StringValidationUtil, '$class'})):isNumber(StringValidationUtil, (fun(Target_N70757) -> (erlang:get({Target_N70757, '$class'})):getWeight(Target_N70757) end)(erlang:get({This, itemInterface}))))) of
                true ->
                (erlang:get({StringBuffer, '$class'})):append(StringBuffer, "Weight value is not a valid number.<br />");
                false -> ok
            end,
            case ((((fun(Target_N70830) -> (erlang:get({Target_N70830, '$class'})):getEnabled(Target_N70830) end)(erlang:get({This, itemInterface})) =:= undefined) orelse ((fun(Target_N70857) -> (erlang:get({Target_N70857, '$class'})):length(Target_N70857) end)((fun(Target_N70864) -> (erlang:get({Target_N70864, '$class'})):getEnabled(Target_N70864) end)(erlang:get({This, itemInterface}))) < 1)) orelse ((fun(Target_N70894) -> (erlang:get({Target_N70894, '$class'})):length(Target_N70894) end)((fun(Target_N70901) -> (erlang:get({Target_N70901, '$class'})):getEnabled(Target_N70901) end)(erlang:get({This, itemInterface}))) > erlang:get(allbinary_java:static_key('AbSqlData', 'MAXSTRING')))) of
                true ->
                (erlang:get({StringBuffer, '$class'})):append(StringBuffer, allbinary_java:string_concat([allbinary_java:string_concat(["For Sale value is invalid. Must be < ", erlang:get(allbinary_java:static_key('AbSqlData', 'MAXSTRING'))]), " and > 0 characters long.<br />"]));
                false -> ok
            end,
            case ((((fun(Target_N71019) -> (erlang:get({Target_N71019, '$class'})):getNewOrUsed(Target_N71019) end)(erlang:get({This, itemInterface})) =:= undefined) orelse ((fun(Target_N71046) -> (erlang:get({Target_N71046, '$class'})):length(Target_N71046) end)((fun(Target_N71053) -> (erlang:get({Target_N71053, '$class'})):getNewOrUsed(Target_N71053) end)(erlang:get({This, itemInterface}))) < 1)) orelse ((fun(Target_N71083) -> (erlang:get({Target_N71083, '$class'})):length(Target_N71083) end)((fun(Target_N71090) -> (erlang:get({Target_N71090, '$class'})):getNewOrUsed(Target_N71090) end)(erlang:get({This, itemInterface}))) > erlang:get(allbinary_java:static_key('AbSqlData', 'MAXSTRING')))) of
                true ->
                (erlang:get({StringBuffer, '$class'})):append(StringBuffer, allbinary_java:string_concat([allbinary_java:string_concat(["New Or Used value is invalid. Must be < ", erlang:get(allbinary_java:static_key('AbSqlData', 'MAXSTRING'))]), " and > 0 characters long.<br />"]));
                false -> ok
            end,
            case ((((fun(Target_N71208) -> (erlang:get({Target_N71208, '$class'})):getSummary(Target_N71208) end)(erlang:get({This, itemInterface})) =:= undefined) orelse ((fun(Target_N71235) -> (erlang:get({Target_N71235, '$class'})):length(Target_N71235) end)((fun(Target_N71242) -> (erlang:get({Target_N71242, '$class'})):getSummary(Target_N71242) end)(erlang:get({This, itemInterface}))) < 1)) orelse ((fun(Target_N71272) -> (erlang:get({Target_N71272, '$class'})):length(Target_N71272) end)((fun(Target_N71279) -> (erlang:get({Target_N71279, '$class'})):getSummary(Target_N71279) end)(erlang:get({This, itemInterface}))) > erlang:get(allbinary_java:static_key('AbSqlData', 'MAXSTRING')))) of
                true ->
                (erlang:get({StringBuffer, '$class'})):append(StringBuffer, allbinary_java:string_concat([allbinary_java:string_concat(["Summary value is invalid. Must be < ", erlang:get(allbinary_java:static_key('AbSqlData', 'MAXSTRING'))]), " and > 0 characters long.<br />"]));
                false -> ok
            end,
            case ((((fun(Target_N71397) -> (erlang:get({Target_N71397, '$class'})):getDescription(Target_N71397) end)(erlang:get({This, itemInterface})) =:= undefined) orelse ((fun(Target_N71424) -> (erlang:get({Target_N71424, '$class'})):length(Target_N71424) end)((fun(Target_N71431) -> (erlang:get({Target_N71431, '$class'})):getDescription(Target_N71431) end)(erlang:get({This, itemInterface}))) < 1)) orelse ((fun(Target_N71461) -> (erlang:get({Target_N71461, '$class'})):length(Target_N71461) end)((fun(Target_N71468) -> (erlang:get({Target_N71468, '$class'})):getDescription(Target_N71468) end)(erlang:get({This, itemInterface}))) > erlang:get(allbinary_java:static_key('AbSqlData', 'MAXBLOB')))) of
                true ->
                (erlang:get({StringBuffer, '$class'})):append(StringBuffer, allbinary_java:string_concat([allbinary_java:string_concat(["Description value is invalid. Must be < ", erlang:get(allbinary_java:static_key('AbSqlData', 'MAXBLOB'))]), " and > 0 characters long.<br />"]));
                false -> ok
            end,
            case ((((fun(Target_N71590) -> (erlang:get({Target_N71590, '$class'})):getKeywords(Target_N71590) end)(erlang:get({This, itemInterface})) =:= undefined) orelse ((fun(Target_N71617) -> (erlang:get({Target_N71617, '$class'})):length(Target_N71617) end)((fun(Target_N71624) -> (erlang:get({Target_N71624, '$class'})):getKeywords(Target_N71624) end)(erlang:get({This, itemInterface}))) < 1)) orelse ((fun(Target_N71654) -> (erlang:get({Target_N71654, '$class'})):length(Target_N71654) end)((fun(Target_N71661) -> (erlang:get({Target_N71661, '$class'})):getKeywords(Target_N71661) end)(erlang:get({This, itemInterface}))) > erlang:get(allbinary_java:static_key('AbSqlData', 'MAXSTRING')))) of
                true ->
                (erlang:get({StringBuffer, '$class'})):append(StringBuffer, allbinary_java:string_concat([allbinary_java:string_concat(["Keywords value is invalid. Must be < ", erlang:get(allbinary_java:static_key('AbSqlData', 'MAXSTRING'))]), " and > 0 characters long.<br />"]));
                false -> ok
            end,
            case ((((fun(Target_N71779) -> (erlang:get({Target_N71779, '$class'})):getCategory(Target_N71779) end)(erlang:get({This, itemInterface})) =:= undefined) orelse ((fun(Target_N71806) -> (erlang:get({Target_N71806, '$class'})):length(Target_N71806) end)((fun(Target_N71813) -> (erlang:get({Target_N71813, '$class'})):getCategory(Target_N71813) end)(erlang:get({This, itemInterface}))) < 1)) orelse ((fun(Target_N71843) -> (erlang:get({Target_N71843, '$class'})):length(Target_N71843) end)((fun(Target_N71850) -> (erlang:get({Target_N71850, '$class'})):getCategory(Target_N71850) end)(erlang:get({This, itemInterface}))) > erlang:get(allbinary_java:static_key('AbSqlData', 'MAXSTRING')))) of
                true ->
                (erlang:get({StringBuffer, '$class'})):append(StringBuffer, allbinary_java:string_concat([allbinary_java:string_concat(["Category value is invalid. Must be < ", erlang:get(allbinary_java:static_key('AbSqlData', 'MAXSTRING'))]), " and > 0 characters long.<br />"]));
                false -> ok
            end,
            case ((((fun(Target_N71972) -> (erlang:get({Target_N71972, '$class'})):getType(Target_N71972) end)(erlang:get({This, itemInterface})) =:= undefined) orelse ((fun(Target_N71999) -> (erlang:get({Target_N71999, '$class'})):length(Target_N71999) end)((fun(Target_N72006) -> (erlang:get({Target_N72006, '$class'})):getType(Target_N72006) end)(erlang:get({This, itemInterface}))) < 1)) orelse ((fun(Target_N72036) -> (erlang:get({Target_N72036, '$class'})):length(Target_N72036) end)((fun(Target_N72043) -> (erlang:get({Target_N72043, '$class'})):getType(Target_N72043) end)(erlang:get({This, itemInterface}))) > erlang:get(allbinary_java:static_key('AbSqlData', 'MAXSTRING')))) of
                true ->
                (erlang:get({StringBuffer, '$class'})):append(StringBuffer, allbinary_java:string_concat([allbinary_java:string_concat(["Type value is invalid. Must be < ", erlang:get(allbinary_java:static_key('AbSqlData', 'MAXSTRING'))]), " and > 0 characters long.<br />"]));
                false -> ok
            end,
            case (((fun(Target_N72157) -> (erlang:get({Target_N72157, '$class'})):getPrice(Target_N72157) end)(erlang:get({This, itemInterface})) =:= undefined) orelse (not (fun(Target_N72184) -> (erlang:get({Target_N72184, '$class'})):isValid(Target_N72184) end)((fun(Target_N72191) -> (erlang:get({Target_N72191, '$class'})):getPrice(Target_N72191) end)(erlang:get({This, itemInterface}))))) of
                true ->
                (erlang:get({StringBuffer, '$class'})):append(StringBuffer, allbinary_java:string_concat([allbinary_java:string_concat(["Price value is invalid. Must be < ", erlang:get({This, 'MAXPRICE'})]), " and > 0 in length.<br />"]));
                false -> ok
            end,
            case ((((fun(Target_N72292) -> (erlang:get({Target_N72292, '$class'})):getCustoms(Target_N72292) end)(erlang:get({This, itemInterface})) =:= undefined) orelse ((fun(Target_N72319) -> (erlang:get({Target_N72319, '$class'})):length(Target_N72319) end)((fun(Target_N72326) -> (erlang:get({Target_N72326, '$class'})):getCustoms(Target_N72326) end)(erlang:get({This, itemInterface}))) < 1)) orelse ((fun(Target_N72356) -> (erlang:get({Target_N72356, '$class'})):length(Target_N72356) end)((fun(Target_N72363) -> (erlang:get({Target_N72363, '$class'})):getCustoms(Target_N72363) end)(erlang:get({This, itemInterface}))) > erlang:get(allbinary_java:static_key('AbSqlData', 'MAXNUM')))) of
                true ->
                (erlang:get({StringBuffer, '$class'})):append(StringBuffer, allbinary_java:string_concat([allbinary_java:string_concat(["Custom items value is invalid. Must be number < ", erlang:get(allbinary_java:static_key('AbSqlData', 'MAXNUM'))]), " and > 0 digits.<br />"]));
                false -> ok
            end,
            case ((((fun(Target_N72485) -> (erlang:get({Target_N72485, '$class'})):getDownloads(Target_N72485) end)(erlang:get({This, itemInterface})) =:= undefined) orelse ((fun(Target_N72512) -> (erlang:get({Target_N72512, '$class'})):length(Target_N72512) end)((fun(Target_N72519) -> (erlang:get({Target_N72519, '$class'})):getDownloads(Target_N72519) end)(erlang:get({This, itemInterface}))) < 1)) orelse ((fun(Target_N72549) -> (erlang:get({Target_N72549, '$class'})):length(Target_N72549) end)((fun(Target_N72556) -> (erlang:get({Target_N72556, '$class'})):getDownloads(Target_N72556) end)(erlang:get({This, itemInterface}))) > erlang:get(allbinary_java:static_key('AbSqlData', 'MAXNUM')))) of
                true ->
                (erlang:get({StringBuffer, '$class'})):append(StringBuffer, allbinary_java:string_concat([allbinary_java:string_concat(["Downloadable item value is invalid. Must be number < ", erlang:get(allbinary_java:static_key('AbSqlData', 'MAXNUM'))]), " and > 0 digits.<br />"]));
                false -> ok
            end,
            case ((((fun(Target_N72674) -> (erlang:get({Target_N72674, '$class'})):getGroups(Target_N72674) end)(erlang:get({This, itemInterface})) =:= undefined) orelse ((fun(Target_N72701) -> (erlang:get({Target_N72701, '$class'})):length(Target_N72701) end)((fun(Target_N72708) -> (erlang:get({Target_N72708, '$class'})):getGroups(Target_N72708) end)(erlang:get({This, itemInterface}))) < 1)) orelse ((fun(Target_N72738) -> (erlang:get({Target_N72738, '$class'})):length(Target_N72738) end)((fun(Target_N72745) -> (erlang:get({Target_N72745, '$class'})):getGroups(Target_N72745) end)(erlang:get({This, itemInterface}))) > erlang:get(allbinary_java:static_key('AbSqlData', 'MAXNUM')))) of
                true ->
                (erlang:get({StringBuffer, '$class'})):append(StringBuffer, allbinary_java:string_concat([allbinary_java:string_concat(["Group item value is invalid. Must be number < ", erlang:get(allbinary_java:static_key('AbSqlData', 'MAXNUM'))]), " and > 0 digits.<br />"]));
                false -> ok
            end,
            case ((((fun(Target_N72863) -> (erlang:get({Target_N72863, '$class'})):getOptions(Target_N72863) end)(erlang:get({This, itemInterface})) =:= undefined) orelse ((fun(Target_N72890) -> (erlang:get({Target_N72890, '$class'})):length(Target_N72890) end)((fun(Target_N72897) -> (erlang:get({Target_N72897, '$class'})):getOptions(Target_N72897) end)(erlang:get({This, itemInterface}))) < 1)) orelse ((fun(Target_N72927) -> (erlang:get({Target_N72927, '$class'})):length(Target_N72927) end)((fun(Target_N72934) -> (erlang:get({Target_N72934, '$class'})):getOptions(Target_N72934) end)(erlang:get({This, itemInterface}))) > erlang:get(allbinary_java:static_key('AbSqlData', 'MAXNUM')))) of
                true ->
                (erlang:get({StringBuffer, '$class'})):append(StringBuffer, allbinary_java:string_concat([allbinary_java:string_concat(["Option item value is invalid. Must be number < ", erlang:get(allbinary_java:static_key('AbSqlData', 'MAXNUM'))]), " and > 0 digits.<br />"]));
                false -> ok
            end,
            case ((((fun(Target_N73052) -> (erlang:get({Target_N73052, '$class'})):getPermissions(Target_N73052) end)(erlang:get({This, itemInterface})) =:= undefined) orelse ((fun(Target_N73079) -> (erlang:get({Target_N73079, '$class'})):length(Target_N73079) end)((fun(Target_N73086) -> (erlang:get({Target_N73086, '$class'})):getPermissions(Target_N73086) end)(erlang:get({This, itemInterface}))) < 1)) orelse ((fun(Target_N73116) -> (erlang:get({Target_N73116, '$class'})):length(Target_N73116) end)((fun(Target_N73123) -> (erlang:get({Target_N73123, '$class'})):getPermissions(Target_N73123) end)(erlang:get({This, itemInterface}))) > erlang:get(allbinary_java:static_key('AbSqlData', 'MAXNUM')))) of
                true ->
                (erlang:get({StringBuffer, '$class'})):append(StringBuffer, allbinary_java:string_concat([allbinary_java:string_concat(["Permission item value is invalid. Must be number < ", erlang:get(allbinary_java:static_key('AbSqlData', 'MAXNUM'))]), " and > 0 digits.<br />"]));
                false -> ok
            end,
            case ((((fun(Target_N73241) -> (erlang:get({Target_N73241, '$class'})):getSpecials(Target_N73241) end)(erlang:get({This, itemInterface})) =:= undefined) orelse ((fun(Target_N73268) -> (erlang:get({Target_N73268, '$class'})):length(Target_N73268) end)((fun(Target_N73275) -> (erlang:get({Target_N73275, '$class'})):getSpecials(Target_N73275) end)(erlang:get({This, itemInterface}))) < 1)) orelse ((fun(Target_N73305) -> (erlang:get({Target_N73305, '$class'})):length(Target_N73305) end)((fun(Target_N73312) -> (erlang:get({Target_N73312, '$class'})):getSpecials(Target_N73312) end)(erlang:get({This, itemInterface}))) > erlang:get(allbinary_java:static_key('AbSqlData', 'MAXNUM')))) of
                true ->
                (erlang:get({StringBuffer, '$class'})):append(StringBuffer, allbinary_java:string_concat([allbinary_java:string_concat(["Special item value is invalid. Must be number < ", erlang:get(allbinary_java:static_key('AbSqlData', 'MAXNUM'))]), " and > 0 digits.<br />"]));
                false -> ok
            end,
            throw({'$return', (erlang:get({StringBuffer, '$class'})):toString(StringBuffer)})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            case (fun(Target_N73450) -> (erlang:get({Target_N73450, '$class'})):contains(Target_N73450, erlang:get({'LogConfigTypeFactory':getInstance(), 'SQLTAGSERROR'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N73509) -> (erlang:get({Target_N73509, '$class'})):put(Target_N73509, "Failed to generate validation error info", This, "validationInfo()", E) end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            throw({'$return', "Error Validating Form"})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

toValidationInfoDoc(This) ->
        undefined.

toValidationInfoNode(This, Document) ->
        undefined.

