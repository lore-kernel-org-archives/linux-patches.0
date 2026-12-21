Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797875096;
	b=M7aw9DuSDxLXQ7o/ClPTvKKrWwNKm4lJyRGUjkmHQbVLKkj7d9TcsaKwQond14/m7kSf
	 xKk3EIxXz/rvwO/ooXnINP3dMYzTUz0eTNbesnCDpHYQKiSlezuovDqLmxhlgJQ8E7z1L
	 DY/9s7YaHBgJ2Zd8EjwW7glXqTlvEWu2cuQVYGBE6ywewdB/ewE1GJGYOjgzHsfwHb1Qb
	 WKZ6BuPeOdlMYRPwAIVAOSgRQO6FXrkwxYwttwy+eRCYxMvt0Vtl1OcWyKyfo59Wv1QaG
	 qf8HSkBxxzj0wps8Q57kqmx1E4dCptayHXGjsRJ58qkASH4WXP8qhAB9L//fm9GGzcw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797875096;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=dRs/4U+OnYGaU6PbAFckDgpmmHedU2utlREjdFghWo0=;
	b=5IqlQ3zrkojqvZeFkS20eobFHQV6Jvmr4Y08/ydsp7FqqjUF/cNB3mEi2ldyvmPZToI7
	 y6zdPwT23U9ycIYUHYy3ehGq+mz2Gjk4JqDFan3WEFWhxBhposZfVTtnY+AbxuoSHV3+w
	 nj7LyxFDl6Pvb69ydQd41naiD30zX/UHEi+7RxFQFeLXUbNTlfXpZu+0G/WQBywDNtUmD
	 Jz2mqYFBkbwCEuKDJ05oQFSrfpSdoXEyWHTY7cRibLQ9TyO6qhWl1IZtONGAzqtHEs/1Y
	 C10wVj5hMKdsTjDDNiKq0qltpJ7OE4cvAAT8cpMyfSXKlVNbwZYNVH+bAc+6Ex/YgYQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cEEodTfo;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CCE5F608901A;
	Mon, 21 Dec 2026 17:44:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cEEodTfo
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7493D1F00ACA;
	Mon, 21 Dec 2026 17:44:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797875096;
	bh=dRs/4U+OnYGaU6PbAFckDgpmmHedU2utlREjdFghWo0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=cEEodTfoC47QEetz4nzhhpMRqOUMG5ZUYlTzH1MyW8hadMB/cOsa+aNG+tOEmBeaX
	 7KAuSkmSxR4aONXh7zhZ394e7I1TWAcsxAn+gAed2qPHJ4Xkmd2TSVSZN0ISW6kIno
	 Qv1v081OCaKOvadq0V60oTPPr5zwirlRnLQKxCZOGRmetNGlBMaZPOBOLMV8Bj9yY6
	 pbrYk+XpUw3anHcy/JlwS5EtmAdvnf7mDX9OmV+Zrkx8TMk2llMw8eUK2mwMWp3Fgd
	 AvYVsXd/ktg3XFhgxYasy07htkx+ddE6WpidjBR+jaf27K7G6yyFt8CKL9GjJEoip7
	 1k2iqjKg4hKdg==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Alistair Popple <apopple@nvidia.com>,
	Gary Guo <gary@garyguo.net>,
	Danilo Krummrich <dakr@kernel.org>,
	Sasha Levin <sashal@kernel.org>,
	ojeda@kernel.org,
	alex.gaynor@gmail.com,
	wedsonaf@gmail.com,
	rust-for-linux@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3] rust: auxiliary: let registration_data_with() closures return covariant sub-fields
Date: Mon, 21 Dec 2026 12:05:54 -0500
Message-ID: <20261221171316.1184659-1039-sashal@kernel.org>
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

From: Alistair Popple <apopple@nvidia.com>

[ Upstream commit 4075acc9d489cc6aaa37e3f4930943f32a60e7e4 ]

The closure passed to registration_data_with() currently receives
`Pin<&'a F::Of<'a>>` with `'a` universally quantified. This prevents the
closure from returning references derived from the registration data,
even for sub-fields that are covariant in their lifetime, because the
compiler cannot relate `'a` to any lifetime the caller knows about.

Tie the outer reference to the `&self` lifetime instead, i.e. pass
`Pin<&'this F::Of<'a>>`. This gives the closure the implied bound
`'a: 'this`, so covariant sub-fields such as `&'a T` can be coerced to
`'this` and returned directly, while invariant fields still cannot be
coerced and therefore cannot escape with an incorrect lifetime.

