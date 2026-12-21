Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797873214;
	b=1MOHYUfg4FzNzl+dzjQbVIXduRmAUZu9KaqTFQyydwDo4yvldBY4R1mDMaUox3AAhl1Z
	 mpcmr5fiRZ48qiQ0CbushhE1OgAERFngRaMsvPQG4SJ5tmbKcMNG+buYI2smerH6UmZYJ
	 E6nFqiCbNjZnaydu390JsSZgrYpkE5T/ODHBbm+VmC3CMBo+ypJ+zRfYAlDf5wjrYcSOI
	 eMsu3yFst2Ls5Af8qzXyTqhG+5NIN44N9YpRC4CY+/rg7klCVF4IWgvtYAp38jGl3flVb
	 F8cIcJJffUYhYMrMX4Neoibz8HOU67ndD2OXm24Zgrk30mwaF75o7+6ctMsXDj9JVkw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797873214;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=h4t1o+uLDGlCl5WMIxzT59SpuhuQgznOMckFmXXTf0A=;
	b=FINks9w9EWqPMGxnbjzZ+M8KrDmOF9+kymr07TOvKjsBOZvUoUymVifofbvpy3Nq5QQI
	 NwIVuRWAl625E9xtlSUZibkfEufivJx9BSTtqE3jWG+EEm9pmpZhPK+388wW9aYTXG3pH
	 HDMb2VLmaTULzOO6Dg89VZw98FVPiZ7+jb308f5FcwNzh8PAg28tUbfcK9vGsV50N4+Ym
	 RPfalIG/fm29lMl83W5fmO5PM/MTT5/LT6PxZ+tqdKDcr1WHjsP6RQ/LoI8ZtGOs5nqcG
	 FcJMZ1n/E3MA8qqx08QVNpt6L3sf9Yvge46iOxhlqlCNMRK21FedOwREQPpY1pJ7ABw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cGURx4Mf;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 83686606A689;
	Mon, 21 Dec 2026 17:13:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cGURx4Mf
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 566B21F000DA;
	Mon, 21 Dec 2026 17:13:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797873214;
	bh=h4t1o+uLDGlCl5WMIxzT59SpuhuQgznOMckFmXXTf0A=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=cGURx4MfbLXLR59y3ZF/f/QIz8bsTuMv7crH5RBMvrL8Dp4EkRqCLRryhmPrCGtkw
	 v11XWhnbEi0X2xVGy5qsOLBWihGs/ymUEFQT1l5vWXlYxsznxtspiRAHv8z0smHNdl
	 GsdSJDdnW2vLtFxu7sZchP0aqbZRxqavq2xYOLnsha652rm5W3n3232vf4v0dO95pr
	 yrz4Fgm/Og5l18EdEklOmzXs5eKbx/daJePXiT3PiGp0JdBjfnefIco0RA1E2YvXoA
	 97Z2Avq7zZ2UPueKmmIosFggKMV7QugkJvmpPR6KCKO6dRaS3lc9FZdV5Ns6vvEA19
	 FB6pbiECt49vA==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Yilin Chen <1479826151@qq.com>,
	Andreas Hindborg <a.hindborg@kernel.org>,
	Sasha Levin <sashal@kernel.org>,
	ojeda@kernel.org,
	alex.gaynor@gmail.com,
	wedsonaf@gmail.com,
	rust-for-linux@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.18] rust: configfs: fix release safety documentation
Date: Mon, 21 Dec 2026 11:48:46 -0500
Message-ID: <20261221171316.1184659-11-sashal@kernel.org>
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

From: Yilin Chen <1479826151@qq.com>

[ Upstream commit 17ca0bc06bb246d9488556f3f16ad6f37a4fc5ad ]

ItemOperationsVTable<Group<Data>, Data>::release() receives a pointer
to a config_item, not a config_group.

The old Safety docs described the pointer as a config_group embedded in
Group<Parent>. Update them to state that the pointer must be the cg_item
field of a config_group embedded in a valid Group<Data>.

Assisted-by: Codex:GPT-5
Signed-off-by: Yilin Chen <1479826151@qq.com>
Link: https://msgid.link/tencent_9FAFC60382D724C608F0F6BFABFC63BB6707@qq.com
Signed-off-by: Andreas Hindborg <a.hindborg@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

I recommend backporting `17ca0bc06bb24` to the checked-out **Linux
v7.3.6** tree. Its safety documentation gives the wrong pointer type and
names `Group<Parent>` in a callback parameterized by `Data`. The
correction matches both the C caller and the Rust implementation. The
upstream commit applies cleanly, and I verified that it changes only the
two documentation lines. [Local callback](/home/sasha/linux-
cve/rust/kernel/configfs.rs:469)

