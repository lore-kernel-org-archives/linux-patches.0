Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797874977;
	b=VYwiq3QKLtzG776hgqOnMh3RSsm+yGlOTr6bDqPc000Ez/ukXMYQwWQ+0cHEoQjq9AqX
	 Wope5cLS2LBOMeOf8nPod2Ef9g+dawB+uE6m0+U7Ae5yF8XCtgkc0Tn4sh0bQwzvpdpWG
	 RKalQUfdI3LsU+UEojXCBJCGahuJur2RTqHado5JW9C9DsxrOCXZ7Rsd/s5USJHthYCGw
	 IEWiWeq5PF1K+KzGSCgb1SK+Xxkl8kEnttRAUDZBQ/YXu37lqTAr2nA5sDiVX06CKBrNw
	 JEtD9imH0fzMNN6SBcqUFR21uArYZeh9KxTyzpjzIpsH0cJxW4sWhu5g9yQB8FFbUSw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797874977;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=C+eaLfpq4g2yWgxxn16fedLnuxO59bfI31wfoKeOvp4=;
	b=boiz0z1xX4c9PyLri5z5Kbmnon2dm4hFJInhXAsg+dC6dYQwWm6FSV7YZdBANtWwsv5E
	 KsVId9HnvEKnoKXUd+y83Oh/2fnCw3vuQpeielH8MTGXiAFzspNXnTGyRmtjuz/PgSg5t
	 ukVsFcPnEi45TxhM/pmRFM9BJwmblVfT6nQjHjSp5wnXOnEgC7v4iaTo9C4HXERARnMPY
	 L4YjqLEYJ1AZmUgzDCa33BeIU42hBF42B4Bx6I2sR5bvSlGjps29Bo5dUUy6sX37fbWZ9
	 S9xLx6cypaF4vPyiivbpVX9JWVdIew9QHVTQaYfVwKuosDBDprCbrxflgMsOvxB7t9g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YSin3quF;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9CC8C616AF99;
	Mon, 21 Dec 2026 17:42:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YSin3quF
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 87BF31F000DA;
	Mon, 21 Dec 2026 17:42:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797874977;
	bh=C+eaLfpq4g2yWgxxn16fedLnuxO59bfI31wfoKeOvp4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=YSin3quFV/KQ32X20AuONJAc0A9TmpjrPRL6dioRjAzRGTDa2B5uAHmpaDaDkkQDN
	 4SO9H5i2iiaoMTtDI6AcWMAAiGNRKkZidPRECZ5iHNb1wow7HHHUlcsRr7aQZFkSjz
	 k9ctX/kCEoDNuNkx6+Snl1VTBtHXaE2zJd/pWVojVrfHjBdLP8QSs8eUt8EblxhvtP
	 MlL0ywwDl/sxoP5AnFiz3QUGwr1s6q8QVO6RabnmDBU9jOInjh/0L14hiAvfqzjkeC
	 9op8usl7ATuqIgXzylKJOeE60lApSaixYfQj+wNeOsYZSXP/dhWiNvmkxq7lqUvnqH
	 PwYafP86e3DZg==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Sreeraj S Kurup <sreekuttan2156239@gmail.com>,
	Takashi Iwai <tiwai@suse.de>,
	Sasha Levin <sashal@kernel.org>,
	perex@perex.cz,
	tiwai@suse.com,
	alsa-devel@alsa-project.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.1] ALSA: control: Clear user-provided numid before adding a control
Date: Mon, 21 Dec 2026 12:04:46 -0500
Message-ID: <20261221171316.1184659-971-sashal@kernel.org>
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

From: Sreeraj S Kurup <sreekuttan2156239@gmail.com>

[ Upstream commit 1b5e85fd6cd25825c39e4385df7fb55f64b4520f ]

Clear the user-provided numid before checking for duplicate controls.

A non-existing numid can cause the duplicate control ID check to be
skipped, allowing a control with the same name and index to be added.

Since the kernel assigns the numid when adding a control,
ignore the value provided by userspace.

Signed-off-by: Sreeraj S Kurup <sreekuttan2156239@gmail.com>
Link: https://patch.msgid.link/20261102135034.2751-1-sreekuttan2156239@gmail.com
Signed-off-by: Takashi Iwai <tiwai@suse.de>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

