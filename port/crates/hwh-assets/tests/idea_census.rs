//! The Idea generator's corpus gates (round 226): the REAL role bands
//! decode from MAIN.RF and carry the census's shape.

mod common;

use common::repo_root;
use hwh_assets::{idea, Assets};

#[test]
fn the_corpus_bands_decode_and_pool() {
    let root = repo_root();
    let assets = Assets::open(&root).expect("open asset store");
    let rf = assets.rf("MAIN").expect("MAIN.RF open");
    let bands = idea::role_bands(&rf).expect("the bands decode strictly");

    // The census: the bands cover the shipped ROLE ids (1..27), every
    // band ships a sentence pool, and role 1 is the babysitter.
    assert!(bands.len() >= 27, "the bands cover the shipped roles: {}", bands.len());
    assert!(
        bands.iter().all(|b| !b.speech.is_empty()),
        "no idea-less roles"
    );
    let b1 = bands.iter().find(|b| b.role_id == 1).expect("role 1's band");
    assert_eq!(b1.activities[0], "make the children dinner");
    assert_eq!(b1.props_singular[0], "backpack");
    // The speech pool mixes classes: the babysitter's rows are plain
    // dialogue (no mood tokens), role 6 (the rock star) carries mood
    // intros (the round-226 census: 26-row pool).
    let idea = idea::idea_rows(b1, 3);
    assert!(idea.iter().any(|s| s.contains("Name2 and Name3")), "the dialogue template rides the idea pool: {idea:?}");
    let b6 = bands.iter().find(|b| b.role_id == 6).expect("role 6's band");
    // The census: 10 of the rock star's 26 rows self-classify as mood
    // speech (intros + statements); the rest ride the idea pool.
    let mood6 = idea::mood_speech_rows(b6, 3);
    assert_eq!(mood6.len(), 10, "the rock star's mood pool");
    assert!(mood6.iter().all(|s| idea::is_mood_intro(s) || idea::is_mood_statement(s)), "the mood rows self-classify");
    assert_eq!(idea::idea_rows(b6, 3).len(), 16, "the plain rows");

    // A composition end-to-end (the tokens substituted from real rows):
    let subs = idea::IdeaSubs {
        names: &["Narrator", "Lilly", "Gary"],
        setting: "living room",
        mood: "happy",
        role_title: "babysitter",
        role_title_plural: "babysitters",
        hobby_gerund: "eating junk food",
        hobby_plural: "junk food",
        she_he: "she",
    };
    let row = idea.iter().find(|s| s.contains("Name2 and Name3")).unwrap();
    let out = idea::compose(row, b1, &subs, 0);
    assert!(!out.contains("Name"), "no raw name tokens: {out}");
    assert!(!out.contains("HobbyPluralNoun"), "no raw hobby tokens: {out}");
    assert!(out.contains("Lilly and Gary"), "the cast names substitute: {out}");
}