### Phase 1 — Commit message

- **1.1 Record:** Subsystem `rust: configfs`. Action `fix`. The subject
  identifies the release callback’s safety documentation as the target.
- **1.2 Record:** The four trailers are `Assisted-by: Codex:GPT-5`,
  `Signed-off-by: Yilin Chen <1479826151@qq.com>`, `Link: https://msgid.
  link/tencent_9FAFC60382D724C608F0F6BFABFC63BB6707@qq.com`, and
  `Signed-off-by: Andreas Hindborg <a.hindborg@kernel.org>`. There are
  no `Fixes`, `Reported-by`, `Tested-by`, `Reviewed-by`, `Acked-by`, or
  stable `Cc` trailers. [Original submission](https://msgid.link/tencent
  _9FAFC60382D724C608F0F6BFABFC63BB6707@qq.com)
- **1.3 Record:** The author identifies two errors in the precondition.
  The argument points to the `cg_item` field of a C `config_group`, and
  that group belongs to a Rust `Group<Data>`. The message gives no
  affected version, crash, reproducer, or runtime symptom.
- **1.4 Record:** This is an explicit documentation fix. The diff
  contains no hidden change to pointer arithmetic, ownership, or
  teardown.

### Phase 2 — Diff

- **2.1 Record:** One file, `rust/kernel/configfs.rs`, one hunk, two
  lines added and two removed. The only affected declaration is
  `ItemOperationsVTable<Group<Data>, Data>::release()`.
- **2.2 Record:** Before, the comment required a pointer to a
  `config_group` embedded in `Group<Parent>`. After, it requires a
  pointer to that C group’s `cg_item` field inside a valid
  `Group<Data>`. The callback body is identical.
- **2.3 Record:** The defect is an incorrect unsafe-callback contract. C
  declares `release(struct config_item *)`, and `struct config_group`
  declares `cg_item` as a `struct config_item`. Rust recovers the C
  group through `cg_item`, then recovers `Group<Data>` through its
  embedded group. The new wording describes both operations. [C group
  layout](/home/sasha/linux-cve/include/linux/configfs.h:77) · [C
  callback type](/home/sasha/linux-cve/include/linux/configfs.h:213) ·
  [Rust projections](/home/sasha/linux-cve/rust/kernel/configfs.rs:474)
- **2.4 Record:** The change is surgical and verifiable from both sides
  of the interface. Applying it to a copy of the target file preserved
  every non-rustdoc line. The extracted safety section also rendered
  correctly with `rustdoc`.

### Phase 3 — Git history

- **3.1 Record:** Blame on both local `HEAD` and the candidate’s parent
  attributes the erroneous lines to `446cafc295bfc`, Andreas Hindborg’s
  original Rust configfs implementation. Ancestry checks place its first
  mainline release in v6.16. It is an ancestor of local `HEAD`.
- **3.2 Record:** There is no `Fixes` trailer to follow. I inspected the
  introducing commit identified by blame instead.
- **3.3 Record:** Local file history includes `b91e8d8c2ed97`, which
  corrected subsystem callback data offsets, and `30b2dd20a4d89`, which
  added thread-safety bounds. Both address separate implementation
  issues. The upstream merge `6c1fa55e287a6` likewise distinguishes the
  safety-comment correction from the two functional fixes.
- **3.4 Record:** Yilin Chen is a contributor to this code. The path-
  limited author history includes the configfs thread-safety fix and
  safety-documentation corrections for Rust miscdevice and DRM.
  `MAINTAINERS` lists Andreas Hindborg as the Rust configfs maintainer.
  [Maintainer entry](/home/sasha/linux-cve/MAINTAINERS:6609)
- **3.5 Record:** The candidate introduces no symbol or type dependency.
  The required callback, field, Rust container, and raw `Arc` conversion
  all exist in this checkout. The clean application test confirms it
  stands alone.

### Phase 4 — Mailing list

- **4.1 Record:** `b4 dig` matched the commit to v2 by patch ID. It
  found v1 on July 7, 2026, and v2 on July 8. Hindborg proposed the
  exact field-and-container wording during v1 review. Chen adopted it in
  v2. The six archived messages contain no NAK, outstanding technical
  objection, or stable nomination. [Maintainer’s
  review](https://lore.kernel.org/all/87se5ugeuq.fsf@t14s.mail-host-
  address-is-not-set/) · [v2 thread](https://lore.kernel.org/all/tencent
  _9FAFC60382D724C608F0F6BFABFC63BB6707@qq.com/T/)
