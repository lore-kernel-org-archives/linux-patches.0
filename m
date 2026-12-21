Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797873713;
	b=EjafmlcdtAZVklweDR3ao75upLBl4WJvGIqqOeQdyD6zGJ1OyEtb3fI2IKQuzm+8IEh4
	 idlsNCW16ocfhQA2gqOTYqbuyr3OglAgjxNuix+JqvHd9batwrBpC1uGnE42tQiYh8Nyx
	 lTqPFYBFMVo/lCm4USUmBnYjR559RA+poABeIj8Uyb3JMU4FTQVp/hO+WlhAo7AoZtYiQ
	 IvUEaWznSCpLF7C6COIafUMNuPayU8TXre/Jq3vHfRcxm5MxI4wKHlSqPlw4kFH6OPOqx
	 HFhjDtTRAlAsiT7ltmvBT40NXTiqPPwb1J88AUrxy8NgJkhXsXcRD5uCI44qSgBJlzA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797873713;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=IcNJCV2UMkd8+pVGTrqsS6v7m5TCBSsOBracK+3kH2E=;
	b=eChb8oMIw2JI3tz2sYNpawPjEjdkml/RiORFM3Ztm/VVxPK9z7p3/2n8++u9OkhGEa3J
	 tddhCx9UZX61/XP+bVZ4ZwqfxHhL7XcmP74BYi6NI3Hh8IkY9lVgnUQh1YxU9biD3HL+O
	 6s+HLIrcIUfQH2CwD9U3PKlm+tOhl6luOcGo72YpmmkY47llGlIZwlJVZr/3AMqLUcSST
	 QuFDA0/W+8r4xo6xWQz+VYT8O2b/VpXU9mBZrnDFy1fjyVT1zJt1SEB0qkN0idbqCQl3d
	 Uw3kwg++3OqSOv4k6FdQGliEcxgGx45yBaM0eKAArkSwKelBtWN40oTEYYh3ia9fhTw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jaVl42QL;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F0AA560AB5C5;
	Mon, 21 Dec 2026 17:21:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jaVl42QL
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EC68C1F000DB;
	Mon, 21 Dec 2026 17:21:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797873712;
	bh=IcNJCV2UMkd8+pVGTrqsS6v7m5TCBSsOBracK+3kH2E=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=jaVl42QLrJh5l2HCpoIDOV+1I8mt7GPv6ZfePbF7Lqf9XksjSx8RwK3ul13pyzA4e
	 bMPpB10EHDEpYpMEIkZZq+jikET+So0XrTjl/vVcuzQaDMSH3MXrUacCZsD15uH0X2
	 YSJ/ZySqXZlxECgXFJANEbI1PDZ+FJjtWnATvLFInFDpsDvgp/1uity6GaBxqn0DmD
	 3X5g1IPGRbTkbaqFikE1Iew6L2I2tbbK5mVc7oeZ8GmMBVcnzm2jSquXr8wvyEpWkS
	 ySfWF4ZtpzvKIBA0joW3scIRVcLcierASoPrXkSgqqGZyGIUuILTwH43ZBrAUsnIW7
	 k/r98RC6+Fw4g==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Linus Torvalds <torvalds@linux-foundation.org>,
	David Howells <dhowells@redhat.com>,
	Sasha Levin <sashal@kernel.org>,
	corbet@lwn.net,
	linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3] assoc_array: correct the documentation of get_key_chunk()'s level argument
Date: Mon, 21 Dec 2026 11:53:15 -0500
Message-ID: <20261221171316.1184659-280-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261221171316.1184659-1-sashal@kernel.org>
References: <20261221171316.1184659-1-sashal@kernel.org>
X-Mailing-List: patches@lists.linux.dev
List-Id: <patches.lists.linux.dev>
List-Post: <mailto:patches@lists.linux.dev>
List-Help: <mailto:patches+help@lists.linux.dev>
List-Subscribe: <mailto:patches+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:patches+unsubscribe@lists.linux.dev>
List-Owner: <mailto:patches+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
X-stable: review
X-Patchwork-Hint: Ignore
X-stable-base: Linux 7.3.10
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From: Linus Torvalds <torvalds@linux-foundation.org>

[ Upstream commit d36e0b560483991bc63b7b766f82396e1bf7ec33 ]

assoc_array.rst says the level passed to get_key_chunk() will be a
multiple of ASSOC_ARRAY_KEY_CHUNK_SIZE, and asks for the chunk starting
at that bit.  assoc_array_walk() after a shortcut, and both insertion
paths, pass the level of a node, which is any multiple of
ASSOC_ARRAY_LEVEL_STEP.  Each then shifts the chunk it gets back right
by level & ASSOC_ARRAY_KEY_CHUNK_MASK, so what it wants is the chunk
that contains that bit.

