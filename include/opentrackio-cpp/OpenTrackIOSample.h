/**
 * SPDX-License-Identifier: Apache-2.0
 * Copyright 2026 Mo-Sys Solutions
 */

#pragma once
#include <optional>
#include <span>
#include <nlohmann/json.hpp>
#include "OpenTrackIOProperties.h"

namespace opentrackio
{
    struct EXPORT OpenTrackIOSample
    {
        std::optional<opentrackioproperties::Camera> camera = std::nullopt;
        std::optional<opentrackioproperties::Duration> duration = std::nullopt;
        std::optional<opentrackioproperties::GlobalStage> globalStage = std::nullopt;
        std::optional<opentrackioproperties::Lens> lens = std::nullopt;
        std::optional<opentrackioproperties::Protocol> protocol = std::nullopt;
        std::optional<opentrackioproperties::RelatedSampleIds> relatedSampleIds = std::nullopt;
        std::optional<opentrackioproperties::SampleId> sampleId = std::nullopt;
        std::optional<opentrackioproperties::SourceId> sourceId = std::nullopt;
        std::optional<opentrackioproperties::SourceNumber> sourceNumber = std::nullopt;
        std::optional<opentrackioproperties::Timing> timing = std::nullopt;
        std::optional<opentrackioproperties::Tracker> tracker = std::nullopt;
        std::optional<opentrackioproperties::Transforms> transforms = std::nullopt;

        OpenTrackIOSample() = default;
        bool initialise(const nlohmann::json& json);
        bool initialise(const std::string_view jsonString);
        bool initialise(std::span<const uint8_t> cbor);

        const std::vector<std::string>& getErrors() const { return m_errorMessages; };
        const std::vector<std::string>& getWarnings() const { return m_warningMessages; };
        const nlohmann::json& getJson();

    private:
        void generateJson();
        void parseCameraToJson(nlohmann::json& baseJson);
        void parseDurationToJson(nlohmann::json& baseJson);
        void parseGlobalStageToJson(nlohmann::json& baseJson);
        void parseLensToJson(nlohmann::json& baseJson);
        void parseProtocolToJson(nlohmann::json& baseJson);
        void parseRelatedSampleIdsToJson(nlohmann::json& baseJson);
        void parseSampleIdToJson(nlohmann::json& baseJson);
        void parseSourceIdToJson(nlohmann::json& baseJson);
        void parseSourceNumberToJson(nlohmann::json& baseJson);
        void parseTimingToJson(nlohmann::json& baseJson);
        void parseTrackerToJson(nlohmann::json& baseJson);
        void parseTransformsToJson(nlohmann::json& baseJson);

        [[nodiscard]] bool isEmpty() const;
        void warnForRemainingFields(const nlohmann::json& json);
        
        std::optional<nlohmann::json> m_json = std::nullopt;
        std::vector<std::string> m_errorMessages{};
        std::vector<std::string> m_warningMessages{};
    };
} // namespace opentrackio
