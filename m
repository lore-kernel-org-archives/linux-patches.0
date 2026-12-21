Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797874733;
	b=xO88FWEJhAMrYldk5u1e1+DgXbAO+C35jWs7VtS3ZVtkuxjLG0E95Dkc4EcYZCW6uBuG
	 YaqMoVh7jwxqxkBBy43DHxRTEXCy3nxPyaczCRCs8s9GshEThCIWMLNGx7wly7fn6sX+f
	 ajDabXpWaF5tlyn9fUWF+/5TtQPXIETYnmFsM20nDH1hhSwRl6AncXPPbsa5cJ+B09D+p
	 2TNL42vvtKlaWhkRQzjmU7/PKk53Xg4D/xSh7ot4sZxvHDqSBQfslbEtPd+4a4K+qcDDo
	 xMSRUm0uYhoJBJUCPTUkJgj+ssr0I4cd04uPR356OyQCaCgxj9YohkNJAz2V3Cx6cyA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797874733;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=VPeXD76/QdoCF9gS8cMCWw+Wo9f4irlltPqavqNAKak=;
	b=gnpoZbxkFpCPk4xfSvynOL6fY5CjxcyYNt3X2zaXCe6gOx5CNxhwEQWEul2aVgHL2768
	 nJJMcwA4ElFhek9Qaouq7wnAi8n5nvUAkdkEmR2ucYplKLcXgZRByaZeO+dsNUKI5R8Fp
	 lGj+SeQW/YX2+HbahNH1Ax33NeF0BvqVaAs5YELwL6sNjKCKQrCedh9kyEc6xig3NotMg
	 Zqwz1OVi5ZA/dYvC6KGlu5YicO5KH35AzdUZoHU2CaQmj7s4xRAVhQBOWs4aBZKYN0btw
	 0ZlPyC9fNhSYW2kJOznBxk/mjngKGIoWb+jwcknTu3Q2BIiZvezuPvM8LXXrnX7zxFw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KigCrf41;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D9A836081BBF;
	Mon, 21 Dec 2026 17:38:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KigCrf41
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 931441F000D9;
	Mon, 21 Dec 2026 17:38:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797874733;
	bh=VPeXD76/QdoCF9gS8cMCWw+Wo9f4irlltPqavqNAKak=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=KigCrf414gVxQXpUDoYi61LPhNCSYL+Ld6Uglfgxq8/vu8VzNAth9ZAJwU9vho2d2
	 MlwZkM56yrtei/dOMk5EaA+P2Y0zUaTZcTiC/dgMnuu1+rMnciKJjnlKV845U1jHBm
	 riib4gqufEJs03mQGEmrGuyejLnf2jXfF4Q4P1N9O7rgjNOKo1P+rcgHJK9hXiCyLD
	 JsKWuNU8oDev2Qdyft1dOOmMChHBrKtqMfBFUiemk4Psgq9Vbad2f0gYKnHKMlsjTI
	 ZKK9iccilgnz7y2uIAmvqmt4bVZM+1d/eI7T7jrimSJ7IhE+0HsLuJrQ+E8YpfaziA
	 XecXJGiH+UGjQ==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Johannes Berg <johannes.berg@intel.com>,
	Sasha Levin <sashal@kernel.org>,
	richard@nod.at,
	anton.ivanov@cambridgegreys.com,
	johannes@sipsolutions.net,
	linux-um@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.1] um: improve checking for --no-warn-rwx-segments
Date: Mon, 21 Dec 2026 12:02:25 -0500
Message-ID: <20261221171316.1184659-830-sashal@kernel.org>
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

From: Johannes Berg <johannes.berg@intel.com>

[ Upstream commit 82ddd2bd76539021891d74797d6ab626f3cfe2f6 ]

Since LLVM=1 might end up using different linkers for
CC as linker and LD, use detect --no-warn-rwx-segments
support using CC.

Link: https://patch.msgid.link/20260923173523.15f90065ca57.I3079cffd8db3a639e93c3e2624c61bbebadc3cbd@changeid
Signed-off-by: Johannes Berg <johannes.berg@intel.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

Backport `82ddd2bd76539` to the checked-out **Linux v7.3.6** tree. UML
probes `LD` for `--no-warn-rwx-segments`, but it links `vmlinux` through
`CC`. I reproduced a final-link failure when BFD accepted the option and
Clang invoked LLD, which rejected it. The candidate fixed that failure
and applied cleanly. [UML flag selection](/home/sasha/linux-
cve/arch/um/Makefile:136) · [UML final link](/home/sasha/linux-
cve/scripts/link-vmlinux.sh:80)

