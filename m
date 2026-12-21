Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797873263;
	b=Tja61ePZEAhWLK31mGQfqML7C6t5o9wxhUOIJOFQcLmm9uJCi6rsLwDyRQg5NZV5aQmb
	 ZhfRKDNI+A5/mtQ+Pqlh78Z7p1JHzM44bpeIXP7wghkyUXy3AaIfmJH6f5g5i9/dhNDHp
	 OrkkW36fCbGKhyfGikPpN1FCyQSWzrXprzyEsVfc1PiiSzNBJ2wWV81cCPZMau2hbtbOc
	 XkMxF9vUQJAN0kdj6LZFU5v08G6M86pGKhrL2q5mqI4L9bdA/D4tJYqEaisn9Q9H0cbIM
	 Y75cfIdpR85GrlTqZth2YyRyy0AK63V+pZp7003RnF4MKQdoL8pP24pyOV5BG+fnUOg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797873263;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=P+oLwchqYA25SqDxbG39o3Jdv6IN2feB1ZWYPgtYsJI=;
	b=rlZVEwtjCbeUIiMj07Cw92poDvqxEA0djDvwOeahBIjkkbG+NxxVehrC9zyEPZeMgyZa
	 qPxIc77nXkhkBw1SrKigqD8IZz/gbIIefL8ydz/SOaILw0PhF0k4VOJOIF//+O2YwPLSH
	 mJXAYWxTBwl1B7c568Z1grrzQmm3VyHHoGJ1aPaALrXeVxOLBDUMcyPC31j1wX2eII6DS
	 lGrbSjubjzI3ra16Y5FRsYSoc+B8mmgFJDy8ib9Q3wq/NEc6ZHC1/djPPNBRQSMB55rw7
	 FWqftmyNugWyc5Nsm7z/NmuyxFEx122HIFrdRnwhPIGAizRWQ9Q476tZUZKWoM6DY4w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=F5DLqck2;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 76FF6606A684;
	Mon, 21 Dec 2026 17:14:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=F5DLqck2
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D4FE71F00ACA;
	Mon, 21 Dec 2026 17:14:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797873263;
	bh=P+oLwchqYA25SqDxbG39o3Jdv6IN2feB1ZWYPgtYsJI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=F5DLqck2qfhK7FaZ8U+wXxxz/BHFHwhqf9jICzrqif+h2Fi3VgXAp6wavkx9HRVL8
	 wQJx88q8AF0Uk1YcNnR9Ny/dDBU58vbZP5Am6MLzQ8LLx3kfRji6Yb8LULBodQXzTr
	 2LzRcWHPlBljcHcubxYLh12omPUyvzxK+yNxhmlcCOOI7c7b1nD3OVjej729OYvZhh
	 k23MbCWFIeEZiM8nw5YsHUEP0AqT2bErJxTT7OrC/KG6N+AuoKsIoGoqzzAlMrwyCv
	 Z2zb5VTAaiJHPshG1ZqzBdtjQqHUWl2xnd3AyRVvevib/eo/A6RpVIYSJ4Z4ECAmyr
	 CFI9Z/SbaW6nw==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Martin George <martinus.gpy@gmail.com>,
	Martin George <marting@netapp.com>,
	Hannes Reinecke <hare@kernel.org>,
	Keith Busch <kbusch@kernel.org>,
	Sasha Levin <sashal@kernel.org>,
	axboe@fb.com,
	sagi@grimberg.me,
	linux-nvme@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.1] nvme-fabrics: use kfree_sensitive() for the old DH-HMAC-CHAP secret
Date: Mon, 21 Dec 2026 11:49:10 -0500
Message-ID: <20261221171316.1184659-35-sashal@kernel.org>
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

From: Martin George <martinus.gpy@gmail.com>

[ Upstream commit 68099cf27253a8c89d703a282d3d811446d9453b ]

