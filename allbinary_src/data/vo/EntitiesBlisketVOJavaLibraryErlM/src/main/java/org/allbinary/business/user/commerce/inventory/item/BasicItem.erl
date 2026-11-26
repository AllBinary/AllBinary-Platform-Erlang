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
% import java.util.Calendar
% import java.util.HashMap
% import org.allbinary.util.BasicArrayList
% import org.allbinary.util.BasicArrayListD
% import org.allbinary.business.entry.EntryData
% import org.allbinary.business.user.commerce.money.Money
% import org.allbinary.business.user.commerce.money.MoneyException
% import org.allbinary.data.generator.ProductIdGenerator
% import org.allbinary.logic.StdUtil
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.logic.string.StringUtil
% import org.allbinary.logic.string.StringValidationUtil
% import org.allbinary.string.CommonPhoneStrings
% import org.allbinary.string.CommonStrings
% import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory
% import org.allbinary.logic.communication.log.config.type.LogConfigTypes

-module('BasicItem').
-allbinary_package('org.allbinary.business.user.commerce.inventory.item').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
% implements ItemInterface
-allbinary_implements(['ItemInterface']).

init_fields(This) ->
    erlang:put({This, logUtil}, 'LogUtil':getInstance()),
    erlang:put({This, commonStrings}, 'CommonStrings':getInstance()),
    erlang:put({This, basicItemData}, 'BasicItemData':getInstance()),
    allbinary_java:init_field(This, itemId, undefined),
    allbinary_java:init_field(This, number, undefined),
    allbinary_java:init_field(This, inBaskets, undefined),
    allbinary_java:init_field(This, weight, undefined),
    allbinary_java:init_field(This, enabled, undefined),
    allbinary_java:init_field(This, newOrUsed, undefined),
    allbinary_java:init_field(This, summary, undefined),
    allbinary_java:init_field(This, distributor, undefined),
    allbinary_java:init_field(This, idUsedByDistributor, undefined),
    allbinary_java:init_field(This, producedBy, undefined),
    allbinary_java:init_field(This, productionDate, undefined),
    allbinary_java:init_field(This, startProductionDate, undefined),
    allbinary_java:init_field(This, description, undefined),
    allbinary_java:init_field(This, keywords, undefined),
    allbinary_java:init_field(This, category, undefined),
    allbinary_java:init_field(This, type, undefined),
    allbinary_java:init_field(This, smallImage, undefined),
    allbinary_java:init_field(This, mediumImage, undefined),
    allbinary_java:init_field(This, largeImage, undefined),
    allbinary_java:init_field(This, price, undefined),
    allbinary_java:init_field(This, comment, undefined),
    allbinary_java:init_field(This, customs, undefined),
    allbinary_java:init_field(This, downloads, undefined),
    allbinary_java:init_field(This, groups, undefined),
    allbinary_java:init_field(This, options, undefined),
    allbinary_java:init_field(This, permissions, undefined),
    allbinary_java:init_field(This, specials, undefined),
    allbinary_java:init_field(This, downloadable, false),
    allbinary_java:init_field(This, timeEntered, undefined),
    allbinary_java:init_field(This, lastModified, undefined),
    ok.


new(ItemHashMap) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, ItemHashMap),
    This.

