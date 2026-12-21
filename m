Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797873544;
	b=qSj4uK8EYpinT739GHt23Oxb/gJcg536gfEdQmsuwrGnaCnUuta4jquxUS4CmzSLCyOH
	 UmrCMxh5QxY6HftK/J5N4I7wG65sYj0a3O8boSM+cKYMlGIqB75jS6fvsU+U38rxdoGkI
	 QNIbZ2yTgjXrAxJNPlfZ/US+SAUrBAbwZD231OsglSjrkarwA/zegeUUHCSD44Br81POe
	 jbA0XCJekDIE6CN245YDWJP/LplRwEi3pDoJe2/jZfrriUkQMQBsVTAK4P5nIlJFbq8UY
	 7VaXymZMtQPc729ze8X4Ohcb3xDfqW3C+MN32wJgCAizmQ0NmZaDbfpw2jsW0pqiHJw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797873544;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=sY6MzaHnrV/5dJ92tTSTHnu3HrDuLpbpaBFYOUgVUeo=;
	b=dcGHVNdocDVa2usmmrzH8Ovv4kCQAJCXCba7VmuPWxYW5qtX7Cy9zNG3xzmDs/hh16Me
	 DY7sy/gXgL9cJ6IMk40yXimYHE2IlNsB9exwmeN1QaDPSQA4jJaitWrYKLecpUEr2ALIE
	 TveAPegrDZuSL15Z4zODxgXxKvaWC1R1X/PJqyPQSiR/GbpIc6qZHpblRdrz1G347tc0u
	 Ckc2uo1Q6Io47AaG1hrxPn8c+6pwVWsvA/+icCGeaXZ8T26ZmZt2CF6i7DnUwh2cAArou
	 bGRbLIWeE2t9WoPvFyXNmhjmlz6NT1hb2AHDdwfceGhcOhCPED0eIxTOreXvPlAFXzw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PcVf4zZY;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DAB0C606C88B;
	Mon, 21 Dec 2026 17:19:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PcVf4zZY
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 96B9D1F000DA;
	Mon, 21 Dec 2026 17:19:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797873544;
	bh=sY6MzaHnrV/5dJ92tTSTHnu3HrDuLpbpaBFYOUgVUeo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=PcVf4zZYQu4DZvXPKw53Jpuq0Aro35MNjEA/JaMgFx89/z6IGze3X9/jgBuw9pOUM
	 KVgu2ydS9kOUifbr6D/mk6WDKSY5b3lAbLVqDBU4ZL0CfvW5odGT5cnsIceRjO8/Z8
	 aHvxnTWGhbyTT0DzrTPAtxMOc3LDaT70IfJjnXP1QLAzP17+4p9wdmXK3TL4GWbaGH
	 lmu8lOPNuaGX18F4Ob6WRP+GBVQNFrfms4Fq5heMWL9200sWrtPvEc6LkEYFC4UnCD
	 Ma2z2WA2FqMk+49k9pNeypRRjD7dzQXZGc8QHiidf097YLeuCQRMlp9DFnqL7Tirum
	 8eWJTRmzQi2+Q==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Longjun Tang <tanglongjun@kylinos.cn>,
	"Michael S. Tsirkin" <mst@redhat.com>,
	Sasha Levin <sashal@kernel.org>,
	jasowang@redhat.com,
	linux-kernel@vger.kernel.org,
	virtualization@lists.linux-foundation.org
Subject: [PATCH AUTOSEL 7.3-6.1] tools/virtio: add missing device-id/virtio.h wrapper header
Date: Mon, 21 Dec 2026 11:51:42 -0500
Message-ID: <20261221171316.1184659-187-sashal@kernel.org>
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

From: Longjun Tang <tanglongjun@kylinos.cn>

[ Upstream commit c69023b5e16e5ffe9368603dca76d85bd544ee57 ]

