use image::imageops::FilterType;
use image::GenericImageView;
use std::time::Instant;
use thiserror::Error;

#[flutter_rust_bridge::frb(sync)]
pub fn greet(name: String) -> String {
    return format!("Hello, {name}!");
}

#[flutter_rust_bridge::frb(sync)]
pub fn add(a: i32, b: i32) -> i32 {
    return a + b;
}

#[derive(Error, Debug)]
pub enum ConvertError {
    #[error("decode error: {0}")]
    Decode(String),
    #[error("encode error: {0}")]
    Encode(String),
    #[error("invalid parameter: {0}")]
    Invalid(String),
}

// 지워놔야 future로 쓸 수 있음 ㅇㅇ
// #[flutter_rust_bridge::frb(sync)]
pub fn convert_to_webp(
    input: Vec<u8>,
    quality: u8,
    max_width: Option<u32>,
    max_height: Option<u32>,
    lossless: bool,
) -> Result<Vec<u8>, ConvertError> {
    let t0 = Instant::now();

    // 1) 디코드
    let td_s = Instant::now();
    let mut img =
        image::load_from_memory(&input).map_err(|e| ConvertError::Decode(e.to_string()))?;
    let td_e = Instant::now();

    // 2) (선택) 리사이즈: 더 빠른 필터 사용, 비율 유지
    let tr_s = Instant::now();
    if let (Some(mw), Some(mh)) = (max_width, max_height) {
        let (w, h) = img.dimensions();
        if w > mw || h > mh {
            // 축소 배율에 따라 필터 선택: 많이 줄일수록 더 빠른 필터 사용
            let scale = (w as f32 / mw as f32).max(h as f32 / mh as f32);
            let filter = if scale > 3.0 {
                FilterType::Nearest
            } else {
                FilterType::Triangle
            };
            img = img.resize(mw, mh, filter);
        }
    }
    let tr_e = Instant::now();

    // 3) 인코드: libwebp, 알파 유무에 따라 RGB/RGBA 선택
    let te_s = Instant::now();
    let has_alpha = img.color().has_alpha();
    let webp = if has_alpha {
        // to_rgba 로 소유권 주기보다 주소값만 ㅇㅇ
        let rgba = img.into_rgba8();
        let (w, h) = rgba.dimensions();
        let encoder = webp::Encoder::from_rgba(&rgba, w as _, h as _);
        if lossless {
            encoder.encode_lossless()
        } else {
            encoder.encode(quality as f32)
        }
    } else {
        let rgb = img.into_rgb8();
        let (w, h) = rgb.dimensions();
        let encoder = webp::Encoder::from_rgb(&rgb, w as _, h as _);
        if lossless {
            encoder.encode_lossless()
        } else {
            encoder.encode(quality as f32)
        }
    };
    let te_e = Instant::now();

    eprintln!(
        "webp timing(ms): decode={} resize={} encode={} total={}",
        td_e.duration_since(td_s).as_millis(),
        tr_e.duration_since(tr_s).as_millis(),
        te_e.duration_since(te_s).as_millis(),
        te_e.duration_since(t0).as_millis(),
    );

    return Ok(webp.to_vec());
}

#[flutter_rust_bridge::frb(init)]
pub fn init_app() {
    flutter_rust_bridge::setup_default_user_utils();
}

impl From<image::ImageError> for ConvertError {
    fn from(e: image::ImageError) -> Self {
        ConvertError::Encode(e.to_string())
    }
}

/// 파일 경로를 받아 WebP로 변환 (Rust가 직접 파일을 읽음)
pub fn convert_to_webp_from_path(
    path: String,
    quality: u8,
    max_width: Option<u32>,
    max_height: Option<u32>,
    lossless: bool,
) -> Result<Vec<u8>, ConvertError> {
    let t0 = Instant::now();

    // 1) 디코드 (경로 기반)
    let td_s = Instant::now();
    let mut img = image::open(&path).map_err(|e| ConvertError::Decode(e.to_string()))?;
    let td_e = Instant::now();

    // 2) (선택) 리사이즈
    let tr_s = Instant::now();
    if let (Some(mw), Some(mh)) = (max_width, max_height) {
        let (w, h) = img.dimensions();
        if w > mw || h > mh {
            img = img.resize(mw, mh, FilterType::Triangle);
        }
    }
    let tr_e = Instant::now();

    // 3) 인코드: libwebp, 알파 유무에 따라 RGB/RGBA 선택 (into_*로 불필요한 복사 제거)
    let te_s = Instant::now();
    let has_alpha = img.color().has_alpha();
    let webp = if has_alpha {
        let rgba = img.into_rgba8();
        let (w, h) = rgba.dimensions();
        let encoder = webp::Encoder::from_rgba(&rgba, w as _, h as _);
        if lossless {
            encoder.encode_lossless()
        } else {
            encoder.encode(quality as f32)
        }
    } else {
        let rgb = img.into_rgb8();
        let (w, h) = rgb.dimensions();
        let encoder = webp::Encoder::from_rgb(&rgb, w as _, h as _);
        if lossless {
            encoder.encode_lossless()
        } else {
            encoder.encode(quality as f32)
        }
    };
    let te_e = Instant::now();

    eprintln!(
        "webp(timed, path) ms: decode={} resize={} encode={} total={}",
        td_e.duration_since(td_s).as_millis(),
        tr_e.duration_since(tr_s).as_millis(),
        te_e.duration_since(te_s).as_millis(),
        te_e.duration_since(t0).as_millis(),
    );

    Ok(webp.to_vec())
}