This allows auxiliary child drivers to project covariant data out of
invariant registration data without having to wrap every use in a
closure.

Link: https://lore.kernel.org/nova-gpu/DL3WPTVM033J.33RWYCZOC67Z1@kernel.org/
Suggested-by: Gary Guo <gary@garyguo.net>
Signed-off-by: Alistair Popple <apopple@nvidia.com>
Link: https://patch.msgid.link/20260909064506.910162-2-apopple@nvidia.com
Co-developed-by: Danilo Krummrich <dakr@kernel.org>
Signed-off-by: Danilo Krummrich <dakr@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

**Backport `4075acc9d489c` to the checked-out v7.3.6 tree.** Its safe
Rust accessor lets a callback assume that a temporary device borrow has
the lifetime of invariant registration data. Gary Guo identified a
possible use-after-free during destruction as a consequence. A local
compiler check confirmed the decisive point: v7.3.6 accepts a callback
that requires those lifetimes to be equal, and the patched signature
rejects it. The sole in-tree auxiliary caller only reads data. I found
no observed crash or unprivileged trigger. [Local
accessor](/home/sasha/linux-cve/rust/kernel/auxiliary.rs:317) · [Guo’s
review and follow-up](https://lkml.iu.edu/2610.2/08348.html)

### Phase 1 — Commit message

- **1.1 Record:** Subsystem `rust: auxiliary:`. Action `let`. The stated
  intent is to let closures return references to covariant fields of
  registration data.
- **1.2 Record:** The complete trailers, in order, are `Link:` to the v5
  discussion, `Suggested-by: Gary Guo <gary@garyguo.net>`, `Signed-off-
  by: Alistair Popple <apopple@nvidia.com>`, `Link:` to the v6
  submission, `Co-developed-by: Danilo Krummrich <dakr@kernel.org>`, and
  `Signed-off-by: Danilo Krummrich <dakr@kernel.org>`. There are no
  `Fixes`, `Reported-by`, `Tested-by`, `Reviewed-by`, `Acked-by`, or
  stable `Cc` trailers. [v5 discussion](https://lore.kernel.org/nova-
  gpu/DL3WPTVM033J.33RWYCZOC67Z1@kernel.org/) · [v6 submission](https://
  patch.msgid.link/20260909064506.910162-2-apopple@nvidia.com)
- **1.3 Record:** The body describes a compile-time limitation. The
  callback’s return type cannot express a field reference tied to the
  caller’s device borrow, so the driver must use the field inside the
  closure. The body names no affected release and reports no crash,
  diagnostic trace, or reproduction.
- **1.4 Record:** There is also a safety fix. The same signature that
  prevents a valid return allows the callback to assume an invalid
  lifetime relationship for invariant data. Guo identified this second
  effect in review. [Safety review](https://lists.openwall.net/linux-
  kernel/2026/10/19/2452)

### Phase 2 — Diff

- **2.1 Record:** One file, `rust/kernel/auxiliary.rs`, with **11
  additions and 6 deletions**. The only changed function is
  `Device<Bound>::registration_data_with`.
- **2.2 Record:** The first hunk documents which references a callback
  may return. The second changes `Pin<&'a F::Of<'a>>` to `Pin<&'this
  F::Of<'a>>`, ties `'this` to `&self`, and updates the safety comment.
  The function still calls `registration_data_pinned::<F>()?` and then
  `f(pinned)`. The patch changes the compile-time contract on the normal
  access path.
- **2.3 Record:** The bug category is **Rust lifetime soundness**. With
  the old signature, a callback can rely on the outer borrow and the
  invariant data’s lifetime being identical. The new signature requires
  it to work for an independently quantified inner lifetime. This
  removes the equality assumption and permits a covariant field to be
  borrowed for `'this`. [Patched API documentation](https://rust.docs.ke
  rnel.org/kernel/auxiliary/struct.Device.html)
- **2.4 Record:** The fix is surgical. In compile-only tests using the
  actual old and new methods, an ordinary read compiled with both, a
  covariant-field return compiled only with the patch, and a callback
  requiring equal lifetimes compiled only with the old method. This
  identifies the source-compatibility risk precisely: callbacks relying
  on the old equality can stop compiling.

### Phase 3 — Git history

- **3.1 Record:** Blame attributes the entire original method to
  `491784c54cc10`, *rust: auxiliary: add registration_data_with() for
  ForLt types*. Ancestry checks place its introduction in the v7.3
  development cycle, by v7.3-rc1, and confirm it is in local `HEAD`.
- **3.2 Record:** There is no `Fixes:` target. Inspecting the
  introducing commit independently confirmed that it deliberately opened
  the closure accessor to non-covariant data and relied on the closure’s
  lifetime bound for safety.
- **3.3 Record:** Local file history includes registration-data
  generalization, the `CovariantForLt` split, device-ID changes, and
  module reorganization. The candidate is patch 1 of 13, but the
  accessor change stands alone.
- **3.4 Record:** Alistair Popple has prior local Rust PCI contributions
  and authored related Nova changes. The local `MAINTAINERS` entry names
  co-developer Danilo Krummrich as an auxiliary-bus maintainer.
  [Maintainer entry](/home/sasha/linux-cve/MAINTAINERS:4374)
- **3.5 Record:** The required `ForLt` accessor and pinned-data helper
  are present. The later Nova consumer, `6e70b1719991`, uses the new
  signature. The dependency runs from Nova to this patch.

### Phase 4 — Mailing lists

- **4.1 Record:** `b4 dig` matched the exact patch ID to **v6 01/13**.
  It found series revisions v1 through v6. The cover letter identifies
  this accessor change as new in v6. On October 19, Guo identified the
  lifetime problem and asked for a standalone fix. Three minutes later
  he asked readers to ignore his message after noticing the patch had
  merged. His follow-up gave no technical correction. The retrieved
  thread contains no NAK or explicit stable nomination. [Series
  cover](https://lore-kernel.gnuweeb.org/nova-
  gpu/20260909064506.910162-1-apopple%40nvidia.com/) · [Both October
  messages](https://lkml.iu.edu/2610.2/08348.html)
- **4.2 Record:** `b4 dig -w` lists all three local auxiliary-bus
  maintainers: Greg Kroah-Hartman, Rafael J. Wysocki, and Danilo
  Krummrich. Gary Guo, the Rust for Linux and Nova lists, `dri-devel`,
  and LKML were also recipients. Krummrich reported testing a diff whose
  auxiliary-file before and after blob IDs match the candidate. [Tested
  diff](https://lore.kernel.org/nova-
  gpu/DL3WPTVM033J.33RWYCZOC67Z1@kernel.org/)
- **4.3 Record:** The commit links lead to design and testing
  correspondence. Guo’s later message gives a safety analysis. An
  automated reviewer separately questioned lifetime handling during
  unregister. This patch does not change unregister, and that separate
  allegation contributes no weight to the verdict. No affected-user
  count or runtime incident was established.
- **4.4 Record:** The series adds a Nova driver API and GPU-information
  ioctl. The cover also mentions a Rust debug-assertions build issue
  handled by a separate patch. Neither the ioctl nor that build fix is
  needed to backport this method change. [Series cover](https://lore-
  kernel.gnuweeb.org/nova-
  gpu/20260909064506.910162-1-apopple%40nvidia.com/)
- **4.5 Record:** Stable-archive mirror searches for the exact subject
  phrase and commit prefix found no match. Direct lore requests were
  intermittently unavailable, so this establishes only what the
  retrieved records show.

### Phase 5 — Code semantics

- **5.1 Record:** `auxiliary::Device<Bound>::registration_data_with` is
  the only modified method. `registration_data_pinned` appears in the
  diff’s context header.
- **5.2 Record:** The only invocation of this **auxiliary** method in
  tracked local source is in the Rust auxiliary-driver sample. The DRM
  ioctl match calls a distinct method with the same name. [Sample
  call](/home/sasha/linux-cve/samples/rust/rust_driver_auxiliary.rs:163)
  · [DRM call](/home/sasha/linux-cve/rust/kernel/drm/ioctl.rs:198)
- **5.3 Record:** The auxiliary accessor calls
  `registration_data_pinned`, which checks for missing data (`ENOENT`),
  verifies `TypeId` (`EINVAL` on mismatch), borrows the pinned
  allocation, and projects its data field. The wrapper then invokes the
  callback. Registration owns that allocation and releases it during
  teardown. [Helper](/home/sasha/linux-cve/rust/kernel/auxiliary.rs:274)
  · [Teardown](/home/sasha/linux-cve/rust/kernel/auxiliary.rs:562)
- **5.4 Record:** The verified call chain is auxiliary bus probe → Rust
  adapter `probe_callback` → sample `AuxiliaryDriver::probe` →
  `ParentDriver::connect` → accessor. The sample locks its data, reads
  the parent device reference, logs, and returns `()`. It does not
  retain the callback borrow. No userspace path to the reported failure
  was verified. [Bus entry](/home/sasha/linux-
  cve/drivers/base/auxiliary.c:210) · [Rust adapter](/home/sasha/linux-
  cve/rust/kernel/auxiliary.rs:84) · [Sample probe](/home/sasha/linux-
  cve/samples/rust/rust_driver_auxiliary.rs:44)
- **5.5 Record:** The adjacent direct accessor requires
  `CovariantForLt`. The separate DRM accessor has a similar equal-
  lifetime signature under its own registration contract. This candidate
  changes only the auxiliary accessor. [Direct
  accessor](/home/sasha/linux-cve/rust/kernel/auxiliary.rs:342) · [DRM
  accessor](/home/sasha/linux-cve/rust/kernel/drm/device.rs:421)

### Phase 6 — Local applicability

- **6.1 Record:** `git describe HEAD` returned **v7.3.6**, at
  `1a0388846138`. The Makefile independently reports 7.3.6. The original
  signature is present at line 319. [Local signature](/home/sasha/linux-
  cve/rust/kernel/auxiliary.rs:319)
- **6.2 Record:** **Clean apply.** The entire local `auxiliary.rs` blob
  matches the candidate’s preimage, `60dfbec8f3302`. `git apply --check
  --verbose` succeeded without adjustment.
- **6.3 Record:** The file comparison, current signature, and path-
  limited history show that this checkout has no equivalent correction
  to the auxiliary method.

### Phase 7 — Subsystem

- **7.1 Record:** **IMPORTANT, config-specific.** This is a shared Rust
  driver-core abstraction for the auxiliary bus. Its safety contract
  applies to Rust auxiliary child drivers using the accessor. [Module
  configuration](/home/sasha/linux-cve/rust/kernel/lib.rs:48)
- **7.2 Record:** The local `rust/kernel/` history shows active
  maintenance, including recent callback thread-safety, `Sync` bound,
  and driver-abstraction fixes. Blame dates this particular signature to
  the v7.3 cycle.

### Phase 8 — Impact and risk

- **8.1 Record:** Exposure requires Rust and auxiliary-bus support. The
  sole local caller also requires the optional PCI-dependent auxiliary
  sample. The workspace `.config` disables Rust. [Sample
  configuration](/home/sasha/linux-cve/samples/rust/Kconfig:152)
- **8.2 Record:** The unsafe assumption matters when driver code relies
  on equality between a device borrow and an invariant registration-data
  lifetime. The local sample does not do this. Trigger frequency and
  unprivileged reachability are unverified.
- **8.3 Record:** **HIGH potential severity.** Guo identified use-after-
  free during destruction as a consequence. The compiler experiment
  verifies the erroneous permission in the old interface. An actual
  kernel use-after-free was neither reported in the reviewed material
  nor reproduced here. [Reviewer
  analysis](https://lists.openwall.net/linux-kernel/2026/10/19/2452)
- **8.4 Record:** **High safety benefit for users of the abstraction,
  narrow demonstrated exposure, low backport risk.** The compiler can
  enforce the corrected contract at the existing method boundary. The
  patch applies verbatim, and the only local caller uses an ordinary
  read. Out-of-tree callback compatibility remains unverified.

### Phase 9 — Synthesis

- **9.1 Record:** Evidence for backporting includes the verified
  lifetime defect in a safe interface, the reviewer’s teardown analysis,
  independent testing of the matching diff, and exact local
  applicability. Evidence against includes the absence of a failing in-
  tree caller, added projection functionality, and a source-
  compatibility change. Production incidence and runtime impact remain
  unverified.
- **9.2 Record:** The six requested stable criteria evaluate as follows.
  [Local stable rules](/home/sasha/linux-
  cve/Documentation/process/stable-kernel-rules.rst:8)

  | Criterion | Result | Evidence |
  |---|---|---|
  | Obviously correct and tested | PASS | Independent testing of the
  matching diff and six local compiler checks across the two signatures.
  |
  | Fixes a real bug affecting users of the interface | PASS | The local
  safe API accepts an invalid lifetime assumption for invariant data. |
  | Important issue | PASS | The defect is in a memory-safety contract,
  with a specific teardown consequence identified in review. |
  | Small and contained | PASS | One method, one file, +11/−6 including
  documentation. |
  | No new features or APIs | FAIL | The existing kernel Rust method
  also gains the ability to return covariant fields. There is no new
  userspace API. |
  | Applies to this tree | PASS | Identical preimage and successful dry-
  run application. |

- **9.3 Record:** No device-ID, hardware-quirk, device-tree, build-fix,
  or documentation-only exception applies.
- **9.4 Record:** Backport this commit on its independent safety merit.
  The same signature change that permits valid projections also closes
  the verified lifetime hole. No Nova series patches are required.

### Verification

| Phase | Actions and results |
|---|---|
| 1 | Located the commit by path-limited subject search and read its
full Git message. Confirmed the subject, body, author, committer, and
six trailers. |
| 2 | Inspected `git show --numstat --patch` and the default-context
diff. Confirmed both hunks, +11/−6, and the unchanged helper call and
callback invocation. `git diff --check` passed. |
| 3 | Ran line-range blame, inspected `491784c54cc10`, checked release
and `HEAD` ancestry with `git merge-base --is-ancestor`, and searched
file history, author history, and `MAINTAINERS`. Inspected the
subsequent Nova consumer. |
| 4 | Ran `b4 dig -c`, `-a`, `-w`, and `-m`. Read the 23-message matched
mailbox and the linked 57-message earlier thread. Compared Krummrich’s
tested diff IDs, read both Guo replies, and searched the stable archive
and mirrors. Direct web requests returned access errors and some `b4`
requests returned HTTP 503. The mailboxes and archive copies supplied
the cited correspondence. |
| 5 | Semcode was unavailable. Searched tracked source with `git grep`,
resolved the two distinct methods, and read the C probe, Rust adapter,
sample, helper, teardown, and `ForLt` definitions. |
| 6 | Checked the tag, Makefile, local source, blob IDs, scoped Git
status and history, and `git apply --check --verbose`. The patch applies
cleanly. The reviewed source was not modified. |
| 7 | Read the auxiliary-bus maintainer entry, module configuration, and
the 20 most recent local `rust/kernel/` history entries. |
| 8 | Checked sample Kconfig, `.config`, and the sole caller. Used
`rustc 1.100.0` with the extracted methods and a stubbed storage helper.
After correcting a syntax typo in the temporary fixture, all six compile
expectations matched. These were type checks. No full kernel build,
boot, or crash test was performed. |
| 9 | Compared the verified results with the checkout’s stable rules and
the six requested criteria. No runtime incident, out-of-tree trigger, or
stable nomination was assumed. |

**YES**

 rust/kernel/auxiliary.rs | 17 +++++++++++------
 1 file changed, 11 insertions(+), 6 deletions(-)

diff --git a/rust/kernel/auxiliary.rs b/rust/kernel/auxiliary.rs
index 60dfbec8f3302..06f816420790a 100644
--- a/rust/kernel/auxiliary.rs
+++ b/rust/kernel/auxiliary.rs
@@ -305,6 +305,10 @@ impl Device<device::Bound> {
     /// `F` is the [`ForLt`](trait@ForLt) encoding of the data type. The closure receives a pinned
     /// reference to the registration data.
     ///
+    /// The outer reference carries the `&self` lifetime while the inner type carries the HRTB
+    /// lifetime `'a`, implying `'a` outlives `&self`. This allows the closure to coerce covariant
+    /// sub-fields (e.g. `&'a T` to the caller's lifetime) and return them directly in `R`.
+    ///
     /// For covariant types that implement [`trait@CovariantForLt`], prefer
     /// [`registration_data`](Self::registration_data) which returns a direct reference.
     ///
@@ -314,13 +318,14 @@ impl Device<device::Bound> {
     /// Returns [`ENOENT`] if no registration data has been set, e.g. when the device was
     /// registered by a C driver.
     #[inline]
-    pub fn registration_data_with<F: ForLt + 'static, R>(
-        &self,
-        f: impl for<'a> FnOnce(Pin<&'a F::Of<'a>>) -> R,
+    pub fn registration_data_with<'this, F: ForLt + 'static, R>(
+        &'this self,
+        f: impl for<'a> FnOnce(Pin<&'this F::Of<'a>>) -> R,
     ) -> Result<R> {
-        // SAFETY: The HRTB closure prevents the caller from smuggling in references with a
-        // concrete short lifetime, making the round-trip from `'static` sound regardless of
-        // variance.
+        // SAFETY: The HRTB on the inner type prevents the caller from exploiting a specific
+        // choice of `'a`. Covariant sub-fields can be safely coerced to `'this`, while
+        // invariant fields cannot be coerced and thus cannot escape with an incorrect
+        // lifetime.
         let pinned = unsafe { self.registration_data_pinned::<F>()? };
 
         Ok(f(pinned))
-- 
2.53.0

