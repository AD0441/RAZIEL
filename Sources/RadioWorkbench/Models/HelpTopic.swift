import RadioCore

enum HelpTopic: String, CaseIterable, Sendable {
    case start, audio, files, images, voice, library, stations, hf, terrain
    case consultations, satellites, map, rigctl, workshop, satdump, events
    case settings, problems, requirements, glossary, data
}

extension WorkbenchDestination {
    var helpTopic: HelpTopic {
        switch self {
        case .broadcasts: .stations
        case .propagation: .hf
        case .consultations: .consultations
        case .library: .library
        case .receptionMap: .map
        case .rigctl: .rigctl
        case .workshop: .workshop
        case .satDump: .satdump
        case .decoderTools: .files
        case .externalEvents: .events
        case .decoder(let mode): mode.isImage ? .images : mode == .digitalVoice ? .voice : .audio
        }
    }
}