### Phase 1 — Commit message

| Step | Record: |
|---|---|
| 1.1 Subject | `um` is the subsystem. `improve` is the action. The
stated intent is to check support for the warning option through the
compiler driver. |
| 1.2 Tags | `Signed-off-by: Johannes Berg <johannes.berg@intel.com>`
and the `Link:` below are the complete trailer list. There are no
`Fixes:`, reporter, tester, reviewer, acknowledgement, or stable
trailers. [Patch submission](https://patch.msgid.link/20260923173523.15f
90065ca57.I3079cffd8db3a639e93c3e2624c61bbebadc3cbd@changeid) |
| 1.3 Body | The author explains that `LLVM=1` can select different
linkers for `LD` and `CC`. The message gives no affected kernel version,
diagnostic, or reproduction. |
| 1.4 Hidden fix | The wording understates the impact. Selecting the
option using the wrong executable can pass an unsupported argument to
the final linker. The local test below demonstrated that failure. |

### Phase 2 — Diff and behavior

| Step | Record: |
|---|---|
| 2.1 Inventory | One hunk in `arch/um/Makefile`, **4 additions and 3
deletions**. Three additions are comments. The only changed logic is the
assignment to `LDFLAGS_EXECSTACK`. |
| 2.2 Before and after | Previously, `CONFIG_LD_IS_BFD=y` enabled an
`ld-option` check against `$(LD)`. The replacement uses `try-run` to
link an empty C input with `$(CC) -Wl,--no-warn-rwx-segments -shared`. A
successful link adds the option to the UML link flags. |
| 2.3 Mechanism | This is a build-tool capability detection bug. A false
positive breaks the link. A false negative leaves the BFD RWX warning
visible. Both occurred locally. |
| 2.4 Quality and risk | The probe exercises the compiler-driver
interface that consumes the option. The existing `-z noexecstack`
setting is preserved. `readelf` confirmed that suppressing the
diagnostic left the test ELF’s RWX segment permissions unchanged. [Probe
implementation](/home/sasha/linux-cve/scripts/Makefile.compiler:22) |

### Phase 3 — Git history

| Step | Record: |
|---|---|
| 3.1 Blame | `bd71558d585ac` introduced the BFD guard and `ld-option`
probe. Ancestry checks place it after v6.0-rc6 and in v6.0-rc7. Its
commit message records RWX warnings from both kallsyms links and
`vmlinux`. |
| 3.2 Introducing commit | There is no `Fixes:` trailer to follow. I
inspected the blame-identified commit directly and verified it is an
ancestor of this checkout. |
| 3.3 File history | `6aa56115c73b3` routed the flags through
`CFLAGS_vmlinux` so UML would actually use them. `83e913f52aba6`
subsequently added LTO flags. Both are ancestors of local `HEAD`. |
| 3.4 Author | Johannes Berg is a listed UML maintainer. His local UML
history also includes build work such as `6e3fc802ab86e`, which
consolidated asm-offset generation. [Maintainers](/home/sasha/linux-
cve/MAINTAINERS:28498) |
| 3.5 Prerequisites | `try-run`, `comma`, and the `CFLAGS_vmlinux` route
all exist locally. The candidate parent’s `arch/um/Makefile` is byte-
for-byte identical to this checkout’s copy. |

### Phase 4 — Mailing-list evidence

| Step | Record: |
|---|---|
| 4.1 Submission and review | `b4 dig` matched the exact patch ID. `-a`
found one revision, v1. The retrieved thread contained the cover letter
and three patches, with no review replies, objections, or stable
nomination. [Original submission](https://patch.msgid.link/2026092317352
3.15f90065ca57.I3079cffd8db3a639e93c3e2624c61bbebadc3cbd@changeid) |
| 4.2 Recipients | `b4 dig -w` and the message headers identify `linux-
um@lists.infradead.org` and Berg’s two addresses. The thread contains no
independent review or test endorsement. |
| 4.3 Bug report | The cover letter says Berg encountered problems while
getting UML working with Clang 23. It does not attribute a specific
build failure to patch 3. No separate report or affected-user count was
verified. [Cover letter](https://lore.kernel.org/linux-
um/20260923153523.987904-5-johannes@sipsolutions.net/) |
| 4.4 Series | This was patch 3/3. Patch 1 changes placement of large
ELF sections. Patch 2 changes stub compilation flags. Neither supplies
code used by this probe, and the candidate worked in isolation. |
| 4.5 Stable history | Date-bounded stable-list searches for the exact
subject and for UML plus the option name returned zero matches from
September 1 through November 28, 2026. |

