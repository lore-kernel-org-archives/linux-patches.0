Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797874785;
	b=qhqTRbrouvvjvXqiMwPZm4E9wI3lVeVa+bIroCiwGWbHLjmm+aE05AadMX/Yo0GisxJZ
	 cBuxFCUyvwV4ANd+Gb96aL18QHNKJeTky8aj8IuxMVTk7rXrA60gOtK0a881Tjn2IAOjy
	 WLpP2wpjv8d1QRSN9+mXdShKXXAYeDI2NCSLjkUscAo9bK2QaQm0dOoz+8lr8eBFbsmFl
	 ZA0NH0+QHDj5IwaYEHAGK3GYeNlmkgg0gwZaM1ydOHhhnRxcpUx5CINZ0anM43PT78CaE
	 w1spqhfn1CMWw6YBwMwDmo4vZ3fa6MtDj1eMD/eULECakL8fnlwEVD+UMvilv7AcFdA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797874785;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=U9FrVMBQJaSFFeehGUf+21Hhzf+KY9S2m4/V9VmwGJE=;
	b=h3NgtgFpyjLwTREjON0H9flaMOic6dGOpoapnArXm9DrjspRTc2jKV2BWMEGW3fJTgjM
	 Z+Y3nVETBaIdNtaUIZ8HJHK8PmmmrS6qvCLYOHRw0XCSVPL0C6DK5NNlt5E3mVPrmDPGD
	 sVoPnJF0XR4pZFCgZIHzWfDmbKy7IRU/NnPXxwRSgOpb4gaZARFLg6ORwMpqL6Fsi8HYM
	 7LYTpSsZQVatBwivLt2krLvG2fE2UBi2jstZWHlPrig7HEEmydI/yIAgt5leWCOmCdgwW
	 iXF+tRMV+Zq7+RszBy1FRYbBvZZDKCCHobefFJU49BcVzPR93DT2WxG2frp/7xQkwFA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZsmlQ5xc;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2844660BAEB8;
	Mon, 21 Dec 2026 17:39:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZsmlQ5xc
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CA4811F000DC;
	Mon, 21 Dec 2026 17:39:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797874785;
	bh=U9FrVMBQJaSFFeehGUf+21Hhzf+KY9S2m4/V9VmwGJE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=ZsmlQ5xcMFqoQOXTdqXuMFaexaqYRn5yS7CoWueRB0VGxxghiBGobi1XrN+aDcbWI
	 aLbV+uUrL5i/cu6B/uF8f0UeM3eB8IgJsm0WH7qeA9IYmOj39i42A7P7viRU9hB0fO
	 ZCjYeTeAdAjy9XTNo759pWBxm7dJ5Nn+hic/XwFfxSWmvbUDylzt4OI0ATSGY7U6uW
	 1qF/eFvlGWjKo4hQPBZoTu7y3EqsE1yJrYkN/Rs5sLycj4cNhJ4A8ZGacwG6mkYu7Y
	 NVySxKzpmeSVwDkJzi/HtUbCSnOu3Yhs8fplOvO3ebPz8WQROEpDqvQQb27cTZDFLU
	 Lv2ofWgTiGITA==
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
Subject: [PATCH AUTOSEL 7.3-6.6] nvme-sysfs: use kfree_sensitive() for DH-HMAC-CHAP secrets
Date: Mon, 21 Dec 2026 12:02:55 -0500
Message-ID: <20261221171316.1184659-860-sashal@kernel.org>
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

[ Upstream commit 7fce38923253c27650835c91201b222214aeb149 ]

dhchap_secret_store() and dhchap_ctrl_secret_store() free the raw
"DHHC-1:..." secret with plain kfree(), leaving it in the freed
slab. As these are the runtime rotation handlers, every secret
change also leaves the previous secret behind. Free them with
kfree_sensitive() instead.

Signed-off-by: Martin George <marting@netapp.com>
Reviewed-by: Hannes Reinecke <hare@kernel.org>
Signed-off-by: Keith Busch <kbusch@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