When a connect string overrides dhchap_secret or dhchap_ctrl_secret,
nvmf_parse_options() frees the previous raw secret with plain kfree().
The invalid-input path already uses kfree_sensitive(), so do the same
for the replaced secret.

Signed-off-by: Martin George <marting@netapp.com>
Reviewed-by: Hannes Reinecke <hare@kernel.org>
Signed-off-by: Keith Busch <kbusch@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

**Backport `68099cf27253` to the checked-out v7.3.6 tree.** When a
connect request supplies the same DH-HMAC-CHAP option twice, the parser
frees the first credential without guaranteeing its erasure. The patch
wipes that allocation before freeing it. Both affected lines are present
locally, both hunks apply cleanly, and the patched object builds. The
security benefit is specific to the discarded credential copy. No
disclosure to userspace was demonstrated.

### Phase 1 — Commit message

- **1.1 Record:** The subsystem is `nvme-fabrics` and the action verb is
  “use.” The stated intent is to erase the previous host or controller
  authentication secret when a connect option overrides it.
- **1.2 Record:** The complete commit trailers are `Signed-off-by:
  Martin George <marting@netapp.com>`, `Reviewed-by: Hannes Reinecke
  <hare@kernel.org>`, and `Signed-off-by: Keith Busch
  <kbusch@kernel.org>`. There is no `Fixes`, `Reported-by`, `Tested-by`,
  `Acked-by`, `Link`, or stable `Cc` trailer.
- **1.3 Record:** The author identifies two plain `kfree()` calls on the
  successful replacement path. The invalid-input path already uses
  `kfree_sensitive()`. The message gives no affected release, crash,
  user report, or observed credential disclosure.
- **1.4 Record:** The security purpose is explicit in the series cover
  letter. The author describes the series as hardening and identifies
  the consequence as raw secret material persisting in freed slab
  memory. [Series cover letter](https://lore.kernel.org/linux-
  nvme/20261116100244.7824-1-marting@netapp.com/)

### Phase 2 — Diff

- **2.1 Record:** One file and one function change.
  `drivers/nvme/host/fabrics.c` has two additions and two removals in
  `nvmf_parse_options()`.
- **2.2 Record:** The first hunk changes how the parser releases the old
  `dhchap_secret`. The second makes the identical change for
  `dhchap_ctrl_secret`. In each case the parser has already allocated
  and validated the replacement. It then releases the old allocation and
  assigns the new pointer. Both hunks affect successful option parsing.
  [Host secret case](/home/sasha/linux-
  cve/drivers/nvme/host/fabrics.c:1023) · [Controller secret
  case](/home/sasha/linux-cve/drivers/nvme/host/fabrics.c:1038)
- **2.3 Record:** The defect is incomplete credential erasure. Plain
  `kfree()` releases the allocation without an unconditional wipe. The
  local `kfree_sensitive()` obtains the allocation size, calls
  `memzero_explicit()`, and then calls `kfree()`. It accepts `NULL`,
  which matters on the first occurrence of each option. [Allocator
  implementation](/home/sasha/linux-cve/mm/slab_common.c:1263)
- **2.4 Record:** The allocation and release functions are compatible.
  `match_strdup()` returns a separately allocated string through
  `kmemdup_nul()`. The patch preserves ownership, validation, return
  values, and replacement order. Its added work is a wipe of the old
  allocation during controller setup. [String
  allocation](/home/sasha/linux-cve/lib/parser.c:350)

### Phase 3 — Git history

- **3.1 Record:** Blame attributes both plain frees to `f50fff73d620c`,
  “nvme: implement In-Band authentication.” Its diff introduced both
  lines. Ancestry checks place it after v5.19, in v6.0-rc1, and in the
  local `HEAD`.
- **3.2 Record:** There is no `Fixes` trailer to follow. The introducing
  commit was identified independently through blame and its diff.
- **3.3 Record:** Two local fixes cover adjacent paths. `0a1fc2f301529`
  wipes the final secrets in `nvmf_free_options()`. `afdee49a1b88e`
  frees and wipes a newly allocated string when validation fails. The
  earlier accepted string discarded by a duplicate option reaches
  neither cleanup.