### Phase 5 — Build-path analysis

| Step | Record: |
|---|---|
| 5.1 Changed code | The diff changes a Make assignment. The consuming
shell function is `vmlinux_link()`. |
| 5.2 Callers | `LD_FLAGS_CMDLINE` wraps the options in `-Wl,` and
`CFLAGS_vmlinux :=` captures them. `vmlinux_link()` consumes that value
for UML’s final link and any enabled intermediate links. [Flag
export](/home/sasha/linux-cve/arch/um/Makefile:141) |
| 5.3 Callees | The old `ld-option` executes `$(LD)` with the option and
`-v`. The new `try-run` executes `$(CC)` and uses its link exit status.
The UML branch of the link script invokes `${CC}`. [Old
probe](/home/sasha/linux-cve/scripts/Makefile.compiler:76) · [Link
invocation](/home/sasha/linux-cve/scripts/link-vmlinux.sh:103) |
| 5.4 Reachability | An ordinary `ARCH=um` build reaches the affected
code through `linux` → `vmlinux` → the `vmlinux.unstripped` link rule →
`link-vmlinux.sh`. The trigger is a build operation and requires no
kernel boot or runtime syscall. [UML target](/home/sasha/linux-
cve/arch/um/Makefile:100) · [Link rule](/home/sasha/linux-
cve/scripts/Makefile.vmlinux:65) |
| 5.5 Similar patterns | The top-level Makefile also probes BFD, but
adds that flag after UML has captured `CFLAGS_vmlinux`. The x86
compressed-kernel rule uses an analogous BFD probe and links through
`$(LD)` directly. [Top-level flag](/home/sasha/linux-cve/Makefile:1246)
· [Compressed-kernel rule](/home/sasha/linux-
cve/arch/x86/boot/compressed/Makefile:62) |

### Phase 6 — Local applicability

| Step | Record: |
|---|---|
| 6.1 Affected code | `git describe HEAD` returned `v7.3.6`, commit
`1a0388846138ed`. Lines 137–139 of its UML Makefile contain the original
probe. |
| 6.2 Backport difficulty | `git apply --check --verbose` passed against
the checkout. No adjustment is required. |
| 6.3 Equivalent fixes | The path-limited history found the earlier
flag-routing fix. Inspection and testing confirmed that the wrong-linker
probe remains active in this tree. |

### Phase 7 — Subsystem context

| Step | Record: |
|---|---|
| 7.1 Criticality | **PERIPHERAL** by the requested classification. The
changed file controls User-Mode Linux builds. A failed link prevents the
affected builder from producing the UML image. |
| 7.2 Activity | The latest 20 `arch/um` commits include active
maintenance. Blame and the Makefile history show that the specific probe
has persisted since 2022. |

### Phase 8 — Impact and risk

| Step | Record: |
|---|---|
| 8.1 Population | UML builders whose configured `LD` and compiler-
driven linker differ in support for this option. |
| 8.2 Trigger | Selecting different linker capabilities is sufficient.
The result was deterministic in the focused tests and required no
elevated builder privilege. The frequency of these configurations in
deployed build systems is unverified. |
| 8.3 Severity | **HIGH for the affected build** when LLD rejects the
argument and the final link exits 1. **LOW** in the opposite direction,
where BFD emits a warning and exits 0. |
| 8.4 Trade-off | The benefit is a working link for the failing
configuration. Regression risk is low given the single optional flag and
the successful matched-linker controls. |

These are the observed results using the checkout’s Make logic,
Clang/LLD 21.1.8, and GNU BFD 2.47.50. Both mixed configurations were
also exercised through the actual `scripts/link-vmlinux.sh` using
fixture objects.

| Kbuild `LD` | Linker invoked by `CC` | v7.3.6 | With candidate |
|---|---|---|---|
| LLD | BFD, local Clang default | Linked with an RWX warning | Linked
quietly |
| BFD | LLD | Failed with `unknown argument '--no-warn-rwx-segments'` |
Linked quietly |
| BFD | BFD | Linked quietly | Linked quietly |
| LLD | LLD | Linked quietly | Linked quietly |

### Phase 9 — Synthesis