**Backport `7fce38923253c` to the checked-out v7.3.6 tree
(`1a0388846138`).** The clearest case is a duplicate write. Writing the
currently valid secret creates a second copy, compares it equal, and
frees that copy without explicitly wiping it. Controller teardown
already wipes the same credential. This patch extends that protection to
runtime updates through six substitutions that apply cleanly. I verified
all six branches in an isolated test. I found no report of a user
recovering a credential. [Host handler](/home/sasha/linux-
cve/drivers/nvme/host/sysfs.c:823) · [Controller
handler](/home/sasha/linux-cve/drivers/nvme/host/sysfs.c:880) ·
[Teardown](/home/sasha/linux-cve/drivers/nvme/host/fabrics.c:1302)

### Phase 1 — Commit message

- **1.1 Record:** Subsystem `nvme-sysfs`, action `use`. The stated
  intent is to wipe raw DH-HMAC-CHAP secrets when the host releases them
  during runtime updates.
- **1.2 Record:** The complete trailers are `Signed-off-by: Martin
  George <marting@netapp.com>`, `Reviewed-by: Hannes Reinecke
  <hare@kernel.org>`, and `Signed-off-by: Keith Busch
  <kbusch@kernel.org>`. There is no `Fixes`, `Reported-by`, `Tested-by`,
  `Acked-by`, `Link`, or `Cc` trailer.
- **1.3 Record:** The author describes raw `DHHC-1:...` strings
  remaining in freed slab memory because the handlers call `kfree()`.
  The message gives no affected version, crash trace, or observed
  disclosure.
- **1.4 Record:** The security purpose is explicit. The cover letter
  describes the series as hardening. Authentication can succeed while
  the discarded copy of a credential remains in memory. [Author’s cover
  letter](https://lore-kernel.gnuweeb.org/linux-
  nvme/20261116100244.7824-1-marting%40netapp.com/)

### Phase 2 — Diff

- **2.1 Record:** One file, `drivers/nvme/host/sysfs.c`, with 6
  additions and 6 deletions. Each of `dhchap_secret_store()` and
  `dhchap_ctrl_secret_store()` has three substitutions.
- **2.2 Record:** Both hunks change the same three paths.

  | Path | Buffer released | Effect of the patch |
  |---|---|---|
  | Parsing a changed value fails | Newly allocated input copy | Wipe it
  before returning the parser error |
  | A changed value parses successfully | Previously configured secret |
  Wipe it before installing the replacement |
  | Submitted value equals the current value | Newly allocated duplicate
  of the active secret | Wipe the duplicate and continue to
  reauthentication |

- **2.3 Record:** The defect is sensitive data remaining in released
  memory. Plain `kfree()` provides no unconditional wipe. The local
  `kfree_sensitive()` obtains the allocation size, calls
  `memzero_explicit()`, then calls `kfree()`. [Allocator
  implementation](/home/sasha/linux-cve/mm/slab_common.c:1269)
- **2.4 Record:** The new helper is appropriate for both allocation
  sources. The handlers use `kzalloc()` for incoming copies, and the
  fabrics option parser uses `match_strdup()` for the initial strings.
  The diff preserves the release points, return values, lock operations,
  and work scheduling. The additional cost is clearing one allocation on
  an administrative write. [Option parsing](/home/sasha/linux-
  cve/drivers/nvme/host/fabrics.c:1023) ·
  [`match_strdup()`](/home/sasha/linux-cve/lib/parser.c:360)

### Phase 3 — Git history

- **3.1 Record:** Blame initially identifies `942e21c042e6f`, which
  moved the handlers from `core.c` to `sysfs.c`. Blaming the parent’s
  `core.c` identifies the actual origins. `f50fff73d620c` introduced
  both plain frees of replaced secrets in v6.0. `a836ca33c5b07` and
  `99c2dcc8ffc24` added the host and controller temporary-buffer frees
  while fixing allocation leaks. Both were present by v6.5-rc1. All
  three are ancestors of the target.
- **3.2 Record:** The candidate has no `Fixes:` target. The introducing
  commits above were identified from the code history.
- **3.3 Record:** Relevant local changes include `0beeca72cf21c`, which
  renamed the key parser, and `d13aa384a56ed`, which restricted access
  to the secret attributes. Both leave the six plain frees in place.