The keyring code copes, because keyring_get_key_chunk() divides the
level by ASSOC_ARRAY_KEY_CHUNK_SIZE before using it.  An implementation
written to the documentation does not: one that returns a one-word key
for level 0 and nothing for any other level files leaves under the
wrong slot the first time a node is split, and a later insertion hits
the BUG_ON() after found_slot_for_multiple_occupancy in
assoc_array_insert_into_terminal_node().

Say what the code expects.  get_object_key_chunk() is documented as
"the previous function", so this covers it too.

Assisted-by: LLM
Signed-off-by: Linus Torvalds <torvalds@linux-foundation.org>
Tested-by: David Howells <dhowells@redhat.com>
Reviewed-by: David Howells <dhowells@redhat.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

Lore search came back empty, so I'm finishing the analysis from the tree
evidence alone.

# Backport analysis: "assoc_array: correct the documentation of
get_key_chunk()'s level argument" (local tree v7.3.6)

## Phase 1: Commit message

- **1.1 Subject:** The subsystem is `assoc_array` (Documentation/core-
  api) and the verb is "correct". It fixes a wrong description of what
  `get_key_chunk()` receives in its `level` argument.
- **1.2 Tags:**
  - Signed-off-by: Linus Torvalds.
  - Tested-by and Reviewed-by: David Howells, who wrote assoc_array and
    the keyring code.
  - Assisted-by: LLM.
  - There is no Fixes:, Reported-by:, Link: or Cc: stable tag.
- **1.3 Body:** The doc says `level` is a multiple of
  `ASSOC_ARRAY_KEY_CHUNK_SIZE` and asks for the chunk that starts at
  that bit. In practice the callers pass node levels, which are
  multiples of `ASSOC_ARRAY_LEVEL_STEP`, and they want the chunk that
  contains that bit. An ops implementation written to the documented
  contract files leaves under the wrong slot the first time a node
  splits. A later insert then hits the `BUG_ON()` after
  `found_slot_for_multiple_occupancy` in
  `assoc_array_insert_into_terminal_node()`. The only in-tree
  implementer, the keyring code, avoids this because it divides `level`
  by `ASSOC_ARRAY_KEY_CHUNK_SIZE`.
- **1.4 Hidden fix?** No. It is openly a documentation fix with no
  runtime change.

## Phase 2: Diff

- **2.1:** One file, `Documentation/core-api/assoc_array.rst`, changes
  by +6/−4 inside the description of operation 1 (`get_key_chunk`).
- **2.2:** The text changes from "chunk starting at bit `level`, level
  is a multiple of CHUNK_SIZE" to "chunk containing bit `level`,
  starting at `round_down(level, CHUNK_SIZE)`; level is often a multiple
  of LEVEL_STEP, so the implementation must round".
- **2.3:** Category: documentation correctness. It describes an API
  contract that, if followed as written, gives a kernel BUG.
- **2.4:** The new text matches the code (verified in Phase 5). No code
  changes, so the regression risk is zero.

## Phase 3: Git history

- **3.1:** The wrong text is long-standing and present in this tree
  verbatim. Lines 126–129 of the local rst match the patch's pre-image
  exactly. The last changes to the file are formatting-only
  (`22605d257bcfc`, `54ff675c2b957`, `806654a9667c6`).
- **3.2:** There is no Fixes: tag. The doc goes back to the original
  assoc_array introduction.
- **3.3:** A standalone single patch. The only related grep hit is
  `8d4a2ec1e0b41` ("don't call compare_object() on a node"), which is
  unrelated.
- **3.4:** The author is Linus, and the patch is reviewed and tested by
  the subsystem author, David Howells.
- **3.5:** No dependencies. The context lines are identical in this
  tree, so it applies cleanly.

## Phase 4: Mailing list

- `lei q` on lore for the subject and for `get_key_chunk` returned no
  results. The thread may not be indexed yet. UNVERIFIED: the review
  discussion and any stable nomination.

## Phase 5: Code semantics, checked in this tree

- **Callers:**
  - `lib/assoc_array.c:199`: `get_key_chunk(index_key, level)` inside
    the `jumped:` walk, where `level` is a node level.
  - `lib/assoc_array.c:557-559`: `get_object_key_chunk(leaf, level)`
    followed by `base_seg >>= level & ASSOC_ARRAY_KEY_CHUNK_MASK`.
  - `lib/assoc_array.c:766-767`: the same pattern on the insertion path.
- This confirms the commit's claim: callers pass non-chunk-aligned
  levels and shift by the low bits. The shortcut path at :253 only calls
  when the level is chunk-aligned, and :754 passes `i * CHUNK_SIZE`.