**9.1 Record:** The strongest evidence for backporting is the reproduced
final-link failure, its correction with this patch alone, and the clean
applicability check. The scope of benefit is limited to affected UML
toolchains. A full UML kernel build and boot, other compiler versions,
and real-world prevalence remain unverified.

**9.2 Record:** Assessment against the [local stable kernel
rules](/home/sasha/linux-cve/Documentation/process/stable-kernel-
rules.rst:8).

| Criterion | Result | Evidence |
|---|---|---|
| Obviously correct and tested | PASS | The probe uses the consuming
compiler driver. Both mismatch directions and both matched controls were
tested. |
| Fixes a real user-facing bug | PASS | The local UML link script failed
before the change and succeeded afterward with the same fixture inputs.
|
| Important issue | PASS | An unsupported linker argument prevents image
generation. Build errors are explicitly covered by the stable rules. |
| Small and contained | PASS | One Makefile, +4/−3, one changed probe. |
| No new feature or API | PASS | The change selects an existing warning
option. |
| Applies to this tree | PASS | Identical preimage and successful `git
apply --check`. |

**9.3 Record:** The **build-fix** category applies.

**9.4 Record:** The demonstrated link failure and low-risk correction
justify a backport to v7.3.6.

### Verification

- **Phase 1.** Exact-subject, path-limited Git lookup and `git show`
  verified the upstream SHA, author, message, and complete trailers.
- **Phase 2.** `git show --numstat --patch` verified the hunk and
  counts. Reading `try-run` and `ld-option` established their success
  conditions. `readelf -lW` verified the BFD fixture retained its RWX
  load segment.
- **Phase 3.** Range-limited blame, path- and author-limited logs, `git
  show`, release ancestry checks, and `MAINTAINERS` verified the origin,
  flag-routing history, and author role.
- **Phase 4.** `b4 dig -c` with the default, `-a`, `-w`, and `-m` modes
  verified the match, revision, recipients, and four-message thread.
  Direct web reads failed with HTTP 403. The original thread was
  recovered through `b4`, and corrected `lei --stdin` stable-list
  queries completed successfully with zero rows.
- **Phase 5.** Source searches and reads traced the Make targets,
  variable expansion order, Kconfig linker identity, shell invocation,
  and sibling BFD probe. Clang’s `-###` output and the resolved
  `/usr/bin/ld` verified its local default linker.
- **Phase 6.** `git describe`, the top-level version fields, a parent-
  to-`HEAD` file comparison, working-tree checks, and `git apply
  --check` verified the target and clean applicability. Initial sandbox
  startup failed because `/tmp` had exhausted its inodes. The checks
  were rerun successfully.
- **Phase 7.** The 20-entry `arch/um` history, Makefile history, and UML
  maintainer entry verified subsystem scope and activity.
- **Phase 8.** Eight before-and-after fixture links produced the four
  matrix rows. Four additional runs through the checkout’s UML final-
  link script confirmed both mixed-toolchain results. The temporary
  inputs isolated flag handling from the rest of the kernel build.
- **Phase 9.** The local stable rules explicitly include build errors.
  The verdict rests on the reproduced failure, tested correction, diff
  scope, and clean application. Full-kernel build and boot coverage
  remain unverified.

**YES**

 arch/um/Makefile | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/arch/um/Makefile b/arch/um/Makefile
index 937639edc295e..d930c5f25fb95 100644
--- a/arch/um/Makefile
+++ b/arch/um/Makefile
@@ -134,9 +134,10 @@ LINK_WRAPS = -Wl,--wrap,malloc -Wl,--wrap,free -Wl,--wrap,calloc
 # Avoid binutils 2.39+ warnings by marking the stack non-executable and
 # ignorning warnings for the kallsyms sections.
 LDFLAGS_EXECSTACK = -z noexecstack
-ifeq ($(CONFIG_LD_IS_BFD),y)
-LDFLAGS_EXECSTACK += $(call ld-option,--no-warn-rwx-segments)
-endif
+# check --no-warn-rwx-segments with CC-as-linker since that gets used
+# for vmlinux and is where we need the option, in particular with LLVM=1
+# it might be different links (ld.bfd vs. ld.lld)
+LDFLAGS_EXECSTACK += $(call try-run,$(CC) -Wl$(comma)--no-warn-rwx-segments -shared -x c /dev/null -o "$$TMP",--no-warn-rwx-segments)
 
 LD_FLAGS_CMDLINE = $(foreach opt,$(KBUILD_LDFLAGS) $(LDFLAGS_EXECSTACK),-Wl,$(opt))
 
-- 
2.53.0