- **3.4 Record:** Martin George is a prior NVMe authentication
  contributor. Local examples include `7e091add9c433` and
  `6ff1bd7846680`. `MAINTAINERS` lists reviewer Hannes Reinecke for
  fabrics authentication and signatory Keith Busch for the NVMe driver.
  [Maintainer entries](/home/sasha/linux-cve/MAINTAINERS:19580)
- **3.5 Record:** The candidate uses the existing allocator helper and
  introduces no prerequisite. Its companion, `68099cf27253a`, changes
  only `nvmf_parse_options()` in `fabrics.c`. The sysfs fix applies and
  builds independently.

### Phase 4 — Mailing list

- **4.1 Record:** `b4 dig` matched the submission by exact patch ID and
  found one revision, v1, patch 1/2. Hannes Reinecke reviewed it, and
  Christoph Hellwig also posted a `Reviewed-by` after the commit. The
  nine-message thread contains no NAK or stable nomination. An automated
  reply raised a separate, pre-existing synchronization concern. I did
  not count that as a defect fixed by this patch. [Submission](https://p
  atch.msgid.link/20261116100244.7824-2-marting@netapp.com) · [Hellwig’s
  review](https://lore.kernel.org/linux-
  nvme/20261120172919.GC1055@lst.de/)
- **4.2 Record:** `b4 dig -w` identified `linux-nvme`, Christoph
  Hellwig, Keith Busch, Sagi Grimberg, and Hannes Reinecke among the
  recipients. The NVMe and authentication maintainers were included.
- **4.3 Record:** There was no linked bug report. Searching for the
  handler and the freed-slab description found the submission and its
  review. A disclosure incident and an affected-user count remain
  unverified.
- **4.4 Record:** Patch 2/2 wipes a secret overridden while parsing
  connection options. Patch 1/2 covers writes to an existing controller.
  Each fixes its own release sites. [Companion
  patch](https://lore.kernel.org/linux-
  nvme/20261116100244.7824-3-marting@netapp.com/)
- **4.5 Record:** Stable archive mirrors returned no exact-subject or
  commit-hash match. A broader search found release messages and an
  unrelated authentication rename. I found no stable-specific technical
  objection or nomination.

### Phase 5 — Code semantics

- **5.1 Record:** The two modified functions are the host-secret and
  controller-secret store callbacks. Both have `DEVICE_ATTR_ADMIN_RW`
  registrations.
- **5.2 Record:** Each callback is reached through its corresponding
  controller device attribute. The attribute group includes both entries
  under `CONFIG_NVME_HOST_AUTH`, and its visibility callback hides them
  when the controller has no fabrics options. [Registration and
  visibility](/home/sasha/linux-cve/drivers/nvme/host/sysfs.c:954)
- **5.3 Record:** Both handlers allocate and copy the input, stop
  authentication work, and parse a changed key. On successful
  replacement they update the parsed key under `dhchap_auth_mutex` and
  release the old parsed key with `nvme_auth_free_key()`. Successful and
  duplicate writes queue reauthentication. The candidate changes only
  disposal of the raw strings. [Parsed-key release](/home/sasha/linux-
  cve/drivers/nvme/common/auth.c:216)
- **5.4 Record:** A userspace write reaches `kernfs_fop_write_iter()` →
  `sysfs_kf_write()` → `dev_attr_store()` → the corresponding NVMe
  handler. The attributes have mode `0600`. Ordinary unprivileged users
  lack write access under the default permissions. [kernfs
  write](/home/sasha/linux-cve/fs/kernfs/file.c:304) · [sysfs
  dispatch](/home/sasha/linux-cve/fs/sysfs/file.c:136) · [Device
  dispatch](/home/sasha/linux-cve/drivers/base/core.c:2501) ·
  [Permission macro](/home/sasha/linux-cve/include/linux/device.h:261)
- **5.5 Record:** Local commit `0a1fc2f301529` made
  `nvmf_free_options()` wipe these exact two raw strings at teardown.
  The common authentication code also wipes the parsed key. The runtime
  stores therefore have a direct local precedent.

### Phase 6 — Applicability to this checkout

