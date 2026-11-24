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
    put({This, logUtil}, 'LogUtil':getInstance()),
    allbinary_java:init_field(This, downloadableItem, undefined),
    ok.


new(DownloadableItem) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    put({This, '$class'}, ?MODULE),
    '$init'(This, DownloadableItem),
    This.

'$init'(This, DownloadableItem) ->
    'Validation':'$init'(This),
    init_fields(This),
        put({This, downloadableItem}, DownloadableItem).

isValid(This) ->
        try
        try
            case ((((get({get({This, downloadableItem}), '$class'})):getId(get({This, downloadableItem})) =:= undefined) orelse ((fun(Target_N66127) -> (get({Target_N66127, '$class'})):length(Target_N66127) end)((get({get({This, downloadableItem}), '$class'})):getId(get({This, downloadableItem}))) < 1)) orelse ((fun(Target_N66164) -> (get({Target_N66164, '$class'})):length(Target_N66164) end)((get({get({This, downloadableItem}), '$class'})):getId(get({This, downloadableItem}))) > get(allbinary_java:static_key('AbSqlData', 'MAXNUM')))) of
                true ->
                throw({'$return', false});
                false -> ok
            end,
            case (((get({get({This, downloadableItem}), '$class'})):getId(get({This, downloadableItem})) =/= undefined) andalso (not (fun(Target_N66275) -> (get({Target_N66275, '$class'})):isNumber(Target_N66275, (get({get({This, downloadableItem}), '$class'})):getId(get({This, downloadableItem}))) end)('StringValidationUtil':getInstance()))) of
                true ->
                throw({'$return', false});
                false -> ok
            end,
            case ((((get({get({This, downloadableItem}), '$class'})):getSystem(get({This, downloadableItem})) =:= undefined) orelse ((fun(Target_N66393) -> (get({Target_N66393, '$class'})):length(Target_N66393) end)((get({get({This, downloadableItem}), '$class'})):getSystem(get({This, downloadableItem}))) < 1)) orelse ((fun(Target_N66430) -> (get({Target_N66430, '$class'})):length(Target_N66430) end)((get({get({This, downloadableItem}), '$class'})):getSystem(get({This, downloadableItem}))) > get(allbinary_java:static_key('AbSqlData', 'MAXSTRING')))) of
                true ->
                throw({'$return', false});
                false -> ok
            end,
            case ((((get({get({This, downloadableItem}), '$class'})):getPlatform(get({This, downloadableItem})) =:= undefined) orelse ((fun(Target_N66545) -> (get({Target_N66545, '$class'})):length(Target_N66545) end)((get({get({This, downloadableItem}), '$class'})):getPlatform(get({This, downloadableItem}))) < 1)) orelse ((fun(Target_N66582) -> (get({Target_N66582, '$class'})):length(Target_N66582) end)((get({get({This, downloadableItem}), '$class'})):getPlatform(get({This, downloadableItem}))) > get(allbinary_java:static_key('AbSqlData', 'MAXSTRING')))) of
                true ->
                throw({'$return', false});
                false -> ok
            end,
            case ((((get({get({This, downloadableItem}), '$class'})):getSpecialName(get({This, downloadableItem})) =:= undefined) orelse ((fun(Target_N66697) -> (get({Target_N66697, '$class'})):length(Target_N66697) end)((get({get({This, downloadableItem}), '$class'})):getSpecialName(get({This, downloadableItem}))) < 0)) orelse ((fun(Target_N66734) -> (get({Target_N66734, '$class'})):length(Target_N66734) end)((get({get({This, downloadableItem}), '$class'})):getSpecialName(get({This, downloadableItem}))) > get(allbinary_java:static_key('AbSqlData', 'MAXSTRING')))) of
                true ->
                throw({'$return', false});
                false -> ok
            end,
            case ((((get({get({This, downloadableItem}), '$class'})):getVersion(get({This, downloadableItem})) =:= undefined) orelse ((fun(Target_N66849) -> (get({Target_N66849, '$class'})):length(Target_N66849) end)((get({get({This, downloadableItem}), '$class'})):getVersion(get({This, downloadableItem}))) < 1)) orelse ((fun(Target_N66886) -> (get({Target_N66886, '$class'})):length(Target_N66886) end)((get({get({This, downloadableItem}), '$class'})):getVersion(get({This, downloadableItem}))) > get(allbinary_java:static_key('AbSqlData', 'MAXSTRING')))) of
                true ->
                throw({'$return', false});
                false -> ok
            end,
            case ((((get({get({This, downloadableItem}), '$class'})):getChanges(get({This, downloadableItem})) =:= undefined) orelse ((fun(Target_N67001) -> (get({Target_N67001, '$class'})):length(Target_N67001) end)((get({get({This, downloadableItem}), '$class'})):getChanges(get({This, downloadableItem}))) < 1)) orelse ((fun(Target_N67038) -> (get({Target_N67038, '$class'})):length(Target_N67038) end)((get({get({This, downloadableItem}), '$class'})):getChanges(get({This, downloadableItem}))) > get(allbinary_java:static_key('AbSqlData', 'MAXBLOB')))) of
                true ->
                throw({'$return', false});
                false -> ok
            end,
            case ((get({get({This, downloadableItem}), '$class'})):getSize(get({This, downloadableItem})) =:= undefined) of
                true ->
                throw({'$return', false});
                false ->
                put({local, size}, (fun(Target_N67157) -> (get({Target_N67157, '$class'})):toString(Target_N67157) end)((get({get({This, downloadableItem}), '$class'})):getSize(get({This, downloadableItem})))),
                case ((string:length(get({local, size})) < 1) orelse (string:length(get({local, size})) > get(allbinary_java:static_key('AbSqlData', 'MAXNUM')))) of
                    true ->
                    throw({'$return', false});
                    false -> ok
                end
            end,
            case ((get({get({This, downloadableItem}), '$class'})):getValidTime(get({This, downloadableItem})) =:= undefined) of
                true ->
                throw({'$return', false});
                false ->
                put({local, size}, (fun(Target_N67378) -> (get({Target_N67378, '$class'})):toString(Target_N67378) end)((get({get({This, downloadableItem}), '$class'})):getValidTime(get({This, downloadableItem})))),
                case ((string:length(get({local, size})) < 1) orelse (string:length(get({local, size})) > get(allbinary_java:static_key('AbSqlData', 'MAXNUM')))) of
                    true ->
                    throw({'$return', false});
                    false -> ok
                end
            end,
            case ((get({get({This, downloadableItem}), '$class'})):getRetries(get({This, downloadableItem})) =:= undefined) of
                true ->
                throw({'$return', false});
                false ->
                put({local, size}, (fun(Target_N67595) -> (get({Target_N67595, '$class'})):toString(Target_N67595) end)((get({get({This, downloadableItem}), '$class'})):getRetries(get({This, downloadableItem})))),
                case ((string:length(get({local, size})) < 1) orelse (string:length(get({local, size})) > get(allbinary_java:static_key('AbSqlData', 'MAXNUM')))) of
                    true ->
                    throw({'$return', false});
                    false -> ok
                end
            end,
            throw({'$return', true})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            case (fun(Target_N67801) -> (get({Target_N67801, '$class'})):contains(Target_N67801, get({'LogConfigTypeFactory':getInstance(), 'SQLTAGSERROR'})) end)(get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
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
            case ((((get({get({This, downloadableItem}), '$class'})):getId(get({This, downloadableItem})) =:= undefined) orelse ((fun(Target_N68081) -> (get({Target_N68081, '$class'})):length(Target_N68081) end)((get({get({This, downloadableItem}), '$class'})):getId(get({This, downloadableItem}))) < 1)) orelse ((fun(Target_N68118) -> (get({Target_N68118, '$class'})):length(Target_N68118) end)((get({get({This, downloadableItem}), '$class'})):getId(get({This, downloadableItem}))) > get(allbinary_java:static_key('AbSqlData', 'MAXNUM')))) of
                true ->
                (get({StringBuffer, '$class'})):append(StringBuffer, "Id is invalid. Must be number < "),
                (get({StringBuffer, '$class'})):appendint(StringBuffer, trunc(get(allbinary_java:static_key('AbSqlData', 'MAXNUM')))),
                (get({StringBuffer, '$class'})):append(StringBuffer, " and > 0 digits.<br/>");
                false -> ok
            end,
            case (((get({get({This, downloadableItem}), '$class'})):getId(get({This, downloadableItem})) =/= undefined) andalso (not (fun(Target_N68302) -> (get({Target_N68302, '$class'})):isNumber(Target_N68302, (get({get({This, downloadableItem}), '$class'})):getId(get({This, downloadableItem}))) end)('StringValidationUtil':getInstance()))) of
                true ->
                (get({StringBuffer, '$class'})):append(StringBuffer, "Id is invalid. Must be > 0.<br/>");
                false -> ok
            end,
            case ((((get({get({This, downloadableItem}), '$class'})):getSystem(get({This, downloadableItem})) =:= undefined) orelse ((fun(Target_N68427) -> (get({Target_N68427, '$class'})):length(Target_N68427) end)((get({get({This, downloadableItem}), '$class'})):getSystem(get({This, downloadableItem}))) < 1)) orelse ((fun(Target_N68464) -> (get({Target_N68464, '$class'})):length(Target_N68464) end)((get({get({This, downloadableItem}), '$class'})):getSystem(get({This, downloadableItem}))) > get(allbinary_java:static_key('AbSqlData', 'MAXSTRING')))) of
                true ->
                (get({StringBuffer, '$class'})):append(StringBuffer, "System value is invalid. Must be < "),
                (get({StringBuffer, '$class'})):appendint(StringBuffer, trunc(get(allbinary_java:static_key('AbSqlData', 'MAXSTRING')))),
                (get({StringBuffer, '$class'})):append(StringBuffer, " and > 0 characters long.<br/>");
                false -> ok
            end,
            case ((((get({get({This, downloadableItem}), '$class'})):getPlatform(get({This, downloadableItem})) =:= undefined) orelse ((fun(Target_N68652) -> (get({Target_N68652, '$class'})):length(Target_N68652) end)((get({get({This, downloadableItem}), '$class'})):getPlatform(get({This, downloadableItem}))) < 1)) orelse ((fun(Target_N68689) -> (get({Target_N68689, '$class'})):length(Target_N68689) end)((get({get({This, downloadableItem}), '$class'})):getPlatform(get({This, downloadableItem}))) > get(allbinary_java:static_key('AbSqlData', 'MAXSTRING')))) of
                true ->
                (get({StringBuffer, '$class'})):append(StringBuffer, "Platform value is invalid. Must be < "),
                (get({StringBuffer, '$class'})):appendint(StringBuffer, trunc(get(allbinary_java:static_key('AbSqlData', 'MAXSTRING')))),
                (get({StringBuffer, '$class'})):append(StringBuffer, " and > 0 characters long.<br/>");
                false -> ok
            end,
            case ((((get({get({This, downloadableItem}), '$class'})):getSpecialName(get({This, downloadableItem})) =:= undefined) orelse ((fun(Target_N68877) -> (get({Target_N68877, '$class'})):length(Target_N68877) end)((get({get({This, downloadableItem}), '$class'})):getSpecialName(get({This, downloadableItem}))) < 0)) orelse ((fun(Target_N68914) -> (get({Target_N68914, '$class'})):length(Target_N68914) end)((get({get({This, downloadableItem}), '$class'})):getSpecialName(get({This, downloadableItem}))) > get(allbinary_java:static_key('AbSqlData', 'MAXSTRING')))) of
                true ->
                (get({StringBuffer, '$class'})):append(StringBuffer, "Special Name value is invalid. Must be < "),
                (get({StringBuffer, '$class'})):appendint(StringBuffer, trunc(get(allbinary_java:static_key('AbSqlData', 'MAXSTRING')))),
                (get({StringBuffer, '$class'})):append(StringBuffer, " and > 0 characters long.<br/>");
                false -> ok
            end,
            case ((((get({get({This, downloadableItem}), '$class'})):getVersion(get({This, downloadableItem})) =:= undefined) orelse ((fun(Target_N69102) -> (get({Target_N69102, '$class'})):length(Target_N69102) end)((get({get({This, downloadableItem}), '$class'})):getVersion(get({This, downloadableItem}))) < 1)) orelse ((fun(Target_N69139) -> (get({Target_N69139, '$class'})):length(Target_N69139) end)((get({get({This, downloadableItem}), '$class'})):getVersion(get({This, downloadableItem}))) > get(allbinary_java:static_key('AbSqlData', 'MAXSTRING')))) of
                true ->
                (get({StringBuffer, '$class'})):append(StringBuffer, "Version value is invalid. Must be < "),
                (get({StringBuffer, '$class'})):appendint(StringBuffer, trunc(get(allbinary_java:static_key('AbSqlData', 'MAXSTRING')))),
                (get({StringBuffer, '$class'})):append(StringBuffer, " and > 0 characters long.<br/>");
                false -> ok
            end,
            case ((((get({get({This, downloadableItem}), '$class'})):getChanges(get({This, downloadableItem})) =:= undefined) orelse ((fun(Target_N69327) -> (get({Target_N69327, '$class'})):length(Target_N69327) end)((get({get({This, downloadableItem}), '$class'})):getChanges(get({This, downloadableItem}))) < 0)) orelse ((fun(Target_N69364) -> (get({Target_N69364, '$class'})):length(Target_N69364) end)((get({get({This, downloadableItem}), '$class'})):getChanges(get({This, downloadableItem}))) > get(allbinary_java:static_key('AbSqlData', 'MAXBLOB')))) of
                true ->
                (get({StringBuffer, '$class'})):append(StringBuffer, "Changes value is invalid. Must be < "),
                (get({StringBuffer, '$class'})):appendint(StringBuffer, trunc(get(allbinary_java:static_key('AbSqlData', 'MAXBLOB')))),
                (get({StringBuffer, '$class'})):append(StringBuffer, " and >= 0 characters long.<br/>");
                false -> ok
            end,
            case ((get({get({This, downloadableItem}), '$class'})):getSize(get({This, downloadableItem})) =:= undefined) of
                true ->
                (get({StringBuffer, '$class'})):append(StringBuffer, "File Size is null");
                false ->
                put({local, size}, (fun(Target_N69556) -> (get({Target_N69556, '$class'})):toString(Target_N69556) end)((get({get({This, downloadableItem}), '$class'})):getSize(get({This, downloadableItem})))),
                case ((string:length(get({local, size})) < 1) orelse (string:length(get({local, size})) > get(allbinary_java:static_key('AbSqlData', 'MAXNUM')))) of
                    true ->
                    (get({StringBuffer, '$class'})):append(StringBuffer, "File Size is invalid. Must be number < "),
                    (get({StringBuffer, '$class'})):appendint(StringBuffer, trunc(get(allbinary_java:static_key('AbSqlData', 'MAXNUM')))),
                    (get({StringBuffer, '$class'})):append(StringBuffer, " and > 0 digits.<br/>");
                    false -> ok
                end
            end,
            case ((get({get({This, downloadableItem}), '$class'})):getValidTime(get({This, downloadableItem})) =:= undefined) of
                true ->
                (get({StringBuffer, '$class'})):append(StringBuffer, "Valid Time is null");
                false ->
                put({local, size}, (fun(Target_N69857) -> (get({Target_N69857, '$class'})):toString(Target_N69857) end)((get({get({This, downloadableItem}), '$class'})):getValidTime(get({This, downloadableItem})))),
                case ((string:length(get({local, size})) < 1) orelse (string:length(get({local, size})) > get(allbinary_java:static_key('AbSqlData', 'MAXNUM')))) of
                    true ->
                    (get({StringBuffer, '$class'})):append(StringBuffer, "Valid Time is invalid. Must be number < "),
                    (get({StringBuffer, '$class'})):appendint(StringBuffer, trunc(get(allbinary_java:static_key('AbSqlData', 'MAXNUM')))),
                    (get({StringBuffer, '$class'})):append(StringBuffer, " and > 0 digits.<br/>");
                    false -> ok
                end
            end,
            case ((get({get({This, downloadableItem}), '$class'})):getRetries(get({This, downloadableItem})) =:= undefined) of
                true ->
                (get({StringBuffer, '$class'})):append(StringBuffer, "Retries is null");
                false ->
                put({local, size}, (fun(Target_N70154) -> (get({Target_N70154, '$class'})):toString(Target_N70154) end)((get({get({This, downloadableItem}), '$class'})):getRetries(get({This, downloadableItem})))),
                case ((string:length(get({local, size})) < 1) orelse (string:length(get({local, size})) > get(allbinary_java:static_key('AbSqlData', 'MAXNUM')))) of
                    true ->
                    (get({StringBuffer, '$class'})):append(StringBuffer, "Retries is invalid. Must be number < "),
                    (get({StringBuffer, '$class'})):appendint(StringBuffer, trunc(get(allbinary_java:static_key('AbSqlData', 'MAXNUM')))),
                    (get({StringBuffer, '$class'})):append(StringBuffer, " and > 0 digits.<br/>");
                    false -> ok
                end
            end,
            throw({'$return', (get({StringBuffer, '$class'})):toString(StringBuffer)})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            case (fun(Target_N70440) -> (get({Target_N70440, '$class'})):contains(Target_N70440, get({'LogConfigTypeFactory':getInstance(), 'SQLTAGSERROR'})) end)(get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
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