'$init'(This, ItemHashMap) ->
    init_fields(This),
        case (fun(Target_N67156) -> (erlang:get({Target_N67156, '$class'})):contains(Target_N67156, erlang:get({'LogConfigTypeFactory':getInstance(), 'PRODUCTSEARCHLOGGING'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
            true ->
            (fun(Target_N67215) -> (erlang:get({Target_N67215, '$class'})):putF(Target_N67215, erlang:get({erlang:get({This, commonStrings}), 'START'}), This, "Constructor(HashMap)") end)(erlang:get({This, logUtil}));
            false -> ok
        end,
        erlang:put({This, itemId}, (erlang:get({ItemHashMap, '$class'})):get(ItemHashMap, erlang:get({erlang:get({This, basicItemData}), 'ID'}))),
        erlang:put({This, number}, (erlang:get({ItemHashMap, '$class'})):get(ItemHashMap, erlang:get({erlang:get({This, basicItemData}), 'NUMBER'}))),
        erlang:put({This, inBaskets}, (erlang:get({ItemHashMap, '$class'})):get(ItemHashMap, erlang:get({erlang:get({This, basicItemData}), 'INBASKETS'}))),
        erlang:put({This, weight}, (erlang:get({ItemHashMap, '$class'})):get(ItemHashMap, erlang:get({erlang:get({This, basicItemData}), 'WEIGHT'}))),
        erlang:put({This, enabled}, (erlang:get({ItemHashMap, '$class'})):get(ItemHashMap, erlang:get({'EntryData':getInstance(), 'ENABLE'}))),
        erlang:put({This, newOrUsed}, (erlang:get({ItemHashMap, '$class'})):get(ItemHashMap, erlang:get({erlang:get({This, basicItemData}), 'NEWORUSED'}))),
        erlang:put({This, summary}, (erlang:get({ItemHashMap, '$class'})):get(ItemHashMap, erlang:get({erlang:get({This, basicItemData}), 'SUMMARY'}))),
        erlang:put({This, distributor}, (erlang:get({ItemHashMap, '$class'})):get(ItemHashMap, erlang:get({erlang:get({This, basicItemData}), 'DISTRIBUTOR'}))),
        erlang:put({This, idUsedByDistributor}, (erlang:get({ItemHashMap, '$class'})):get(ItemHashMap, erlang:get({erlang:get({This, basicItemData}), 'IDUSEDBYDISTRIBUTOR'}))),
        erlang:put({This, producedBy}, (erlang:get({ItemHashMap, '$class'})):get(ItemHashMap, erlang:get({erlang:get({This, basicItemData}), 'PRODUCEDBY'}))),
        erlang:put({This, productionDate}, (erlang:get({ItemHashMap, '$class'})):get(ItemHashMap, erlang:get({erlang:get({This, basicItemData}), 'PRODUCTIONDATE'}))),
        erlang:put({This, startProductionDate}, (erlang:get({ItemHashMap, '$class'})):get(ItemHashMap, erlang:get({erlang:get({This, basicItemData}), 'STARTPRODUCTIONDATE'}))),
        erlang:put({This, description}, (erlang:get({ItemHashMap, '$class'})):get(ItemHashMap, erlang:get({erlang:get({This, basicItemData}), 'DESCRIPTION'}))),
        erlang:put({This, keywords}, (erlang:get({ItemHashMap, '$class'})):get(ItemHashMap, erlang:get({erlang:get({This, basicItemData}), 'KEYWORDS'}))),
        erlang:put({This, category}, (erlang:get({ItemHashMap, '$class'})):get(ItemHashMap, erlang:get({erlang:get({This, basicItemData}), 'CATEGORY'}))),
        erlang:put({This, type}, (erlang:get({ItemHashMap, '$class'})):get(ItemHashMap, erlang:get({erlang:get({This, basicItemData}), 'TYPE'}))),
        erlang:put({This, smallImage}, (erlang:get({ItemHashMap, '$class'})):get(ItemHashMap, erlang:get({erlang:get({This, basicItemData}), 'SMALLIMAGE'}))),
        erlang:put({This, mediumImage}, (erlang:get({ItemHashMap, '$class'})):get(ItemHashMap, erlang:get({erlang:get({This, basicItemData}), 'MEDIUMIMAGE'}))),
        erlang:put({This, largeImage}, (erlang:get({ItemHashMap, '$class'})):get(ItemHashMap, erlang:get({erlang:get({This, basicItemData}), 'LARGEIMAGE'}))),
        erlang:put({This, timeEntered}, (erlang:get({ItemHashMap, '$class'})):get(ItemHashMap, erlang:get({'EntryData':getInstance(), 'TIMECREATED'}))),
        erlang:put({This, lastModified}, (erlang:get({ItemHashMap, '$class'})):get(ItemHashMap, erlang:get({'EntryData':getInstance(), 'LASTMODIFIED'}))),
        erlang:put({This, price}, 'Money':new((erlang:get({ItemHashMap, '$class'})):get(ItemHashMap, erlang:get({erlang:get({This, basicItemData}), 'PRICE'})))),
        erlang:put({This, comment}, (erlang:get({ItemHashMap, '$class'})):get(ItemHashMap, erlang:get({erlang:get({This, basicItemData}), 'COMMENT'}))),
        erlang:put({This, customs}, (erlang:get({ItemHashMap, '$class'})):get(ItemHashMap, erlang:get({erlang:get({This, basicItemData}), 'CUSTOMS'}))),
        (erlang:get({This, '$class'})):setDownloads(This, (erlang:get({ItemHashMap, '$class'})):get(ItemHashMap, erlang:get({erlang:get({This, basicItemData}), 'DOWNLOADS'}))),
        erlang:put({This, groups}, (erlang:get({ItemHashMap, '$class'})):get(ItemHashMap, erlang:get({erlang:get({This, basicItemData}), 'GROUPS'}))),
        erlang:put({This, options}, (erlang:get({ItemHashMap, '$class'})):get(ItemHashMap, erlang:get({erlang:get({This, basicItemData}), 'OPTIONS'}))),
        erlang:put({This, permissions}, (erlang:get({ItemHashMap, '$class'})):get(ItemHashMap, erlang:get({erlang:get({This, basicItemData}), 'PERMISSIONS'}))),
        erlang:put({This, specials}, (erlang:get({ItemHashMap, '$class'})):get(ItemHashMap, erlang:get({erlang:get({This, basicItemData}), 'SPECIALS'}))).

new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    init_fields(This),
        case (fun(Target_N69307) -> (erlang:get({Target_N69307, '$class'})):contains(Target_N69307, erlang:get({'LogConfigTypeFactory':getInstance(), 'PRODUCTSEARCHLOGGING'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
            true ->
            (fun(Target_N69366) -> (erlang:get({Target_N69366, '$class'})):putF(Target_N69366, erlang:get({erlang:get({This, commonStrings}), 'START'}), This, erlang:get({erlang:get({This, commonStrings}), 'CONSTRUCTOR'})) end)(erlang:get({This, logUtil}));
            false -> ok
        end,
        EMPTY = erlang:get({'StringUtil':getInstance(), 'EMPTY_STRING'}),
        erlang:put({This, itemId}, (fun(Target_N69502) -> (erlang:get({Target_N69502, '$class'})):getNext(Target_N69502) end)('ProductIdGenerator':new())),
        erlang:put({This, number}, erlang:get({'CommonPhoneStrings':getInstance(), 'ZERO'})),
        erlang:put({This, inBaskets}, EMPTY),
        erlang:put({This, weight}, EMPTY),
        erlang:put({This, enabled}, EMPTY),
        erlang:put({This, newOrUsed}, EMPTY),
        erlang:put({This, summary}, EMPTY),
        erlang:put({This, distributor}, EMPTY),
        erlang:put({This, idUsedByDistributor}, EMPTY),
        erlang:put({This, producedBy}, EMPTY),
        erlang:put({This, productionDate}, EMPTY),
        erlang:put({This, startProductionDate}, EMPTY),
        erlang:put({This, description}, EMPTY),
        erlang:put({This, keywords}, EMPTY),
        erlang:put({This, category}, EMPTY),
        erlang:put({This, type}, EMPTY),
        erlang:put({This, smallImage}, EMPTY),
        erlang:put({This, mediumImage}, EMPTY),
        erlang:put({This, largeImage}, EMPTY),
        erlang:put({This, timeEntered}, EMPTY),
        erlang:put({This, lastModified}, EMPTY),
        erlang:put({This, price}, 'Money':new()),
        erlang:put({This, comment}, EMPTY),
        erlang:put({This, customs}, EMPTY),
        (erlang:get({This, '$class'})):setDownloads(This, EMPTY),
        erlang:put({This, groups}, EMPTY),
        erlang:put({This, options}, EMPTY),
        erlang:put({This, permissions}, EMPTY),
        erlang:put({This, specials}, EMPTY).

setId(This, ItemId) when (is_list(ItemId) orelse ItemId =:= undefined) ->
        erlang:put({This, itemId}, ItemId).

setNumber(This, Number) when (is_list(Number) orelse Number =:= undefined) ->
        erlang:put({This, number}, Number).

setInBaskets(This, Value) when (is_list(Value) orelse Value =:= undefined) ->
        erlang:put({This, inBaskets}, Value).

setWeight(This, Value) when (is_list(Value) orelse Value =:= undefined) ->
        erlang:put({This, weight}, Value).

setNewOrUsed(This, Value) when (is_list(Value) orelse Value =:= undefined) ->
        erlang:put({This, newOrUsed}, Value).

setSummary(This, Value) when (is_list(Value) orelse Value =:= undefined) ->
        erlang:put({This, summary}, Value).

setDistributor(This, Value) when (is_list(Value) orelse Value =:= undefined) ->
        erlang:put({This, distributor}, Value).

setIdUsedByDistributor(This, Value) when (is_list(Value) orelse Value =:= undefined) ->
        erlang:put({This, idUsedByDistributor}, Value).

setProducedBy(This, Value) when (is_list(Value) orelse Value =:= undefined) ->
        erlang:put({This, producedBy}, Value).

setProductionDate(This, Value) when (is_list(Value) orelse Value =:= undefined) ->
        erlang:put({This, productionDate}, Value).

setStartProductionDate(This, Value) when (is_list(Value) orelse Value =:= undefined) ->
        erlang:put({This, startProductionDate}, Value).

setDescription(This, Value) when (is_list(Value) orelse Value =:= undefined) ->
        erlang:put({This, description}, Value).

setKeywords(This, Value) when (is_list(Value) orelse Value =:= undefined) ->
        erlang:put({This, keywords}, Value).

setCategory(This, Value) when (is_list(Value) orelse Value =:= undefined) ->
        erlang:put({This, category}, Value).

setType(This, Value) when (is_list(Value) orelse Value =:= undefined) ->
        erlang:put({This, type}, Value).

setSmallImage(This, Value) when (is_list(Value) orelse Value =:= undefined) ->
        erlang:put({This, smallImage}, Value).

setMediumImage(This, Value) when (is_list(Value) orelse Value =:= undefined) ->
        erlang:put({This, mediumImage}, Value).

setLargeImage(This, Value) when (is_list(Value) orelse Value =:= undefined) ->
        erlang:put({This, largeImage}, Value).

setTimeEntered(This, Value) when (is_list(Value) orelse Value =:= undefined) ->
        erlang:put({This, timeEntered}, Value).

setLastModified(This, Value) when (is_list(Value) orelse Value =:= undefined) ->
        erlang:put({This, lastModified}, Value).

setPrice(This, Value) ->
        erlang:put({This, price}, Value).

setComment(This, Value) when (is_list(Value) orelse Value =:= undefined) ->
        erlang:put({This, comment}, Value).

setCustoms(This, Value) when (is_list(Value) orelse Value =:= undefined) ->
        erlang:put({This, customs}, Value).

setDownloads(This, Value) when (is_list(Value) orelse Value =:= undefined) ->
        erlang:put({This, downloads}, Value),
        case (not (fun(Target_N72073) -> (erlang:get({Target_N72073, '$class'})):isEmpty(Target_N72073, erlang:get({This, downloads})) end)('StringValidationUtil':getInstance())) of
            true ->
            DownloadInteger = allbinary_java:to_string(erlang:get({This, downloads})),
            case ((erlang:get({DownloadInteger, '$class'})):intValue(DownloadInteger) =/= 0) of
                true ->
                (erlang:get({This, '$class'})):setDownloadable(This, true);
                false -> ok
            end;
            false -> ok
        end.

setGroups(This, Value) when (is_list(Value) orelse Value =:= undefined) ->
        erlang:put({This, groups}, Value).

setOptions(This, Value) when (is_list(Value) orelse Value =:= undefined) ->
        erlang:put({This, options}, Value).

setPermissions(This, Value) when (is_list(Value) orelse Value =:= undefined) ->
        erlang:put({This, permissions}, Value).

setSpecials(This, Value) when (is_list(Value) orelse Value =:= undefined) ->
        erlang:put({This, specials}, Value).

setEnabled(This, Value) when (is_list(Value) orelse Value =:= undefined) ->
        erlang:put({This, enabled}, Value).

getId(This) ->
        erlang:get({This, itemId}).

getNumber(This) ->
        erlang:get({This, number}).

getInBaskets(This) ->
        erlang:get({This, inBaskets}).

getWeight(This) ->
        erlang:get({This, weight}).

getNewOrUsed(This) ->
        erlang:get({This, newOrUsed}).

getSummary(This) ->
        erlang:get({This, summary}).

getDistributor(This) ->
        erlang:get({This, distributor}).

getIdUsedByDistributor(This) ->
        erlang:get({This, idUsedByDistributor}).

getProducedBy(This) ->
        erlang:get({This, producedBy}).

getProductionDate(This) ->
        erlang:get({This, productionDate}).

getStartProductionDate(This) ->
        erlang:get({This, startProductionDate}).

getDescription(This) ->
        erlang:get({This, description}).

getKeywords(This) ->
        erlang:get({This, keywords}).

getCategory(This) ->
        erlang:get({This, category}).

getType(This) ->
        erlang:get({This, type}).

getSmallImage(This) ->
        erlang:get({This, smallImage}).

getMediumImage(This) ->
        erlang:get({This, mediumImage}).

getLargeImage(This) ->
        erlang:get({This, largeImage}).

getTimeEntered(This) ->
        erlang:get({This, timeEntered}).

getLastModified(This) ->
        erlang:get({This, lastModified}).

getPrice(This) ->
        erlang:get({This, price}).

getComment(This) ->
        erlang:get({This, comment}).

getCustoms(This) ->
        erlang:get({This, customs}).

getDownloads(This) ->
        erlang:get({This, downloads}).

getGroups(This) ->
        erlang:get({This, groups}).

getOptions(This) ->
        erlang:get({This, options}).

getPermissions(This) ->
        erlang:get({This, permissions}).

getSpecials(This) ->
        erlang:get({This, specials}).

setDownloadable(This, Downloadable) when is_boolean(Downloadable) ->
        erlang:put({This, downloadable}, Downloadable).

isDownloadable(This) ->
        erlang:get({This, downloadable}).

getEnabled(This) ->
        erlang:get({This, enabled}).

getTotal(This) ->
        ItemTotal = 'Money':new(erlang:get({This, price})),
        (erlang:get({ItemTotal, '$class'})):multiply(ItemTotal, (fun(Target_N74137) -> (erlang:get({Target_N74137, '$class'})):intValue(Target_N74137) end)(erlang:get({This, number}))),
        ItemTotal.

toHashMap(This) ->
        case (fun(Target_N74219) -> (erlang:get({Target_N74219, '$class'})):contains(Target_N74219, erlang:get({'LogConfigTypeFactory':getInstance(), 'PRODUCTSEARCHLOGGING'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
            true ->
            (fun(Target_N74278) -> (erlang:get({Target_N74278, '$class'})):putF(Target_N74278, erlang:get({erlang:get({This, commonStrings}), 'START'}), This, "toHashMap") end)(erlang:get({This, logUtil}));
            false -> ok
        end,
        HashMap = (fun(Target_N74341) -> (erlang:get({Target_N74341, '$class'})):createHashMap(Target_N74341) end)('StdUtil':getInstance()),
        (erlang:get({HashMap, '$class'})):put(HashMap, erlang:get({erlang:get({This, basicItemData}), 'ID'}), erlang:get({This, itemId})),
        (erlang:get({HashMap, '$class'})):put(HashMap, erlang:get({erlang:get({This, basicItemData}), 'NUMBER'}), erlang:get({This, number})),
        (erlang:get({HashMap, '$class'})):put(HashMap, erlang:get({erlang:get({This, basicItemData}), 'INBASKETS'}), erlang:get({This, inBaskets})),
        (erlang:get({HashMap, '$class'})):put(HashMap, erlang:get({erlang:get({This, basicItemData}), 'WEIGHT'}), erlang:get({This, weight})),
        (erlang:get({HashMap, '$class'})):put(HashMap, erlang:get({'EntryData':getInstance(), 'ENABLE'}), erlang:get({This, enabled})),
        (erlang:get({HashMap, '$class'})):put(HashMap, erlang:get({erlang:get({This, basicItemData}), 'NEWORUSED'}), erlang:get({This, newOrUsed})),
        (erlang:get({HashMap, '$class'})):put(HashMap, erlang:get({erlang:get({This, basicItemData}), 'SUMMARY'}), erlang:get({This, summary})),
        (erlang:get({HashMap, '$class'})):put(HashMap, erlang:get({erlang:get({This, basicItemData}), 'DISTRIBUTOR'}), erlang:get({This, distributor})),
        (erlang:get({HashMap, '$class'})):put(HashMap, erlang:get({erlang:get({This, basicItemData}), 'IDUSEDBYDISTRIBUTOR'}), erlang:get({This, idUsedByDistributor})),
        (erlang:get({HashMap, '$class'})):put(HashMap, erlang:get({erlang:get({This, basicItemData}), 'PRODUCEDBY'}), erlang:get({This, producedBy})),
        (erlang:get({HashMap, '$class'})):put(HashMap, erlang:get({erlang:get({This, basicItemData}), 'PRODUCTIONDATE'}), erlang:get({This, productionDate})),
        (erlang:get({HashMap, '$class'})):put(HashMap, erlang:get({erlang:get({This, basicItemData}), 'STARTPRODUCTIONDATE'}), erlang:get({This, startProductionDate})),
        (erlang:get({HashMap, '$class'})):put(HashMap, erlang:get({erlang:get({This, basicItemData}), 'DESCRIPTION'}), erlang:get({This, description})),
        (erlang:get({HashMap, '$class'})):put(HashMap, erlang:get({erlang:get({This, basicItemData}), 'KEYWORDS'}), erlang:get({This, keywords})),
        (erlang:get({HashMap, '$class'})):put(HashMap, erlang:get({erlang:get({This, basicItemData}), 'CATEGORY'}), erlang:get({This, category})),
        (erlang:get({HashMap, '$class'})):put(HashMap, erlang:get({erlang:get({This, basicItemData}), 'TYPE'}), erlang:get({This, type})),
        (erlang:get({HashMap, '$class'})):put(HashMap, erlang:get({erlang:get({This, basicItemData}), 'SMALLIMAGE'}), erlang:get({This, smallImage})),
        (erlang:get({HashMap, '$class'})):put(HashMap, erlang:get({erlang:get({This, basicItemData}), 'MEDIUMIMAGE'}), erlang:get({This, mediumImage})),
        (erlang:get({HashMap, '$class'})):put(HashMap, erlang:get({erlang:get({This, basicItemData}), 'LARGEIMAGE'}), erlang:get({This, largeImage})),
        Calendar = 'JavaCalendar':getInstance(),
        Time = (fun(Target_N75401) -> (erlang:get({Target_N75401, '$class'})):toString(Target_N75401) end)((erlang:get({Calendar, '$class'})):getTimeInMillis(Calendar)),
        (erlang:get({HashMap, '$class'})):put(HashMap, erlang:get({'EntryData':getInstance(), 'LASTMODIFIED'}), Time),
        (erlang:get({HashMap, '$class'})):put(HashMap, erlang:get({erlang:get({This, basicItemData}), 'PRICE'}), (fun(Target_N75547) -> (erlang:get({Target_N75547, '$class'})):toString(Target_N75547) end)(erlang:get({This, price}))),
        (erlang:get({HashMap, '$class'})):put(HashMap, erlang:get({erlang:get({This, basicItemData}), 'COMMENT'}), erlang:get({This, comment})),
        (erlang:get({HashMap, '$class'})):put(HashMap, erlang:get({erlang:get({This, basicItemData}), 'CUSTOMS'}), erlang:get({This, customs})),
        (erlang:get({HashMap, '$class'})):put(HashMap, erlang:get({erlang:get({This, basicItemData}), 'DOWNLOADS'}), (erlang:get({This, '$class'})):getDownloads(This)),
        (erlang:get({HashMap, '$class'})):put(HashMap, erlang:get({erlang:get({This, basicItemData}), 'GROUPS'}), erlang:get({This, groups})),
        (erlang:get({HashMap, '$class'})):put(HashMap, erlang:get({erlang:get({This, basicItemData}), 'OPTIONS'}), erlang:get({This, options})),
        (erlang:get({HashMap, '$class'})):put(HashMap, erlang:get({erlang:get({This, basicItemData}), 'PERMISSIONS'}), erlang:get({This, permissions})),
        (erlang:get({HashMap, '$class'})):put(HashMap, erlang:get({erlang:get({This, basicItemData}), 'SPECIALS'}), erlang:get({This, specials})),
        HashMap.

toVector(This) ->
        case (fun(Target_N75968) -> (erlang:get({Target_N75968, '$class'})):contains(Target_N75968, erlang:get({'LogConfigTypeFactory':getInstance(), 'PRODUCTSEARCHLOGGING'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
            true ->
            (fun(Target_N76027) -> (erlang:get({Target_N76027, '$class'})):putF(Target_N76027, erlang:get({erlang:get({This, commonStrings}), 'START'}), This, "toVector") end)(erlang:get({This, logUtil}));
            false -> ok
        end,
        Values = 'BasicArrayListD':new(),
        (erlang:get({Values, '$class'})):add(Values, erlang:get({This, itemId})),
        (erlang:get({Values, '$class'})):add(Values, erlang:get({This, number})),
        (erlang:get({Values, '$class'})):add(Values, erlang:get({This, inBaskets})),
        (erlang:get({Values, '$class'})):add(Values, erlang:get({This, weight})),
        (erlang:get({Values, '$class'})):add(Values, erlang:get({This, enabled})),
        (erlang:get({Values, '$class'})):add(Values, erlang:get({This, newOrUsed})),
        (erlang:get({Values, '$class'})):add(Values, erlang:get({This, summary})),
        (erlang:get({Values, '$class'})):add(Values, erlang:get({This, distributor})),
        (erlang:get({Values, '$class'})):add(Values, erlang:get({This, idUsedByDistributor})),
        (erlang:get({Values, '$class'})):add(Values, erlang:get({This, producedBy})),
        (erlang:get({Values, '$class'})):add(Values, erlang:get({This, productionDate})),
        (erlang:get({Values, '$class'})):add(Values, erlang:get({This, startProductionDate})),
        (erlang:get({Values, '$class'})):add(Values, erlang:get({This, description})),
        (erlang:get({Values, '$class'})):add(Values, erlang:get({This, keywords})),
        (erlang:get({Values, '$class'})):add(Values, erlang:get({This, category})),
        (erlang:get({Values, '$class'})):add(Values, erlang:get({This, type})),
        (erlang:get({Values, '$class'})):add(Values, (erlang:get({This, '$class'})):getSmallImage(This)),
        (erlang:get({Values, '$class'})):add(Values, (erlang:get({This, '$class'})):getMediumImage(This)),
        (erlang:get({Values, '$class'})):add(Values, (erlang:get({This, '$class'})):getLargeImage(This)),
        Calendar = 'JavaCalendar':getInstance(),
        Time = (fun(Target_N76818) -> (erlang:get({Target_N76818, '$class'})):toString(Target_N76818) end)((erlang:get({Calendar, '$class'})):getTimeInMillis(Calendar)),
        (erlang:get({Values, '$class'})):add(Values, Time),
        (erlang:get({Values, '$class'})):add(Values, Time),
        (erlang:get({Values, '$class'})):add(Values, (fun(Target_N76955) -> (erlang:get({Target_N76955, '$class'})):toString(Target_N76955) end)(erlang:get({This, price}))),
        (erlang:get({Values, '$class'})):add(Values, erlang:get({This, comment})),
        (erlang:get({Values, '$class'})):add(Values, erlang:get({This, customs})),
        (erlang:get({Values, '$class'})):add(Values, (erlang:get({This, '$class'})):getDownloads(This)),
        (erlang:get({Values, '$class'})):add(Values, erlang:get({This, groups})),
        (erlang:get({Values, '$class'})):add(Values, erlang:get({This, options})),
        (erlang:get({Values, '$class'})):add(Values, erlang:get({This, permissions})),
        (erlang:get({Values, '$class'})):add(Values, erlang:get({This, specials})),
        Values.

% throws Exception
getKey(This) ->
        (erlang:get({This, '$class'})):getId(This).