Since commit ecca1d63c1ea ("Replace <linux/mod_devicetable.h> by more
specific <linux/device-id/*.h> (headers)"), includes
<linux/device-id/virtio.h> instead of the old <linux/mod_devicetable.h>.
However, tools/virtio/ only had a wrapper for the old mod_devicetable.h,
causing the build to fail with:

    ./../../include/linux/virtio.h:10:10: fatal error: linux/device-id/virtio.h: No such file or directory

Add the missing wrapper header that redirects to
../../include/linux/device-id/virtio.h

Signed-off-by: Longjun Tang <tanglongjun@kylinos.cn>
Message-ID: <20260909092000.107827-1-lange_tang@163.com>
Signed-off-by: Michael S. Tsirkin <mst@redhat.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

Backport `c69023b5e16e` to the checked-out **v7.3.6** tree. I reproduced
the reported compiler error on unmodified sources. With only the
candidate applied, a forced rebuild compiled and linked `virtio_test`,
`vringh_test`, and `vhost_net_test`.

### Phase 1 — Commit message

| Step | Record: |
|---|---|
| 1.1 | Subsystem `tools/virtio`. Action `add`. The patch supplies a
missing device-ID header for the virtio tools build. |
| 1.2 | The complete trailers are `Signed-off-by: Longjun Tang
<tanglongjun@kylinos.cn>`, `Message-ID:
<20260909092000.107827-1-lange_tang@163.com>`, and `Signed-off-by:
Michael S. Tsirkin <mst@redhat.com>`. |
| 1.3 | The body identifies `ecca1d63c1ea` as the change that switched
`include/linux/virtio.h` to `<linux/device-id/virtio.h>`. The tools
include path lacked that header, so compilation stopped at line 10. The
message names no affected release. |
| 1.4 | The build fix is explicit. The subject says “add,” and the body
gives the fatal compiler diagnostic that the addition resolves. |

### Phase 2 — Diff

| Step | Record: |
|---|---|
| 2.1 | One new file, `tools/virtio/linux/device-id/virtio.h`, with two
additions and zero deletions. No functions change. |
| 2.2 | The sole hunk adds an SPDX line and `#include
<../../include/linux/device-id/virtio.h>`. Previously, preprocessing
stopped at the missing include. With the wrapper, the compiler reaches
the existing kernel header. |
| 2.3 | This is a build-time header lookup regression. The old tools
header supplied `struct virtio_device_id` under the former include name.
The candidate forwards the new name to the canonical definition. |
| 2.4 | The forwarding form matches the existing virtio wrapper. It
avoids duplicating the device-ID definition, changes no build flags, and
passed the before-and-after build check. [Existing
wrapper](/home/sasha/linux-cve/tools/virtio/linux/virtio.h:1) |

### Phase 3 — Git history

| Step | Record: |
|---|---|
| 3.1 | Blame attributes the failing include to `ecca1d63c1ea`. Ancestry
checks place its first mainline release candidate at `v7.2-rc2`. It is
an ancestor of the local HEAD. |
| 3.2 | There is no formal `Fixes:` trailer. I followed the SHA in the
body and verified the one-line change from `<linux/mod_devicetable.h>`
to `<linux/device-id/virtio.h>`. The intervening local history supplies
no replacement wrapper. |
| 3.3 | `ad428f5811bd` split the device-ID headers. `74a21a2db6ae`
supplied the tools compatibility definition under the old name. Both
changes are present locally. |
| 3.4 | The scoped upstream author search found this candidate as
Longjun Tang’s only commit in `tools/virtio` and `drivers/virtio`. He
also submitted earlier virtio tooling work on-list. Michael S. Tsirkin,
the committer, is a listed virtio maintainer. [Maintainer
entry](/home/sasha/linux-cve/MAINTAINERS:28889) |
| 3.5 | The destination header and existing tools include path are
sufficient. Applying the candidate alone restored the build. |

### Phase 4 — Mailing-list evidence

| Step | Record: |
|---|---|
| 4.1 | `b4 dig` matched the submitted patch by patch ID. It found one
revision, v1. The archived thread contained the submission and a Sashiko
automated review reporting no issues. Neither message raised an
objection or requested stable inclusion. [Submission](https://lore.kerne
l.org/all/20260909092000.107827-1-lange_tang@163.com/) · [Review](https:
//lore.kernel.org/all/20260909092612.6184F1F00A3A@smtp.kernel.org/) |
| 4.2 | `b4 dig -w` identified maintainers Michael S. Tsirkin, Eugenio
Pérez, and Jason Wang, reviewer Xuan Zhuo, and
`virtualization@lists.linux.dev` among the recipients. The commit
records Tsirkin’s sign-off. |
| 4.3 | Yufeng Wang independently reported the same fatal error while
building `vhost_net_test`. That gives two named accounts of the build
failure, including Tang’s submission. The wider affected population is
unverified. [Wang’s report and patch](https://lore.kernel.org/all/202608
04080125.79403-2-r4o5m6e8o@163.com/) |
| 4.4 | Tang submitted a standalone patch. Wang’s earlier three-patch
series used the same forwarding include as its first patch. The
successful local build establishes that the other two patches are
unnecessary for this fix. [Earlier series](https://lore.kernel.org/all/2
0260804080125.79403-1-r4o5m6e8o@163.com/) |
| 4.5 | I could not verify a separate stable-list discussion. The direct
archive search returned HTTP 403, and the list-filtered query returned
HTTP 404. This uncertainty does not affect the build evidence. |

### Phase 5 — Code semantics

| Step | Record: |
|---|---|
| 5.1 | No functions are modified or added. The affected operation is C
preprocessing. |
| 5.2 | `virtio_test.c`, `vringh_test.c`, and the shared `virtio_ring.c`
include `<linux/virtio.h>`. All three test executable targets depend on
`virtio_ring.o`. [Tools Makefile](/home/sasha/linux-
cve/tools/virtio/Makefile:3) |
| 5.3 | The new wrapper includes the kernel header that defines `struct
virtio_device_id` and `VIRTIO_DEV_ANY_ID`. It makes no function calls.
[Device-ID header](/home/sasha/linux-cve/include/linux/device-
id/virtio.h:9) |
| 5.4 | The compiler trace from `virtio_test.c` passed through the vhost
and virtio headers, reached the existing tools wrapper, then stopped at
the device-ID include. An ordinary userspace build exercised the path.
[Failing include](/home/sasha/linux-cve/include/linux/virtio.h:10) |
| 5.5 | The closest sibling, `tools/virtio/linux/virtio.h`, already
forwards to the kernel tree using the same `<../../include/...>` form. |

### Phase 6 — Local applicability

| Step | Record: |
|---|---|
| 6.1 | `git describe HEAD` returned `v7.3.6` at `1a0388846138`. The
tree contains the requesting include and its canonical target. The tools
wrapper is absent. |
| 6.2 | `git apply --check` passed on the checkout. The exact upstream
patch applied to the isolated build copy without adjustment. |
| 6.3 | The path-limited history showed no equivalent local fix. The
unmodified build confirmed the failure is still present. |

### Phase 7 — Subsystem

| Step | Record: |
|---|---|
| 7.1 | **PERIPHERAL** in impact. The changed file belongs to the virtio
userspace test tools, within the maintained VIRTIO CORE entry. |
| 7.2 | The last 20 local `tools/virtio` commits include build repairs,
compatibility stubs, and test-program changes. The relevant recent work
includes the old device-table compatibility header. |

### Phase 8 — Impact and risk

| Step | Record: |
|---|---|
| 8.1 | Affected users are developers and builders compiling the virtio
test programs from this tree. |
| 8.2 | A clean `make -C tools/virtio test` triggers the failure on the
tested setup. The build ran as UID 1000 and required no device access. |
| 8.3 | **MEDIUM** severity. Compilation stops, preventing the test
executables from being built. The observed failure occurs before
execution. |
| 8.4 | The benefit is concrete for tool users. Regression risk is very
low because the only functional line forwards to an existing header, and
all three affected targets built with it. |

### Phase 9 — Synthesis and stable rules

| Step | Record: |
|---|---|
| 9.1 | Evidence for inclusion is the reproduced regression, independent
report, clean application, and successful rebuild. The limiting factor
is the narrow user population. Wider prevalence and separate stable-list
discussion remain unverified. |
| 9.2 | All six requested criteria pass, as detailed below. |
| 9.3 | **Build fix.** The local stable rules explicitly recognize build
errors. The `test` target has no `CONFIG_BROKEN` condition. [Stable
rules](/home/sasha/linux-cve/Documentation/process/stable-kernel-
rules.rst:15) |
| 9.4 | The candidate restores the affected tools on this checkout
without prerequisite patches or backport adjustments. |

| Stable criterion | Result |
|---|---|
| Obviously correct and tested | **PASS** — the exact patch changed a
reproducible compile failure into a successful forced rebuild. |
| Fixes a real user-affecting bug | **PASS** — two reports and a local
reproduction identify the same missing header. |
| Important issue | **PASS** — a fatal build regression blocks the
virtio test target. |
| Small and contained | **PASS** — one tools header, two added lines. |
| No new features or APIs | **PASS** — the wrapper exposes an existing
definition to the tools compiler. |
| Applies to the local tree | **PASS** — clean apply check and
successful build on v7.3.6 sources. |

### Verification

- **Phase 1.** Read the candidate Git object, full commit message,
  authorship, and trailers. The subject, diagnostic, referenced commit,
  and message ID matched the submission.
- **Phase 2.** Inspected the complete diff and `--numstat`. Confirmed
  one new header, `+2/−0`, and compared its include with the existing
  wrapper.
- **Phase 3.** Blamed the requesting include, old compatibility header,
  and candidate file. Inspected the introducing diff, tested release-tag
  and HEAD ancestry, and searched path-limited file and author
  histories.
- **Phase 4.** Ran `b4 dig` in default, revision, recipient, and mbox
  modes. Read both thread messages and retrieved Wang’s earlier patch
  and cover letter by archive search. Direct web retrieval failed, and a
  separate archive attempt timed out. The successful mbox and search
  reads supplied the cited evidence. Separate stable-list commentary
  remains unverified.
- **Phase 5.** Used `git grep`, header reads, Makefile prerequisites,
  and the compiler’s include trace to verify the consumers, forwarding
  pattern, and failure path.
- **Phase 6.** Checked `git describe HEAD`, the Makefile version,
  relevant tracked files, path history, and `git apply --check`. Initial
  sandbox setup failures were recovered before these checks completed.
- **Phase 7.** Read the local `MAINTAINERS` entry and the last 20
  commits under `tools/virtio`.
- **Phase 8.** Ran the userspace `test` build before and after applying
  the candidate in an isolated copy. Repeated with `-B -j1` and compiler
  caching disabled. The baseline exited 2 at the reported include. The
  patched build exited 0 and linked all three binaries. Verification
  covered compilation and linking only.
- **Phase 9.** Checked the local stable rules and confirmed candidate
  ancestry in upstream mainline. The verdict rests on the reproduced
  failure and repair in the local tree.

**YES**

 tools/virtio/linux/device-id/virtio.h | 2 ++
 1 file changed, 2 insertions(+)
 create mode 100644 tools/virtio/linux/device-id/virtio.h

diff --git a/tools/virtio/linux/device-id/virtio.h b/tools/virtio/linux/device-id/virtio.h
new file mode 100644
index 0000000000000..3c3e8c514c8d4
--- /dev/null
+++ b/tools/virtio/linux/device-id/virtio.h
@@ -0,0 +1,2 @@
+/* SPDX-License-Identifier: GPL-2.0 */
+#include <../../include/linux/device-id/virtio.h>
-- 
2.53.0

