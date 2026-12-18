//! Static build info for Dmg Audio Equivalent.

pub const BUILD_VERSION: &str  = "v4.5.9";
pub const BUILD_CHANNEL: &str  = "stable";
pub const BUILD_COMMIT: &str   = "0b5f0990304d";
pub const BUILD_TIMESTAMP: u64 = 1748968067;

pub fn version_tuple() -> (u16, u16, u16) {
    let mut parts = BUILD_VERSION.trim_start_matches('v').split('.');
    let major = parts.next().and_then(|s| s.parse().ok()).unwrap_or(0);
    let minor = parts.next().and_then(|s| s.parse().ok()).unwrap_or(0);
    let patch = parts.next().and_then(|s| s.parse().ok()).unwrap_or(0);
    (major, minor, patch)
}

pub fn user_agent() -> String {
    format!("{}/{} ({})", "Dmg Audio Equivalent", BUILD_VERSION, BUILD_CHANNEL)
}