- **Implementers:** `git grep assoc_array_ops` finds only
  `security/keys/keyring.c`. Its `keyring_get_key_chunk()` does `level
  /= ASSOC_ARRAY_KEY_CHUNK_SIZE` at line 288, so the in-tree user is
  correct.

## Phase 6: Local tree

- `git describe` = v7.3.6.
- The wrong documentation is present and the patch applies cleanly.
- No earlier fix for this is in the tree.

## Phase 7: Subsystem

Core-api documentation for a library used by keyrings. Low churn.

## Phase 8: Impact and risk

- **Affected:** Developers writing new or out-of-tree `assoc_array_ops`
  implementations against this tree. No runtime user is affected,
  because the only in-tree implementer is correct.
- **Failure mode if the wrong doc is followed:** a kernel `BUG_ON()` on
  node split or insertion. The doc is not just vague; following it
  produces a crash.
- **Risk:** None. Documentation only.
- **Benefit:** Small but real.

## Phase 9: Synthesis

**For:**
- It corrects documentation that is demonstrably wrong (verified against
  the callers in this tree).
- Following the wrong contract produces a kernel BUG.
- Zero regression risk, applies cleanly, and was reviewed and tested by
  the subsystem author.
- Documentation fixes are an explicit stable exception category.

**Against:**
- No runtime behaviour changes, and the in-tree implementer is already
  correct, so no stable user hits a bug today.

**Stable rules:**
1. Obviously correct: PASS (matches the code at
   assoc_array.c:199/557/766).
2. Real bug: PASS for the documentation (factually wrong API contract).
3. Important: FAIL on runtime severity, but it falls under the doc-fix
   exception.
4. Small: PASS (+6/−4).
5. No new features: PASS.
6. Applies: PASS (pre-image is byte-identical).

**Exception category:** documentation fix.

**Decision:** This is a zero-risk correction of an API contract that, as
written, leads implementers into a `BUG_ON()`. It fits the
documentation-fix exception. Its value is low, since there is no runtime
impact on existing users, but there is no cost either.

## Verification
- [Phase 1] Parsed tags: Tested-by and Reviewed-by from David Howells;
  no Fixes:, Reported-by: or Link:.
- [Phase 2] Diff: one rst file, +6/−4, text only.
- [Phase 3] `git log -- Documentation/core-api/assoc_array.rst`: only
  formatting commits; the wrong paragraph is present verbatim in v7.3.6
  (`sed -n 120,140p`).
- [Phase 5] `lib/assoc_array.c:199,253,557-559,754,766-767`: callers
  pass node levels and shift by `level & ASSOC_ARRAY_KEY_CHUNK_MASK`, as
  the commit says.
- [Phase 5] `include/linux/assoc_array_priv.h:19`:
  `ASSOC_ARRAY_LEVEL_STEP = ilog2(FAN_OUT)`.
- [Phase 5] `git grep assoc_array_ops`: the only implementer is
  `security/keys/keyring.c`, and `keyring_get_key_chunk()` divides
  `level` by `CHUNK_SIZE` (line 288).
- [Phase 6] `git describe HEAD` = v7.3.6; the patch pre-image matches,
  so it applies cleanly.
- [Phase 4] `lei q` on lore returned nothing. UNVERIFIED: review thread
  and stable discussion.
- UNVERIFIED: that following the old documentation actually triggers the
  `BUG_ON()`. That claim comes from the commit message (tested by
  Howells) and I did not reproduce it.

**YES**

 Documentation/core-api/assoc_array.rst | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/Documentation/core-api/assoc_array.rst b/Documentation/core-api/assoc_array.rst
index 19d89f92bf8da..c5ada1bff06fa 100644
--- a/Documentation/core-api/assoc_array.rst
+++ b/Documentation/core-api/assoc_array.rst
@@ -123,10 +123,12 @@ This points to a number of methods, all of which need to be provided:
 
     unsigned long (*get_key_chunk)(const void *index_key, int level);
 
-   This should return a chunk of caller-supplied index key starting at the
-   *bit* position given by the level argument.  The level argument will be a
-   multiple of ``ASSOC_ARRAY_KEY_CHUNK_SIZE`` and the function should return
-   ``ASSOC_ARRAY_KEY_CHUNK_SIZE bits``.  No error is possible.
+   This should return the ``ASSOC_ARRAY_KEY_CHUNK_SIZE`` bits of
+   caller-supplied index key that contain the *bit* position given by the
+   level argument, starting at level rounded down to a multiple of
+   ``ASSOC_ARRAY_KEY_CHUNK_SIZE``.  The level is often that of a node, which
+   is a multiple of ``ASSOC_ARRAY_LEVEL_STEP``, so the function has to do the
+   rounding.  No error is possible.
 
 
 2. Get a chunk of an object's index key::
-- 
2.53.0