**Backport commit `1b5e85fd6cd2` to the checked-out Linux v7.3.6 tree.**
An ALSA control add can succeed when it should return `-EBUSY`, leaving
two controls on the same card that an application cannot distinguish by
name and index. Moving one assignment restores the existing duplicate
check. The local file matches the upstream patch’s preimage byte for
byte, the patched file compiled, and focused tests passed.

### Phase 1 — Commit message

| Step | Record: |
|---|---|
| 1.1 Subject | `ALSA: control` · `Clear` · Ignore the caller’s numeric
control ID before adding a userspace control. |
| 1.2 Tags | `Signed-off-by: Sreeraj S Kurup
<sreekuttan2156239@gmail.com>` · `Link:` to the original submission ·
`Signed-off-by: Takashi Iwai <tiwai@suse.de>`. These are the complete
trailers. [Original submission](https://patch.msgid.link/20261102135034.
2751-1-sreekuttan2156239@gmail.com) |
| 1.3 Body | The author describes a duplicate control being accepted
because a nonexistent numeric ID directs lookup away from the name and
index. The kernel assigns the numeric ID itself. The message gives no
affected version, crash trace, or test result. |
| 1.4 Hidden fix | This is an explicit correctness fix. The observable
error is successful registration where the exclusive-add operation
should report a conflict. |

### Phase 2 — Diff

| Step | Record: |
|---|---|
| 2.1 Inventory | One hunk in `snd_ctl_elem_add()` in
`sound/core/control.c`, with two insertions and one deletion. One
insertion is a blank line. |
| 2.2 Before and after | Previously, only replacement cleared
`info->id.numid`. The patch moves the assignment just after name
validation, so both add and replace clear it before using the ID.
[Changed function](/home/sasha/linux-cve/sound/core/control.c:1744) |
| 2.3 Mechanism | `snd_ctl_find_id()` takes the numeric lookup path
whenever `numid` is nonzero. A numeric miss returns directly. Clearing
the field selects lookup by interface, device, subdevice, name, and
index. `__snd_ctl_add_replace()` then returns `-EBUSY` on a match and
assigns a fresh numeric ID on successful insertion. [ID
lookup](/home/sasha/linux-cve/sound/core/control.c:843) · [Exclusive-add
check](/home/sasha/linux-cve/sound/core/control.c:461) |
| 2.4 Quality | The change restores the check at the point where
userspace input enters control creation. Replacement already cleared the
field before removal. The diff changes no locks, allocation, driver
callbacks, or UAPI structures. |

### Phase 3 — Git history

| Step | Record: |
|---|---|
| 3.1 Blame and introduction | `2225e79b9b03` moved the reset inside `if
(replace)` during a stack-usage refactor. That refactor also omitted the
ID copy. `e79d74ab2533` restored the copy, which let the uncleared
numeric ID reach duplicate lookup on add. Both commits are ancestors of
local `HEAD`. The combination first shipped in v4.1 and was present by
v4.1-rc1. |
| 3.2 `Fixes:` target | The candidate has no `Fixes:` trailer. Its
origin was verified from blame, both historical diffs, and release
ancestry. |
| 3.3 File history | The recent local fix `aa7e5d71f90c` added a card-
shutdown check in the same function. It addresses disconnect handling.
Inspection of its diff and the current file confirms the duplicate-ID
issue persists. |
| 3.4 Author | Sreeraj S Kurup also authored ALSA compress and memory-
allocation fixes, `8794e2454799` and `9a4a81718b05`. The `SOUND`
maintainers listed locally are Jaroslav Kysela and Takashi Iwai. Iwai
committed this patch. [MAINTAINERS](/home/sasha/linux-
cve/MAINTAINERS:25610) |
| 3.5 Dependencies | The patch uses an existing field, assignment, and
lookup path. It applies standalone, and the original submission is a
single patch. |

### Phase 4 — Mailing lists