- **3.4 Record:** Martin George is a recurring NVMe contributor. His
  scoped history includes host authentication changes and the companion
  sysfs patch. `MAINTAINERS` lists reviewer Hannes Reinecke for NVMe
  Fabrics authentication and committer Keith Busch for the NVMe host
  driver. [Maintainer entries](/home/sasha/linux-cve/MAINTAINERS:19583)
- **3.5 Record:** The companion commit `7fce38923253c` changes only
  `drivers/nvme/host/sysfs.c`. The candidate uses a helper already
  called in the local parser and applies independently.

### Phase 4 — Mailing-list research

- **4.1 Record:** `b4 dig` matched the submission by patch ID. Its
  revision search found v1, posted November 16, 2026, as patch 2/2.
  Hannes Reinecke and Christoph Hellwig both gave this patch a
  `Reviewed-by`. The retrieved thread contains no objection or stable
  nomination for patch 2. [Submission](https://lore.kernel.org/linux-
  nvme/20261116100244.7824-3-marting@netapp.com/) · [Reinecke
  review](https://lore.kernel.org/linux-
  nvme/0288068a-3086-4483-995e-ca4e9abca8fc@suse.de/) · [Hellwig
  review](https://lore.kernel.org/linux-
  nvme/20261120172937.GD1055@lst.de/)
- **4.2 Record:** `b4 dig -w` identified `linux-nvme`, Christoph
  Hellwig, Keith Busch, Sagi Grimberg, and Hannes Reinecke among the
  original recipients. Hellwig’s review appears in the discussion in
  addition to Reinecke’s commit trailer.
- **4.3 Record:** There is no linked bug report or reporter trailer. The
  retrieved thread supplies no incident, affected-user count, or runtime
  test report for this patch.
- **4.4 Record:** Patch 1/2 concerns runtime secret rotation through
  sysfs. Patch 2/2 concerns duplicate options while parsing a connect
  request. They address separate allocations. [Companion
  submission](https://lore.kernel.org/linux-
  nvme/20261116100244.7824-2-marting@netapp.com/)
- **4.5 Record:** Exact-subject stable archive searches returned no
  match. A broader search found the distinct teardown fix. Some archive
  queries were denied, so the absence of any stable discussion remains
  unverified. [Earlier teardown fix](https://lore.kernel.org/stable/2026
  0408175933.961802538@linuxfoundation.org/)

### Phase 5 — Code semantics and reachability

- **5.1 Record:** `nvmf_parse_options()` is the only modified function.
- **5.2 Record:** Its sole direct caller is `nvmf_create_ctrl()`, which
  zero-allocates fresh options for each request. A non-`NULL` old secret
  at either changed line therefore comes from an earlier occurrence of
  that same option in the request. [Controller
  creation](/home/sasha/linux-cve/drivers/nvme/host/fabrics.c:1328)
- **5.3 Record:** The parser splits the connect string with `strsep()`,
  identifies each option with `match_token()`, and copies each secret
  with `match_strdup()`. It records seen options in a bitmask and
  processes repeated tokens. [Parsing loop](/home/sasha/linux-
  cve/drivers/nvme/host/fabrics.c:742)
- **5.4 Record:** A userspace write to `/dev/nvme-fabrics` reaches
  `nvmf_dev_write()`, then `nvmf_create_ctrl()`, then the parser.
  Parsing precedes transport lookup, so the replacement can occur even
  if controller creation later fails. This is a controller-management
  path outside normal block I/O. [Write handler](/home/sasha/linux-
  cve/drivers/nvme/host/fabrics.c:1405) · [Device
  registration](/home/sasha/linux-cve/drivers/nvme/host/fabrics.c:1499)