- **6.1 Record:** `git describe HEAD` returned `v7.3.6`. The pinned
  source has plain frees at lines 848, 851, 859, 905, 908, and 916. The
  stable ABI documentation dates both attributes to v6.0. [Local ABI
  documentation](/home/sasha/linux-cve/Documentation/ABI/stable/sysfs-
  nvme:169)
- **6.2 Record:** `git apply --check` passed against the checkout. The
  patch also applied to an isolated copy of the exact target source. An
  x86-64 Kbuild compilation with the authentication code enabled
  succeeded, and the resulting object had three `kfree_sensitive()` call
  sites per handler. No backport edits were needed.
- **6.3 Record:** The tree contains related fixes for attribute
  permissions and teardown. Direct inspection confirms that all six
  runtime release sites still need the change.

### Phase 7 — Subsystem

- **7.1 Record:** **IMPORTANT** — NVMe-over-Fabrics host authentication.
  The affected operations administer credentials for a fabrics
  controller. They are outside the block I/O submission path.
- **7.2 Record:** The path-limited 20-commit host history shows active
  maintenance, including TCP, RDMA, PCI, and fabrics fixes dated
  November 2026. Blame establishes the age of this defect independently
  of that recent activity.

### Phase 8 — Impact and risk

- **8.1 Record:** Affected users operate fabrics controllers with
  `CONFIG_NVME_HOST_AUTH` and an existing host or controller secret. The
  controller secret serves bidirectional authentication. [Documented
  scope](/home/sasha/linux-cve/Documentation/ABI/stable/sysfs-nvme:175)
- **8.2 Record:** A privileged write reaching replacement, duplicate
  handling, or parse failure releases a raw string. No race is required.
  The frequency depends on credential administration. The early checks
  for an absent secret, short input, or wrong prefix return before
  allocating the copy.
- **8.3 Record:** **MEDIUM** confidentiality impact. The missing wipe is
  verified, and duplicate writes discard a copy of a still-valid
  credential. Actual recovery would require a separate means of
  accessing residual memory. I found no demonstrated disclosure,
  authentication bypass, or crash attributable to these frees.
- **8.4 Record:** **Meaningful benefit, low regression risk.** Six
  substitutions shorten the lifetime of authentication material in
  driver-owned memory. The helper is already used for the same strings,
  and the added clearing runs on sysfs writes. The protection is scoped
  to those driver-owned allocations.

### Phase 9 — Synthesis

- **9.1 Record:** Evidence for backporting includes the six reachable
  release sites, the active-secret duplicate case, the teardown
  precedent, maintainer review, clean applicability, successful
  compilation, and six passing branch checks. The limits are the
  administrative scope, the absence of a reported disclosure, and the
  lack of a live-controller rotation test. The verified credential-
  lifetime defect and low implementation risk support inclusion.
- **9.2 Record:** Assessment against the requested stable criteria
  follows. [Local stable rules](/home/sasha/linux-
  cve/Documentation/process/stable-kernel-rules.rst:8)

  | Criterion | Result | Evidence |
  |---|---|---|
  | Obviously correct and tested | PASS | Allocator semantics verified,
  patched object compiled, all six isolated branch checks passed |
  | Fixes a real user-affecting bug | PASS | Routine credential
  administration can release an unwiped copy of the active secret |
  | Important issue | PASS | Authentication-key confidentiality, with
  medium assessed severity |
  | Small and contained | PASS | Six substitutions in two functions in
  one file |
  | No new feature or API | PASS | Existing helper at existing release
  points |
  | Applies to this tree | PASS | Exact candidate applied to v7.3.6
  without adjustment |

- **9.3 Record:** No exception category applies. The case rests on
  credential handling.
- **9.4 Record:** The technical merits support backporting this commit
  independently to the checked-out tree.

### Verification