| Step | Record: |
|---|---|
| 4.1 Submission and review | `b4 dig` matched the patch ID. `-a` found
one revision, v1. The three-message thread contains the submission,
Iwai’s November 3 acceptance, and the author’s November 4
acknowledgement. No objection, requested change, or stable nomination
appeared in that thread. [Review thread](https://lore.kernel.org/linux-
sound/20261102135034.2751-1-sreekuttan2156239@gmail.com/T/) |
| 4.2 Recipients | `b4 dig -w` confirmed both sound maintainers, `linux-
sound`, and `linux-kernel` were included. Iwai replied. The commit has
no formal `Reviewed-by` or `Tested-by` trailer. |
| 4.3 Bug report | The commit link leads to the patch itself. The bug-
description search found the same three messages. An independent report,
affected-user count, and field frequency remain unverified. |
| 4.4 Series | The author/subject search and the saved thread identified
one patch. The November 4 message was a thank-you, not a revised
submission. |
| 4.5 Stable discussion | Stable-list searches for the subject and
underlying duplicate-control issue returned no matches. This had no
weight in the decision. |

### Phase 5 — Code semantics

| Step | Record: |
|---|---|
| 5.1 Modified function | `snd_ctl_elem_add()` is the only function
changed. |
| 5.2 Callers | The native ioctl handler calls it through
`snd_ctl_elem_add_user()`. The 32-bit compat handler calls it through
`snd_ctl_elem_add_compat()`. Both paths copy the caller’s control ID.
[Native wrapper](/home/sasha/linux-cve/sound/core/control.c:1875) ·
[Compat wrapper](/home/sasha/linux-cve/sound/core/control_compat.c:378)
|
| 5.3 Callees | After validation, `snd_ctl_new()` allocates the control,
the caller’s ID is copied into it, and `__snd_ctl_add_replace(...,
CTL_ADD_EXCLUSIVE)` checks and inserts it under `controls_rwsem`.
Replacement first calls `snd_ctl_remove_user_ctl()`. |
| 5.4 Reachability | The control-device file operations expose the add
and replace ioctls. A process with access to the sound card’s control
device can reach the affected path without a capability check in the
handler. Both fast and ordinary lookup give a nonzero `numid`
precedence. [Ioctl dispatch](/home/sasha/linux-
cve/sound/core/control.c:2031) · [Lookup](/home/sasha/linux-
cve/sound/core/control.c:843) |
| 5.5 Similar patterns | The driver-side `snd_ctl_new1()` builds a
control from identifying fields and leaves numeric-ID assignment to
registration. The existing userspace replacement path also clears
`numid`. Both support the proposed placement. [Driver-side
constructor](/home/sasha/linux-cve/sound/core/control.c:263) |

### Phase 6 — Local applicability

| Step | Record: |
|---|---|
| 6.1 Bug present | `git describe HEAD` returned `v7.3.6`, at
`1a0388846138`. The local add path still copies the input ID with the
reset confined to the replacement branch. |
| 6.2 Backport difficulty | Clean application. The local `control.c`
blob and the upstream parent blob are both `535ceba294acf`. `git apply
--check --verbose` passed. The exact patched file compiled against the
checkout’s configured kernel headers. |
| 6.3 Equivalent fix | The local source retains the faulty behavior. A
path-limited history search found no equivalent correction, and the
candidate is not an ancestor of local `HEAD`. |

### Phase 7 — Subsystem context

| Step | Record: |
|---|---|
| 7.1 Criticality | **IMPORTANT.** This is shared ALSA control code
built into `snd` under `CONFIG_SND`. Its scope spans sound-card drivers
that expose the control interface. [ALSA build rules](/home/sasha/linux-
cve/sound/core/Makefile:7) |
| 7.2 Activity | The latest 20 local `sound/core/` commits show active
maintenance across PCM, jack, timer, and control code. The age of this
particular defect is established separately by its history. |

### Phase 8 — Impact and risk

| Step | Record: |
|---|---|
| 8.1 Affected users | Applications that create userspace ALSA controls,
and applications that subsequently enumerate or look up controls on the
affected card. |
| 8.2 Trigger | An add supplies an unused nonzero numeric ID alongside a
compound ID that already identifies a control. This is deterministic and
requires access to the control device. Its frequency in deployed
applications is unknown. |
| 8.3 Severity | **MEDIUM.** Enumeration walks the registered controls,
while lookup by compound ID returns one match. Applications can
therefore see both entries yet cannot distinguish them by that ID. The
evidence establishes a userspace-visible correctness failure. It does
not establish a crash or security impact.
[Enumeration](/home/sasha/linux-cve/sound/core/control.c:950) ·
[Control-info lookup](/home/sasha/linux-cve/sound/core/control.c:1219) |
| 8.4 Trade-off | **Moderate benefit, very low regression risk.** The
fix restores control identity and the expected `-EBUSY` result. Adds
with zero `numid` already follow this path, and replacement already
clears it. |