- **4.2 Record:** `b4 dig -w` listed Yilin Chen, Andreas Hindborg, Breno
  Leitao, Miguel Ojeda, `rust-for-linux`, and `linux-kernel`. Hindborg
  provided the substantive review. The recipient list alone establishes
  no review by the other recipients.
- **4.3 Record:** The commit’s link leads to the patch submission. The
  thread documents the contract mismatch. It contains no separate bug
  report, sanitizer finding, or affected-user count.
- **4.4 Record:** Both revisions were single-patch submissions. The
  maintainer’s upstream acknowledgment identifies v2 as `[1/1]` and
  names `17ca0bc06bb24`. [Upstream acknowledgment](https://lore.kernel.o
  rg/all/179067728847.2045768.15220224494391872700.b4-ty@b4/)
- **4.5 Record:** Stable-archive searches for the subject and commit ID
  found no candidate-specific discussion. A broader search returned
  release messages without an exact candidate match. This search result
  carries no weight in the verdict.

### Phase 5 — Code semantics

- **5.1 Record:** `release()` is the sole function whose documentation
  changes. No function is added or modified.
- **5.2 Record:** The Rust group item-operations table installs
  `Some(Self::release)`. The direct C caller is `config_item_cleanup()`,
  which passes `item` to `ct_item_ops->release(item)`. The Rust
  subsystem-root table has `release: None`. [Rust
  vtables](/home/sasha/linux-cve/rust/kernel/configfs.rs:489) · [C
  dispatch](/home/sasha/linux-cve/fs/configfs/item.c:117)
- **5.3 Record:** `release()` uses `container_of!` on `cg_item`, calls
  `Group::<Data>::container_of`, rebuilds the owning reference with
  `Arc::from_raw`, and drops it. The corresponding `make_group()` path
  calls `into_raw()` before returning the embedded C group.
  [Creation](/home/sasha/linux-cve/rust/kernel/configfs.rs:385) ·
  [Release](/home/sasha/linux-cve/rust/kernel/configfs.rs:474)
- **5.4 Record:** A permitted userspace `rmdir()` can reach
  `configfs_rmdir()`. Teardown puts the item reference. On the final
  put, `config_item_release()` calls `config_item_cleanup()`, which
  dispatches to the Rust callback. This establishes reachability of the
  callback. The documentation error itself has no runtime trigger.
  [Directory teardown](/home/sasha/linux-cve/fs/configfs/dir.c:1576) ·
  [Final reference handling](/home/sasha/linux-
  cve/fs/configfs/item.c:135)
- **5.5 Record:** The neighboring `drop_item()` documents its child
  argument as an item within a C group within `Group<Child>` and
  performs the same two projections. Its `Group<Parent>` wording
  concerns a separate argument that actually has type `config_group *`.
  [Sibling callback](/home/sasha/linux-cve/rust/kernel/configfs.rs:401)

### Phase 6 — Local applicability

- **6.1 Record:** `git describe --exact-match HEAD` returned `v7.3.6`,
  at `1a0388846138e`. The Makefile agrees. The incorrect contract is
  present at lines 469–470 of the target file. [Target
  source](/home/sasha/linux-cve/rust/kernel/configfs.rs:469)
- **6.2 Record:** The standard upstream diff passed `git apply --check`,
  with a 29-line offset. The longer hunk pasted in the request failed
  because its context includes lines changed by the local thread-safety
  fix. Using the upstream commit’s standard diff requires no manual
  adjustment.
- **6.3 Record:** The two related functional fixes are in the checkout.
  Inspection of `HEAD` confirms that neither corrected these
  documentation lines.

### Phase 7 — Subsystem

- **7.1 Record:** **IMPORTANT**, with a narrow affected audience. The
  file implements Rust bindings for configfs. The contract applies to
  release of Rust-backed groups. [Rust configfs maintainer
  entry](/home/sasha/linux-cve/MAINTAINERS:6609)
- **7.2 Record:** The subsystem is active. The last 20 path-limited
  commits include changes to C directory handling and Rust callback
  correctness. Blame shows that the reviewed wording predates those
  changes.

### Phase 8 — Impact and risk

- **8.1 Record:** The direct beneficiaries are developers auditing or
  maintaining Rust configfs groups on this stable tree. The Rust module
  is gated on `CONFIG_CONFIGFS_FS`, and the in-tree Rust configfs sample
  provides a concrete group implementation. [Module
  gate](/home/sasha/linux-cve/rust/kernel/lib.rs:58) · [Sample
  group](/home/sasha/linux-cve/samples/rust/rust_configfs.rs:73)
- **8.2 Record:** A developer encounters the error when reading the
  unsafe precondition. Ordinary group teardown can invoke the callback
  subject to filesystem permissions. Neither privileged nor unprivileged
  execution can trigger a failure attributable to these comment lines.