- **5.5 Record:** Invalid-input cleanup and final option teardown
  already wipe secret allocations. Two other buffers containing the
  connect string, `options` in the parser and `buf` in the write
  handler, still receive plain `kfree()`. The candidate therefore
  removes one independently allocated copy per replacement; it does not
  establish complete erasure of the request. [Parser
  cleanup](/home/sasha/linux-cve/drivers/nvme/host/fabrics.c:1120) ·
  [Write cleanup](/home/sasha/linux-
  cve/drivers/nvme/host/fabrics.c:1434)

### Phase 6 — Local applicability

- **6.1 Record:** `git describe HEAD` reports **v7.3.6**, and the
  Makefile agrees. Both affected frees are present at local lines 1035
  and 1050. [Kernel version](/home/sasha/linux-cve/Makefile:2)
- **6.2 Record:** `git apply --check --verbose` accepted both upstream
  hunks with a six-line offset. No edit or prerequisite was needed. A
  scratch copy of the patched local source compiled against the
  checkout’s generated headers with the host authentication cases
  enabled.
- **6.3 Record:** Scoped history and current source confirm that the
  earlier parse-failure and teardown fixes leave both successful
  replacement sites using plain `kfree()`.

### Phase 7 — Subsystem context

- **7.1 Record:** **IMPORTANT** — NVMe over Fabrics host authentication.
  The affected code handles storage authentication credentials in the
  host driver. The option table exposes these two tokens under
  `CONFIG_NVME_HOST_AUTH`. [Option table](/home/sasha/linux-
  cve/drivers/nvme/host/fabrics.c:704)
- **7.2 Record:** The last 20 local NVMe host commits show active
  maintenance across queue mapping, transport handling, authentication,
  and controller lifetime. Blame establishes the age of these particular
  lines independently of that activity.

### Phase 8 — Impact and risk

- **8.1 Record:** The affected population is hosts with NVMe Fabrics and
  host authentication enabled that submit a connect request repeating a
  host or controller secret option. The checkout’s existing `.config`
  does not enable the Fabrics host driver. [Host
  configuration](/home/sasha/linux-cve/drivers/nvme/host/Kconfig:114)
- **8.2 Record:** The trigger is deterministic. A second parser-accepted
  value for the same option displaces the first. Its operational
  frequency is unknown. The kernel default for the device node is root-
  owned mode `0600`, and the driver supplies no mode override. An
  ordinary unprivileged user therefore lacks write access under the
  default permissions. [Misc-device mode handling](/home/sasha/linux-
  cve/drivers/char/misc.c:169) · [devtmpfs defaults](/home/sasha/linux-
  cve/drivers/base/devtmpfs.c:7)
- **8.3 Record:** **MEDIUM** for the verified consequence. Raw
  authentication material can outlive its intended use in kernel heap
  memory. The code and review establish the missed wipe. They do not
  establish that another user obtained a secret, that authentication
  failed, or that the system crashed.
- **8.4 Record:** The benefit is narrow and concrete, and regression
  risk is very low. Two existing cleanup calls gain explicit erasure
  using the same helper already used for these credentials elsewhere.
  The replacement pointer and all parser outcomes are preserved.

### Phase 9 — Stable decision

- **9.1 Record:** Evidence for backporting includes the verified
  credential lifetime, the existing erasure practice for both fields,
  two maintainer reviews, clean applicability, and focused test results.
  The limiting evidence is the duplicate-option trigger, default device
  permissions, and other temporary copies outside the patch. Production
  frequency, actual disclosure, and hardware runtime behavior remain
  unverified.
- **9.2 Record:** Applying the requested six criteria against the [local
  stable rules](/home/sasha/linux-cve/Documentation/process/stable-
  kernel-rules.rst:8):

  | Criterion | Result | Evidence |
  |---|---|---|
  | Obviously correct and tested | PASS | The patched object compiled. A
  focused harness verified both replacement cases, including erasure
  before free. |
  | Fixes a real bug affecting users | PASS | An accepted connect
  request can discard a user-supplied credential without explicitly
  erasing its allocation. |
  | Important issue | PASS | The discarded bytes are authentication key
  material. Limiting their lifetime has a concrete confidentiality
  benefit. |
  | Small and contained | PASS | Two substitutions in one function. |
  | No new feature or API | PASS | Existing parser options, return
  values, and interfaces are preserved. |
  | Applies to this tree | PASS | Both hunks apply directly to v7.3.6. |