### Phase 9 — Synthesis

| Step | Record: |
|---|---|
| 9.1 Evidence weighed | **For:** verified local defect, observable
ioctl behavior, maintainer acceptance, exact preimage, successful
compilation, and passing focused tests. **Limitations:** field frequency
is unknown, and no live-device test was performed. |
| 9.2 Stable rules | **1. Correct and tested — PASS.** Source trace,
compilation, and focused tests support the change. **2. Real user-
visible bug — PASS.** Exclusive add can admit a duplicate. **3.
Important issue — PASS.** Ambiguous control identity is a concrete
interface failure covered by the local rules’ broader correctness
criterion. **4. Small and contained — PASS.** One assignment moves
within one function. **5. No new feature or API — PASS.** **6. Applies
to this tree — PASS.** [Local stable rules](/home/sasha/linux-
cve/Documentation/process/stable-kernel-rules.rst:8) |
| 9.3 Exceptions | None needed. This qualifies as a functional bug fix.
|
| 9.4 Decision | Backport the upstream change as written to v7.3.6. |

### Verification

- **Phase 1.** Identified the checkout with `git describe HEAD`, `git
  rev-parse`, and the Makefile. A path-limited subject search located
  the upstream commit on `origin/master`. `git show` confirmed its body,
  author, committer, and trailers. The matching local project directory
  had no `memory/` index.
- **Phase 2.** `git show --numstat`, the complete diff, and reads of the
  local add, match, lookup, and insertion functions confirmed the line
  count, control flow, duplicate error, and kernel ID assignment.
- **Phase 3.** Targeted `git blame`, historical file reads, and `git
  show` distinguished the refactor from the subsequent ID-copy fix. `git
  merge-base --is-ancestor` checked both commits against v4.0, v4.1-rc1,
  and local `HEAD`. Path-limited file, author, and function-history
  searches and `MAINTAINERS` established the surrounding changes and
  maintainer roles.
- **Phase 4.** Ran `b4 dig` in default, `-a`, `-w`, and `-m` modes and
  read all three saved messages. Direct web and HTML archive requests
  failed. The b4/public-inbox interface retrieved the thread and
  completed the author, bug-description, and stable-list searches.
- **Phase 5.** Semcode was unavailable. Local source searches traced
  native and compat dispatch, device registration, both lookup
  implementations, the exclusive-add guard, and the driver-side
  constructor.
- **Phase 6.** Compared the local and upstream-parent blob IDs, checked
  candidate ancestry, searched local history, and ran `git apply
  --check`. Built the patched `control.o` in a temporary directory. The
  tracked ALSA source remained clean.
- **Phase 7.** Read `sound/core/Makefile`, the `SOUND` maintainer entry,
  and the latest 20 path-limited `sound/core/` commits.
- **Phase 8.** Traced control enumeration and lookup. Focused tests
  exercised the patched function’s opening block, the actual ID matcher,
  and the exclusive-add guard with stubbed storage. Matching indices
  returned `-EBUSY`, a distinct index passed the guard, and replacement
  preserved removal errors. The first harness build used a raw UAPI
  header and failed. Exporting the checkout’s header resolved it, and
  the tests passed.
- **Phase 9.** Compared these results with the checked-out stable rules.
  End-to-end ioctl behavior on a running patched kernel remains
  unverified. The environment had no `/dev/snd`.

**YES**

 sound/core/control.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/sound/core/control.c b/sound/core/control.c
index 535ceba294acf..42f16d2d0e798 100644
--- a/sound/core/control.c
+++ b/sound/core/control.c
@@ -1759,9 +1759,10 @@ static int snd_ctl_elem_add(struct snd_ctl_file *file,
 	if (strnlen(info->id.name, sizeof(info->id.name)) >= sizeof(info->id.name))
 		return -EINVAL;
 
+	info->id.numid = 0;
+
 	/* Delete a control to replace them if needed. */
 	if (replace) {
-		info->id.numid = 0;
 		err = snd_ctl_remove_user_ctl(file, &info->id);
 		if (err)
 			return err;
-- 
2.53.0