| Phase | Actions and results |
|---|---|
| 1 | Matched the subject in path-limited history. `git show` confirmed
the commit body, three trailers, and blob IDs from the supplied diff. |
| 2 | `git diff-tree`, `--numstat`, and inspection of both complete
callbacks confirmed the two hunks and six substitutions. Read the
allocator implementation, `match_strdup()`, and the option parser to
verify the wipe and allocation types. |
| 3 | Ran line-limited blame in `sysfs.c` and in `core.c` before the
move. Inspected the introducing changes and checked ancestry against the
target and release tags. Path-limited file, function-name, and author
histories established the related commits and contributor history. |
| 4 | Ran `b4 dig -c`, `-a`, `-w`, and `-m`, then read all nine archived
messages. Direct Lore requests encountered access errors, and `b4 -w`
reported transient HTTP 503s before returning recipients. The saved
thread and archive mirrors supplied the review evidence. Exact-subject
and SHA searches on stable mirrors returned no match. |
| 5 | Traced the attribute declarations, group registration, visibility,
mode, and kernfs/sysfs/device dispatch in the pinned revision. Read the
parser, authentication work functions, parsed-key release, and fabrics
teardown. |
| 6 | Rechecked `git describe HEAD`, the Makefile version, and the
target file. Ran `git apply --check`, applied the patch in a temporary
copy, compiled `sysfs.o`, and inspected its symbols and relocations. The
workspace configuration omits host authentication, so the isolated
object build explicitly enabled the affected code. |
| 7–8 | Read `MAINTAINERS`, Kconfig, ABI documentation, allocator zero-
on-free conditions, and the target’s 20-commit NVMe host history. These
establish subsystem scope, access conditions, and why plain `kfree()`
gives no wipe guarantee. |
| 9 | Ran both patched handler bodies through parse failure, successful
replacement, and duplicate input. The isolated harness checked the
buffer selected for release, zeroing before release, retained
credential, return value, and reauthentication scheduling. All six
passed. Kernel services and the transport were stubbed. Live NVMe-oF
operation and real-world credential recovery remain unverified. |

**YES**

 drivers/nvme/host/sysfs.c | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/drivers/nvme/host/sysfs.c b/drivers/nvme/host/sysfs.c
index 86e46f788ff3d..e26ef4d44de2e 100644
--- a/drivers/nvme/host/sysfs.c
+++ b/drivers/nvme/host/sysfs.c
@@ -848,10 +848,10 @@ static ssize_t dhchap_secret_store(struct device *dev,
 
 		ret = nvme_auth_parse_key(dhchap_secret, &key);
 		if (ret) {
-			kfree(dhchap_secret);
+			kfree_sensitive(dhchap_secret);
 			return ret;
 		}
-		kfree(opts->dhchap_secret);
+		kfree_sensitive(opts->dhchap_secret);
 		opts->dhchap_secret = dhchap_secret;
 		host_key = ctrl->host_key;
 		mutex_lock(&ctrl->dhchap_auth_mutex);
@@ -859,7 +859,7 @@ static ssize_t dhchap_secret_store(struct device *dev,
 		mutex_unlock(&ctrl->dhchap_auth_mutex);
 		nvme_auth_free_key(host_key);
 	} else
-		kfree(dhchap_secret);
+		kfree_sensitive(dhchap_secret);
 	/* Start re-authentication */
 	dev_info(ctrl->device, "re-authenticating controller\n");
 	queue_work(nvme_wq, &ctrl->dhchap_auth_work);
@@ -905,10 +905,10 @@ static ssize_t dhchap_ctrl_secret_store(struct device *dev,
 
 		ret = nvme_auth_parse_key(dhchap_secret, &key);
 		if (ret) {
-			kfree(dhchap_secret);
+			kfree_sensitive(dhchap_secret);
 			return ret;
 		}
-		kfree(opts->dhchap_ctrl_secret);
+		kfree_sensitive(opts->dhchap_ctrl_secret);
 		opts->dhchap_ctrl_secret = dhchap_secret;
 		ctrl_key = ctrl->ctrl_key;
 		mutex_lock(&ctrl->dhchap_auth_mutex);
@@ -916,7 +916,7 @@ static ssize_t dhchap_ctrl_secret_store(struct device *dev,
 		mutex_unlock(&ctrl->dhchap_auth_mutex);
 		nvme_auth_free_key(ctrl_key);
 	} else
-		kfree(dhchap_secret);
+		kfree_sensitive(dhchap_secret);
 	/* Start re-authentication */
 	dev_info(ctrl->device, "re-authenticating controller\n");
 	queue_work(nvme_wq, &ctrl->dhchap_auth_work);
-- 
2.53.0