- **9.3 Record:** No device-ID, hardware-quirk, device-tree, build, or
  documentation exception applies.
- **9.4 Record:** The confidentiality benefit justifies this small,
  independently applicable backport. The decision rests on the verified
  missed wipe and the scope of the correction.

### Verification

| Phase | Actions and results |
|---|---|
| 1 | Matched the subject to `68099cf27253a8c89d703a282d3d811446d9453b`.
Read the full commit and all trailers with `git show`. |
| 2 | Compared the upstream diff and numstat with the local switch
cases. Read `match_strdup()`, `kfree()`, `slab_want_init_on_free()`, and
`kfree_sensitive()` to verify allocation ownership and erasure
semantics. |
| 3 | Ran line-limited blame, inspected the introducing and adjacent
commits, checked ancestry, and searched file-, author-, and function-
scoped history. Compared the companion patch’s changed file and checked
`MAINTAINERS`. |
| 4 | Ran `b4 dig -c` and its `-a`, `-w`, and `-m` variants. Read the
downloaded cover letter, both patches, reviews, and maintainer reply.
Direct web opens failed, but `b4` retrieved the thread. Stable archive
searches returned an exact-subject miss and a related teardown match;
broader searches were partly blocked by HTTP 403. |
| 5 | Semcode was unavailable. Used `git grep` and direct source reads
to verify callers, option allocation, token handling, authentication-key
use, final cleanup, sysfs siblings, and both connect-string buffers. |
| 6 | Checked the tag, Makefile, and generated release. Verified the
target file matched `HEAD`. Dry-applied the patch, then applied it to a
scratch copy and compiled `fabrics.o` for x86-64. Confirmed both
authentication option strings were in the object. |
| 7 | Read host Kconfig, Kbuild, maintainer entries, and the last 20
local commits under `drivers/nvme/host`. |
| 8 | Traced misc-device permissions to devtmpfs defaults. Ran the
extracted patched cases with the local `kfree_sensitive()`
implementation and allocator stubs. First assignment, replacement,
invalid input, and allocation failure passed for both options. The
harness checked the old allocation was zero before release and the
replacement remained intact. No booted-kernel or hardware test was
performed. |
| 9 | Read the checkout’s stable rules and confirmed upstream ancestry.
`checkpatch.pl` reported zero errors and one metadata warning because
the author and sign-off email addresses differ. |

**YES**

 drivers/nvme/host/fabrics.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/nvme/host/fabrics.c b/drivers/nvme/host/fabrics.c
index 3d7ad86c1955f..9d611f922ecb0 100644
--- a/drivers/nvme/host/fabrics.c
+++ b/drivers/nvme/host/fabrics.c
@@ -1032,7 +1032,7 @@ static int nvmf_parse_options(struct nvmf_ctrl_options *opts,
 				ret = -EINVAL;
 				goto out;
 			}
-			kfree(opts->dhchap_secret);
+			kfree_sensitive(opts->dhchap_secret);
 			opts->dhchap_secret = p;
 			break;
 		case NVMF_OPT_DHCHAP_CTRL_SECRET:
@@ -1047,7 +1047,7 @@ static int nvmf_parse_options(struct nvmf_ctrl_options *opts,
 				ret = -EINVAL;
 				goto out;
 			}
-			kfree(opts->dhchap_ctrl_secret);
+			kfree_sensitive(opts->dhchap_ctrl_secret);
 			opts->dhchap_ctrl_secret = p;
 			break;
 		case NVMF_OPT_TLS:
-- 
2.53.0

