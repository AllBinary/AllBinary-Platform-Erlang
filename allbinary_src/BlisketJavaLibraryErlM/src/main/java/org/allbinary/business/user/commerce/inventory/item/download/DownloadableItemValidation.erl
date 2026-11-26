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
% package org.allbinary.business.user.commerce.inventory.item.download
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.logic.communication.sql.AbSqlData
% import org.allbinary.logic.control.validate.Validation
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.logic.string.StringValidationUtil
% import org.w3c.dom.Document
% import org.w3c.dom.Node
% import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory
% import org.allbinary.logic.communication.log.config.type.LogConfigTypes

-module('DownloadableItemValidation').
-allbinary_package('org.allbinary.business.user.commerce.inventory.item.download').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['Validation']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('Validation', Function, Arguments).

init_fields(This) ->
    erlang:put({This, logUtil}, 'LogUtil':getInstance()),
    allbinary_java:init_field(This, downloadableItem, undefined),
    ok.


new(DownloadableItem) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, DownloadableItem),
    This.

'$init'(This, DownloadableItem) ->
    'Validation':'$init'(This),
    init_fields(This),
        erlang:put({This, downloadableItem}, DownloadableItem).

isValid(This) ->
        try
        try
            case ((((fun(Target_N66100) -> (erlang:get({Target_N66100, '$class'})):getId(Target_N66100) end)(erlang:get({This, downloadableItem})) =:= undefined) orelse ((fun(Target_N66127) -> (erlang:get({Target_N66127, '$class'})):length(Target_N66127) end)((fun(Target_N66134) -> (erlang:get({Target_N66134, '$class'})):getId(Target_N66134) end)(erlang:get({This, downloadableItem}))) < 1)) orelse ((fun(Target_N66164) -> (erlang:get({Target_N66164, '$class'})):length(Target_N66164) end)((fun(Target_N66171) -> (erlang:get({Target_N66171, '$class'})):getId(Target_N66171) end)(erlang:get({This, downloadableItem}))) > erlang:get(allbinary_java:static_key('AbSqlData', 'MAXNUM')))) of
                true ->
                throw({'$return', false});
                false -> ok
            end,
            case (((fun(Target_N66248) -> (erlang:get({Target_N66248, '$class'})):getId(Target_N66248) end)(erlang:get({This, downloadableItem})) =/= undefined) andalso (not (fun(Target_N66275) -> (erlang:get({Target_N66275, '$class'})):isNumber(Target_N66275, (fun(Target_N66300) -> (erlang:get({Target_N66300, '$class'})):getId(Target_N66300) end)(erlang:get({This, downloadableItem}))) end)('StringValidationUtil':getInstance()))) of
                true ->
                throw({'$return', false});
                false -> ok
            end,
            case ((((fun(Target_N66366) -> (erlang:get({Target_N66366, '$class'})):getSystem(Target_N66366) end)(erlang:get({This, downloadableItem})) =:= undefined) orelse ((fun(Target_N66393) -> (erlang:get({Target_N66393, '$class'})):length(Target_N66393) end)((fun(Target_N66400) -> (erlang:get({Target_N66400, '$class'})):getSystem(Target_N66400) end)(erlang:get({This, downloadableItem}))) < 1)) orelse ((fun(Target_N66430) -> (erlang:get({Target_N66430, '$class'})):length(Target_N66430) end)((fun(Target_N66437) -> (erlang:get({Target_N66437, '$class'})):getSystem(Target_N66437) end)(erlang:get({This, downloadableItem}))) > erlang:get(allbinary_java:static_key('AbSqlData', 'MAXSTRING')))) of
                true ->
                throw({'$return', false});
                false -> ok
            end,
            case ((((fun(Target_N66518) -> (erlang:get({Target_N66518, '$class'})):getPlatform(Target_N66518) end)(erlang:get({This, downloadableItem})) =:= undefined) orelse ((fun(Target_N66545) -> (erlang:get({Target_N66545, '$class'})):length(Target_N66545) end)((fun(Target_N66552) -> (erlang:get({Target_N66552, '$class'})):getPlatform(Target_N66552) end)(erlang:get({This, downloadableItem}))) < 1)) orelse ((fun(Target_N66582) -> (erlang:get({Target_N66582, '$class'})):length(Target_N66582) end)((fun(Target_N66589) -> (erlang:get({Target_N66589, '$class'})):getPlatform(Target_N66589) end)(erlang:get({This, downloadableItem}))) > erlang:get(allbinary_java:static_key('AbSqlData', 'MAXSTRING')))) of
                true ->
                throw({'$return', false});
                false -> ok
            end,
            case ((((fun(Target_N66670) -> (erlang:get({Target_N66670, '$class'})):getSpecialName(Target_N66670) end)(erlang:get({This, downloadableItem})) =:= undefined) orelse ((fun(Target_N66697) -> (erlang:get({Target_N66697, '$class'})):length(Target_N66697) end)((fun(Target_N66704) -> (erlang:get({Target_N66704, '$class'})):getSpecialName(Target_N66704) end)(erlang:get({This, downloadableItem}))) < 0)) orelse ((fun(Target_N66734) -> (erlang:get({Target_N66734, '$class'})):length(Target_N66734) end)((fun(Target_N66741) -> (erlang:get({Target_N66741, '$class'})):getSpecialName(Target_N66741) end)(erlang:get({This, downloadableItem}))) > erlang:get(allbinary_java:static_key('AbSqlData', 'MAXSTRING')))) of
                true ->
                throw({'$return', false});
                false -> ok
            end,
            case ((((fun(Target_N66822) -> (erlang:get({Target_N66822, '$class'})):getVersion(Target_N66822) end)(erlang:get({This, downloadableItem})) =:= undefined) orelse ((fun(Target_N66849) -> (erlang:get({Target_N66849, '$class'})):length(Target_N66849) end)((fun(Target_N66856) -> (erlang:get({Target_N66856, '$class'})):getVersion(Target_N66856) end)(erlang:get({This, downloadableItem}))) < 1)) orelse ((fun(Target_N66886) -> (erlang:get({Target_N66886, '$class'})):length(Target_N66886) end)((fun(Target_N66893) -> (erlang:get({Target_N66893, '$class'})):getVersion(Target_N66893) end)(erlang:get({This, downloadableItem}))) > erlang:get(allbinary_java:static_key('AbSqlData', 'MAXSTRING')))) of
                true ->
                throw({'$return', false});
                false -> ok
            end,
            case ((((fun(Target_N66974) -> (erlang:get({Target_N66974, '$class'})):getChanges(Target_N66974) end)(erlang:get({This, downloadableItem})) =:= undefined) orelse ((fun(Target_N67001) -> (erlang:get({Target_N67001, '$class'})):length(Target_N67001) end)((fun(Target_N67008) -> (erlang:get({Target_N67008, '$class'})):getChanges(Target_N67008) end)(erlang:get({This, downloadableItem}))) < 1)) orelse ((fun(Target_N67038) -> (erlang:get({Target_N67038, '$class'})):length(Target_N67038) end)((fun(Target_N67045) -> (erlang:get({Target_N67045, '$class'})):getChanges(Target_N67045) end)(erlang:get({This, downloadableItem}))) > erlang:get(allbinary_java:static_key('AbSqlData', 'MAXBLOB')))) of
                true ->
                throw({'$return', false});
                false -> ok
            end,
            case ((fun(Target_N67118) -> (erlang:get({Target_N67118, '$class'})):getSize(Target_N67118) end)(erlang:get({This, downloadableItem})) =:= undefined) of
                true ->
                throw({'$return', false});
                false ->
                erlang:put({local, ?MODULE, 'N66069', size}, (fun(Target_N67157) -> (erlang:get({Target_N67157, '$class'})):toString(Target_N67157) end)((fun(Target_N67164) -> (erlang:get({Target_N67164, '$class'})):getSize(Target_N67164) end)(erlang:get({This, downloadableItem})))),
                case ((string:length(erlang:get({local, ?MODULE, 'N66069', size})) < 1) orelse (string:length(erlang:get({local, ?MODULE, 'N66069', size})) > erlang:get(allbinary_java:static_key('AbSqlData', 'MAXNUM')))) of
                    true ->
                    throw({'$return', false});
                    false -> ok
                end
            end,
            case ((fun(Target_N67339) -> (erlang:get({Target_N67339, '$class'})):getValidTime(Target_N67339) end)(erlang:get({This, downloadableItem})) =:= undefined) of
                true ->
                throw({'$return', false});
                false ->
                erlang:put({local, ?MODULE, 'N66069', size}, (fun(Target_N67378) -> (erlang:get({Target_N67378, '$class'})):toString(Target_N67378) end)((fun(Target_N67385) -> (erlang:get({Target_N67385, '$class'})):getValidTime(Target_N67385) end)(erlang:get({This, downloadableItem})))),
                case ((string:length(erlang:get({local, ?MODULE, 'N66069', size})) < 1) orelse (string:length(erlang:get({local, ?MODULE, 'N66069', size})) > erlang:get(allbinary_java:static_key('AbSqlData', 'MAXNUM')))) of
                    true ->
                    throw({'$return', false});
                    false -> ok
                end
            end,
            case ((fun(Target_N67556) -> (erlang:get({Target_N67556, '$class'})):getRetries(Target_N67556) end)(erlang:get({This, downloadableItem})) =:= undefined) of
                true ->
                throw({'$return', false});
                false ->
                erlang:put({local, ?MODULE, 'N66069', size}, (fun(Target_N67595) -> (erlang:get({Target_N67595, '$class'})):toString(Target_N67595) end)((fun(Target_N67602) -> (erlang:get({Target_N67602, '$class'})):getRetries(Target_N67602) end)(erlang:get({This, downloadableItem})))),
                case ((string:length(erlang:get({local, ?MODULE, 'N66069', size})) < 1) orelse (string:length(erlang:get({local, ?MODULE, 'N66069', size})) > erlang:get(allbinary_java:static_key('AbSqlData', 'MAXNUM')))) of
                    true ->
                    throw({'$return', false});
                    false -> ok
                end
            end,
            throw({'$return', true})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            case (fun(Target_N67801) -> (erlang:get({Target_N67801, '$class'})):contains(Target_N67801, erlang:get({'LogConfigTypeFactory':getInstance(), 'SQLTAGSERROR'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N67860) -> (erlang:get({Target_N67860, '$class'})):put(Target_N67860, "Failed to validate form", This, erlang:get({erlang:get({This, commonStrings}), 'IS_VALID'}), E) end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            throw({'$return', false})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

validationInfo(This) ->
        try
        try
            StringBuffer = 'StringMaker':new(),
            case ((((fun(Target_N68054) -> (erlang:get({Target_N68054, '$class'})):getId(Target_N68054) end)(erlang:get({This, downloadableItem})) =:= undefined) orelse ((fun(Target_N68081) -> (erlang:get({Target_N68081, '$class'})):length(Target_N68081) end)((fun(Target_N68088) -> (erlang:get({Target_N68088, '$class'})):getId(Target_N68088) end)(erlang:get({This, downloadableItem}))) < 1)) orelse ((fun(Target_N68118) -> (erlang:get({Target_N68118, '$class'})):length(Target_N68118) end)((fun(Target_N68125) -> (erlang:get({Target_N68125, '$class'})):getId(Target_N68125) end)(erlang:get({This, downloadableItem}))) > erlang:get(allbinary_java:static_key('AbSqlData', 'MAXNUM')))) of
                true ->
                (erlang:get({StringBuffer, '$class'})):append(StringBuffer, "Id is invalid. Must be number < "),
                (erlang:get({StringBuffer, '$class'})):appendint(StringBuffer, trunc(erlang:get(allbinary_java:static_key('AbSqlData', 'MAXNUM')))),
                (erlang:get({StringBuffer, '$class'})):append(StringBuffer, " and > 0 digits.<br/>");
                false -> ok
            end,
            case (((fun(Target_N68275) -> (erlang:get({Target_N68275, '$class'})):getId(Target_N68275) end)(erlang:get({This, downloadableItem})) =/= undefined) andalso (not (fun(Target_N68302) -> (erlang:get({Target_N68302, '$class'})):isNumber(Target_N68302, (fun(Target_N68327) -> (erlang:get({Target_N68327, '$class'})):getId(Target_N68327) end)(erlang:get({This, downloadableItem}))) end)('StringValidationUtil':getInstance()))) of
                true ->
                (erlang:get({StringBuffer, '$class'})):append(StringBuffer, "Id is invalid. Must be > 0.<br/>");
                false -> ok
            end,
            case ((((fun(Target_N68400) -> (erlang:get({Target_N68400, '$class'})):getSystem(Target_N68400) end)(erlang:get({This, downloadableItem})) =:= undefined) orelse ((fun(Target_N68427) -> (erlang:get({Target_N68427, '$class'})):length(Target_N68427) end)((fun(Target_N68434) -> (erlang:get({Target_N68434, '$class'})):getSystem(Target_N68434) end)(erlang:get({This, downloadableItem}))) < 1)) orelse ((fun(Target_N68464) -> (erlang:get({Target_N68464, '$class'})):length(Target_N68464) end)((fun(Target_N68471) -> (erlang:get({Target_N68471, '$class'})):getSystem(Target_N68471) end)(erlang:get({This, downloadableItem}))) > erlang:get(allbinary_java:static_key('AbSqlData', 'MAXSTRING')))) of
                true ->
                (erlang:get({StringBuffer, '$class'})):append(StringBuffer, "System value is invalid. Must be < "),
                (erlang:get({StringBuffer, '$class'})):appendint(StringBuffer, trunc(erlang:get(allbinary_java:static_key('AbSqlData', 'MAXSTRING')))),
                (erlang:get({StringBuffer, '$class'})):append(StringBuffer, " and > 0 characters long.<br/>");
                false -> ok
            end,
            case ((((fun(Target_N68625) -> (erlang:get({Target_N68625, '$class'})):getPlatform(Target_N68625) end)(erlang:get({This, downloadableItem})) =:= undefined) orelse ((fun(Target_N68652) -> (erlang:get({Target_N68652, '$class'})):length(Target_N68652) end)((fun(Target_N68659) -> (erlang:get({Target_N68659, '$class'})):getPlatform(Target_N68659) end)(erlang:get({This, downloadableItem}))) < 1)) orelse ((fun(Target_N68689) -> (erlang:get({Target_N68689, '$class'})):length(Target_N68689) end)((fun(Target_N68696) -> (erlang:get({Target_N68696, '$class'})):getPlatform(Target_N68696) end)(erlang:get({This, downloadableItem}))) > erlang:get(allbinary_java:static_key('AbSqlData', 'MAXSTRING')))) of
                true ->
                (erlang:get({StringBuffer, '$class'})):append(StringBuffer, "Platform value is invalid. Must be < "),
                (erlang:get({StringBuffer, '$class'})):appendint(StringBuffer, trunc(erlang:get(allbinary_java:static_key('AbSqlData', 'MAXSTRING')))),
                (erlang:get({StringBuffer, '$class'})):append(StringBuffer, " and > 0 characters long.<br/>");
                false -> ok
            end,
            case ((((fun(Target_N68850) -> (erlang:get({Target_N68850, '$class'})):getSpecialName(Target_N68850) end)(erlang:get({This, downloadableItem})) =:= undefined) orelse ((fun(Target_N68877) -> (erlang:get({Target_N68877, '$class'})):length(Target_N68877) end)((fun(Target_N68884) -> (erlang:get({Target_N68884, '$class'})):getSpecialName(Target_N68884) end)(erlang:get({This, downloadableItem}))) < 0)) orelse ((fun(Target_N68914) -> (erlang:get({Target_N68914, '$class'})):length(Target_N68914) end)((fun(Target_N68921) -> (erlang:get({Target_N68921, '$class'})):getSpecialName(Target_N68921) end)(erlang:get({This, downloadableItem}))) > erlang:get(allbinary_java:static_key('AbSqlData', 'MAXSTRING')))) of
                true ->
                (erlang:get({StringBuffer, '$class'})):append(StringBuffer, "Special Name value is invalid. Must be < "),
                (erlang:get({StringBuffer, '$class'})):appendint(StringBuffer, trunc(erlang:get(allbinary_java:static_key('AbSqlData', 'MAXSTRING')))),
                (erlang:get({StringBuffer, '$class'})):append(StringBuffer, " and > 0 characters long.<br/>");
                false -> ok
            end,
            case ((((fun(Target_N69075) -> (erlang:get({Target_N69075, '$class'})):getVersion(Target_N69075) end)(erlang:get({This, downloadableItem})) =:= undefined) orelse ((fun(Target_N69102) -> (erlang:get({Target_N69102, '$class'})):length(Target_N69102) end)((fun(Target_N69109) -> (erlang:get({Target_N69109, '$class'})):getVersion(Target_N69109) end)(erlang:get({This, downloadableItem}))) < 1)) orelse ((fun(Target_N69139) -> (erlang:get({Target_N69139, '$class'})):length(Target_N69139) end)((fun(Target_N69146) -> (erlang:get({Target_N69146, '$class'})):getVersion(Target_N69146) end)(erlang:get({This, downloadableItem}))) > erlang:get(allbinary_java:static_key('AbSqlData', 'MAXSTRING')))) of
                true ->
                (erlang:get({StringBuffer, '$class'})):append(StringBuffer, "Version value is invalid. Must be < "),
                (erlang:get({StringBuffer, '$class'})):appendint(StringBuffer, trunc(erlang:get(allbinary_java:static_key('AbSqlData', 'MAXSTRING')))),
                (erlang:get({StringBuffer, '$class'})):append(StringBuffer, " and > 0 characters long.<br/>");
                false -> ok
            end,
            case ((((fun(Target_N69300) -> (erlang:get({Target_N69300, '$class'})):getChanges(Target_N69300) end)(erlang:get({This, downloadableItem})) =:= undefined) orelse ((fun(Target_N69327) -> (erlang:get({Target_N69327, '$class'})):length(Target_N69327) end)((fun(Target_N69334) -> (erlang:get({Target_N69334, '$class'})):getChanges(Target_N69334) end)(erlang:get({This, downloadableItem}))) < 0)) orelse ((fun(Target_N69364) -> (erlang:get({Target_N69364, '$class'})):length(Target_N69364) end)((fun(Target_N69371) -> (erlang:get({Target_N69371, '$class'})):getChanges(Target_N69371) end)(erlang:get({This, downloadableItem}))) > erlang:get(allbinary_java:static_key('AbSqlData', 'MAXBLOB')))) of
                true ->
                (erlang:get({StringBuffer, '$class'})):append(StringBuffer, "Changes value is invalid. Must be < "),
                (erlang:get({StringBuffer, '$class'})):appendint(StringBuffer, trunc(erlang:get(allbinary_java:static_key('AbSqlData', 'MAXBLOB')))),
                (erlang:get({StringBuffer, '$class'})):append(StringBuffer, " and >= 0 characters long.<br/>");
                false -> ok
            end,
            case ((fun(Target_N69517) -> (erlang:get({Target_N69517, '$class'})):getSize(Target_N69517) end)(erlang:get({This, downloadableItem})) =:= undefined) of
                true ->
                (erlang:get({StringBuffer, '$class'})):append(StringBuffer, "File Size is null");
                false ->
                erlang:put({local, ?MODULE, 'N67984', size}, (fun(Target_N69556) -> (erlang:get({Target_N69556, '$class'})):toString(Target_N69556) end)((fun(Target_N69563) -> (erlang:get({Target_N69563, '$class'})):getSize(Target_N69563) end)(erlang:get({This, downloadableItem})))),
                case ((string:length(erlang:get({local, ?MODULE, 'N67984', size})) < 1) orelse (string:length(erlang:get({local, ?MODULE, 'N67984', size})) > erlang:get(allbinary_java:static_key('AbSqlData', 'MAXNUM')))) of
                    true ->
                    (erlang:get({StringBuffer, '$class'})):append(StringBuffer, "File Size is invalid. Must be number < "),
                    (erlang:get({StringBuffer, '$class'})):appendint(StringBuffer, trunc(erlang:get(allbinary_java:static_key('AbSqlData', 'MAXNUM')))),
                    (erlang:get({StringBuffer, '$class'})):append(StringBuffer, " and > 0 digits.<br/>");
                    false -> ok
                end
            end,
            case ((fun(Target_N69818) -> (erlang:get({Target_N69818, '$class'})):getValidTime(Target_N69818) end)(erlang:get({This, downloadableItem})) =:= undefined) of
                true ->
                (erlang:get({StringBuffer, '$class'})):append(StringBuffer, "Valid Time is null");
                false ->
                erlang:put({local, ?MODULE, 'N67984', size}, (fun(Target_N69857) -> (erlang:get({Target_N69857, '$class'})):toString(Target_N69857) end)((fun(Target_N69864) -> (erlang:get({Target_N69864, '$class'})):getValidTime(Target_N69864) end)(erlang:get({This, downloadableItem})))),
                case ((string:length(erlang:get({local, ?MODULE, 'N67984', size})) < 1) orelse (string:length(erlang:get({local, ?MODULE, 'N67984', size})) > erlang:get(allbinary_java:static_key('AbSqlData', 'MAXNUM')))) of
                    true ->
                    (erlang:get({StringBuffer, '$class'})):append(StringBuffer, "Valid Time is invalid. Must be number < "),
                    (erlang:get({StringBuffer, '$class'})):appendint(StringBuffer, trunc(erlang:get(allbinary_java:static_key('AbSqlData', 'MAXNUM')))),
                    (erlang:get({StringBuffer, '$class'})):append(StringBuffer, " and > 0 digits.<br/>");
                    false -> ok
                end
            end,
            case ((fun(Target_N70115) -> (erlang:get({Target_N70115, '$class'})):getRetries(Target_N70115) end)(erlang:get({This, downloadableItem})) =:= undefined) of
                true ->
                (erlang:get({StringBuffer, '$class'})):append(StringBuffer, "Retries is null");
                false ->
                erlang:put({local, ?MODULE, 'N67984', size}, (fun(Target_N70154) -> (erlang:get({Target_N70154, '$class'})):toString(Target_N70154) end)((fun(Target_N70161) -> (erlang:get({Target_N70161, '$class'})):getRetries(Target_N70161) end)(erlang:get({This, downloadableItem})))),
                case ((string:length(erlang:get({local, ?MODULE, 'N67984', size})) < 1) orelse (string:length(erlang:get({local, ?MODULE, 'N67984', size})) > erlang:get(allbinary_java:static_key('AbSqlData', 'MAXNUM')))) of
                    true ->
                    (erlang:get({StringBuffer, '$class'})):append(StringBuffer, "Retries is invalid. Must be number < "),
                    (erlang:get({StringBuffer, '$class'})):appendint(StringBuffer, trunc(erlang:get(allbinary_java:static_key('AbSqlData', 'MAXNUM')))),
                    (erlang:get({StringBuffer, '$class'})):append(StringBuffer, " and > 0 digits.<br/>");
                    false -> ok
                end
            end,
            throw({'$return', (erlang:get({StringBuffer, '$class'})):toString(StringBuffer)})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            case (fun(Target_N70440) -> (erlang:get({Target_N70440, '$class'})):contains(Target_N70440, erlang:get({'LogConfigTypeFactory':getInstance(), 'SQLTAGSERROR'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N70499) -> (erlang:get({Target_N70499, '$class'})):put(Target_N70499, "Failed to generate validation error info", This, "validationInfo()", E) end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            throw({'$return', "Error Validating Form"})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

toValidationInfoDoc(This) ->
        undefined.

toValidationInfoNode(This, Document) ->
        undefined.