- **8.3 Record:** **LOW runtime severity.** The verified consequence is
  misleading guidance about which object the callback may recover. No
  crash, corruption, leak, or security impact was established.
- **8.4 Record:** The benefit is modest and concrete: a reviewer can
  check both unsafe pointer conversions against the stated precondition.
  Runtime regression risk is negligible because every executable line is
  preserved.

### Phase 9 — Synthesis

- **9.1 Record:** Evidence for backporting is the demonstrably incorrect
  local contract, maintainer-reviewed replacement wording, standalone
  scope, and clean application. The limiting factor is the narrow
  developer audience and absence of a runtime repair. Downstream
  incidents and independent runtime testing remain unverified.
- **9.2 Record:** The six requested criteria evaluate as follows.

  | Criterion | Result | Evidence |
  |---|---|---|
  | Obviously correct and tested | PASS | Checked both C types and Rust
  projections, applied the patch to a target-file copy, and tested
  rendering of the corrected section. |
  | Fixes a real bug affecting users | PASS | Developers reading the
  local unsafe contract are given the wrong argument and enclosing type.
  |
  | Fixes an important runtime issue | FAIL | Documentation severity is
  low. No runtime failure was established. |
  | Small and contained | PASS | One file, one hunk, two documentation
  lines replaced. |
  | No new feature or API | PASS | All non-rustdoc lines compare
  identical. |
  | Applies to this tree | PASS | The standard upstream patch applies
  directly to v7.3.6. |

- **9.3 Record:** The **documentation-fix exception** in the requested
  rubric applies. The checkout’s stable rules exclude trivial edits
  without user benefit. Correctly identifying the object required by an
  unsafe callback gives this change a specific technical benefit. [Local
  stable rules](/home/sasha/linux-cve/Documentation/process/stable-
  kernel-rules.rst:15)
- **9.4 Record:** The correction merits inclusion in v7.3.6 on that
  documentation benefit and its verified applicability.

### Verification

| Phase | Actions and results |
|---|---|
| 1 | Verified the repository root, `HEAD`, tag, and Makefile version. A
path-limited exact-subject search located the upstream non-merge commit.
Its body and trailers matched the submission supplied here. |
| 2 | `git show`, `git diff-tree --numstat`, and inspection of the
parent and result confirmed the single `+2/−2` rustdoc hunk. `git show
--check` and `checkpatch.pl` passed. |
| 3 | Blamed the lines at `HEAD` and the upstream parent, inspected
`446cafc295bfc`, and tested ancestry against v6.15, v6.16-rc1, v6.16,
and `HEAD`. Checked file history, author history, related commit
messages, function-name searches, the upstream merge, and `MAINTAINERS`.
|
| 4 | Ran `b4 dig -c` and its `-a`, `-w`, and `-m` modes. Direct web
fetches failed. `b4` and `lei` retrieved the six archived messages,
including the review and acknowledgment. Separate author, subject, and
stable-archive searches produced the results recorded above. |
| 5 | Semcode was unavailable. Used `git grep` and direct source
inspection to trace item-type construction, the C callback, Rust
projections, `Arc` ownership, VFS removal, final-reference dispatch, and
sibling callbacks. |
| 6 | Compared the working file to `HEAD`, inspected the exact target
lines, checked candidate ancestry, and searched the target file’s
history. Tested both standard and expanded diff context. Applied the
standard diff to an isolated copy and asserted that all non-rustdoc
lines remained identical. |
| 7 | Read the configfs maintainer entries and the last 20 commits
scoped to configfs and its Rust bindings. |
| 8 | Checked the configuration gate, sample, VFS permission checks, and
group teardown. The impact assessment is limited to the documented
mismatch. |
| 9 | Read the checkout’s stable rules and rendered the extracted,
patched safety section with `rustdoc`. The output contained `cg_item`
and `Group<Data>`. No full kernel build or runtime test was performed. |

**YES**

 rust/kernel/configfs.rs | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/rust/kernel/configfs.rs b/rust/kernel/configfs.rs
index ff53b3fb31c2d..0f506d3a3cf54 100644
--- a/rust/kernel/configfs.rs
+++ b/rust/kernel/configfs.rs
@@ -466,8 +466,8 @@ where
 {
     /// # Safety
     ///
-    /// `this` must be a pointer to a `bindings::config_group` embedded in a
-    /// `Group<Parent>`.
+    /// `this` must be a pointer to the `cg_item` field of a `bindings::config_group` embedded in a
+    /// valid `Group<Data>`.
     ///
     /// This function will destroy the pointee of `this`. The pointee of `this`
     /// must not be accessed after the function returns.
-- 
2.53.0

