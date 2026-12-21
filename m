Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797873371;
	b=kbDUDy20k7EK3jGt1yZTdMGVDJ2ZTm8z15cITV6WUEdMJfvXmaiNWl4zNVj8MSHLN6kk
	 pPSiIWfcpvqMJAYIeh3gTP6aHSz04cpf1QDu0qf0+lc+oqEu783rsqnzjrfOHCrBTIVkS
	 S3DMMyH2l1LHo3J2NCvWm8ZEDA14y9X41K7FmpMesCgglEcnMxOpFJWSvZw+w5jDYhmht
	 vVfYPnKkZXplMgCx+SGq/S1cYSZDyzoLO/ccK1JZACyU56uBrnKrKz79Ytoe8ZM8UwrK1
	 bYtKzhS73KytXODKB2c3IZqQiE4cLSvgnZeQrW+/sSwN4ofdVMQZZrU2TAtYooc1g2w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797873371;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:X-stable:
	 X-Patchwork-Hint:X-stable-base:Content-Transfer-Encoding;
	bh=bd32lggLI+U2kdi475r5P/Ewfq9Po71BajfaAIMBpIg=;
	b=AmSpxPRTESHhdLH9pWcqfvRd+/K5+wlyNHQxkDfRrDZ7m473rleZOwlbP1pmJN1Vl0/j
	 lEtYFQxatgErOya5htS40rmtnRDTHCs4TxXpPXWup2KaubZhkklXab7SwsCXvQYkoh409
	 sQibWggCHcsqGjkrdTfQ8v1zaFbXvWCsJSC9kpws5g9ufWZEL+c6BwTmGPh8+KPYeDAsw
	 jp/ufEOomMoYJORax/g0YVxkFS+wCu9dgHdsCVJTZ2oE2GmfwD1htz88b/+tfAYBLOW58
	 +t8kKLTpx4lnYOfJdn/j46Q08scQpzwVsRhRy/rIR3qz7LyJg3aE18NqDfW5a21gXcQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TOfwGsUV;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1F9CD606A6B3;
	Mon, 21 Dec 2026 17:16:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TOfwGsUV
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2F63F1F000DB;
	Mon, 21 Dec 2026 17:16:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797873371;
	bh=bd32lggLI+U2kdi475r5P/Ewfq9Po71BajfaAIMBpIg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=TOfwGsUVz4o5GKfcUI2ca4k01nDFoLEpNoQ1qCi75JH1gM++GlOKhEdbCXEwG9b4t
	 YSV5w1S+R6glXiyE30Z7U4Ju8ecvY1owHVrZNbzfaTDd6PiUFtx7qWO3MgwxZwVxx0
	 0fDFtwP0uw5P+OLGspfXqE55LLurAnVF869SqfBMf98hcXOPHeaYrsIrHJ+tQ/Wppe
	 CIFfCak6xtPbUhAaezh6iWpTVF6McwMdhHEXpFYZ7IZPcsQiUXmyz4CgaiyG+zkLQJ
	 ADe/XzLe3nfEP9lPFbeFRMGCE10nMqB5rVF53ZhnEf2+SY8i9+D1SiUtDXTXt/bz2K
	 zh/n3kfMiPdaQ==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: =?UTF-8?q?Iv=C3=A1n=20Ezequiel=20Rodriguez?= <ivanrwcm25@gmail.com>,
	Jonathan Corbet <corbet@lwn.net>,
	Sasha Levin <sashal@kernel.org>,
	linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3] docs: vduse: align documentation with current uapi and driver
Date: Mon, 21 Dec 2026 11:50:10 -0500
Message-ID: <20261221171316.1184659-95-sashal@kernel.org>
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
Content-Type: text/plain; charset=UTF-8
X-stable: review
X-Patchwork-Hint: Ignore
X-stable-base: Linux 7.3.10
Content-Transfer-Encoding: 8bit

From: Iván Ezequiel Rodriguez <ivanrwcm25@gmail.com>

[ Upstream commit 61b8aea52f539ca5e6a9e20c226c5bdfa53df4b1 ]

Update supported device IDs (block, net, fs), all six read/write message
types, the VDUSE_VQ_INJECT_IRQ ioctl name, and VQ_SETUP group vs asid
usage per include/uapi/linux/vduse.h.

Signed-off-by: Iván Ezequiel Rodriguez <ivanrwcm25@gmail.com>
Signed-off-by: Jonathan Corbet <corbet@lwn.net>
Message-ID: <20260831143125.151360-6-ivanrwcm25@gmail.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

Backport `61b8aea52f53` to the checked-out **Linux v7.3.6** tree. Its
VDUSE guide names an ioctl and a structure member that both fail to
compile against this tree’s UAPI. The replacements compile, the driver
implements all six documented requests, and the patch applies cleanly
without prerequisites or code changes.

### Phase 1 — Commit message

| Step | Record: |
|---|---|
| 1.1 | Subsystem `docs: vduse`. Action verb `align`. The stated intent
is to bring the userspace guide into agreement with the VDUSE UAPI and
driver. |
| 1.2 | The complete trailers are `Signed-off-by: Iván Ezequiel
Rodriguez <ivanrwcm25@gmail.com>`, `Signed-off-by: Jonathan Corbet
<corbet@lwn.net>`, and `Message-ID:
<20260831143125.151360-6-ivanrwcm25@gmail.com>`. There are no reporter,
tester, reviewer, acknowledgment, `Fixes`, `Link`, or stable Cc
trailers. |
| 1.3 | The body identifies four discrepancies: supported device types,
the message list, the interrupt ioctl, and the queue-setup field. It
describes documentation drift and gives no crash, user incident, or
affected version. The series cover letter says the author found the
discrepancies while checking v7.3-rc1. [Cover letter](https://lore.kerne
l.org/all/20260831143125.151360-1-ivanrwcm25@gmail.com/) |
| 1.4 | The neutral verb understates a concrete defect. C code following
either of two explicit instructions in the existing guide fails to
compile. |

### Phase 2 — Diff analysis

| Step | Record: |
|---|---|
| 2.1 | One file, `Documentation/userspace-api/vduse.rst`, with 21
insertions and 12 deletions. No function changes. |
| 2.2 | The five Git hunks (1) expand the supported-device list from
block to block, network, and filesystem, (2) replace the three-message
count with a description of requests delivered by `read(2)`, (3) add
group-ASID, queue-ready, and suspend requests with their conditions, (4)
correct `VDUSE_INJECT_VQ_IRQ` to `VDUSE_VQ_INJECT_IRQ`, and (5) document
`vduse_vq_config.group` for queue setup and the separate request that
assigns an ASID to a group. |
| 2.3 | This is a userspace documentation correctness bug. The old text
gives an undefined ioctl, identifies a nonexistent setup member, and
omits requests a backend can receive. |
| 2.4 | The technical corrections agree with the local header and
driver. Both revisions of the page parsed without Docutils diagnostics.
The remaining concern is the clarity of the device-security paragraph,
which Corbet raised in review. [Review
reply](https://lore.kernel.org/all/87ik4670u4.fsf@trenco.lwn.net/) |

### Phase 3 — Git history

| Step | Record: |
|---|---|
| 3.1 | Blame traces the reversed ioctl name to `7bc7f61897b66`, the
original v5.15 guide. The correct macro already existed then. The block-
only statement became stale when network support landed in v6.10
(`894452180d732`), followed by filesystem support in v6.15
(`fc80842a2799f`). The erroneous `.asid` instruction came from
`7a9dc249e7509` in v7.0. Group-ASID messaging also landed in v7.0, and
queue-ready and suspend messaging landed in v7.3. |
| 3.2 | No `Fixes` trailer to follow. Blame and release-tag ancestry
independently establish the origins above. |
| 3.3 | The local guide has three commits in its history: its
introduction, an underline-warning fix, and the ASID section. The
candidate was submitted as patch 5/7. The other six patches touch
different files. |
| 3.4 | Rodriguez’s path-limited history includes UAPI documentation
corrections for ntsync, futex2, and DMA-BUF heaps. `MAINTAINERS`
identifies Corbet as documentation maintainer and Jason Wang as a
virtio-core maintainer. |
| 3.5 | The implementation commits for group ASIDs (`079212f6877e5`),
queue-ready (`4c318d91cc60a`), and suspend (`b282418bc3661`) are all
ancestors of local `HEAD`. The documentation change stands alone here. |

### Phase 4 — Mailing-list investigation

| Step | Record: |
|---|---|
| 4.1 | `b4 dig` matched patch 5/7 by exact patch ID. Its revision
search found v1 only. Corbet said the revised security paragraph was
harder to understand and asked what “security implications” meant. His
reply raised no objection to the UAPI corrections and made no stable
nomination. [Original patch](https://lore.kernel.org/all/20260831143125.
151360-6-ivanrwcm25@gmail.com/) · [Corbet’s
reply](https://lore.kernel.org/all/87ik4670u4.fsf@trenco.lwn.net/) |
| 4.2 | `b4 dig -w` identified Rodriguez, Corbet, Wang, Bartosz
Golaszewski, Mickaël Salaün, Sumit Semwal, and the linux-doc, linux-
kernel, and linux-gpio lists. Corbet replied directly. The recovered
thread contains no VDUSE review or test endorsement from Wang. |
| 4.3 | There is no linked bug report or `Reported-by` trailer. The
cover letter attributes the finding to a source comparison. The number
of affected users is unknown. |
| 4.4 | The series covers futex2, Landlock, GPIO, DMA-BUF heaps, VDUSE,
and the ioctl registry. The GPIO behavior change is independent of
VDUSE. [Series cover letter](https://lore.kernel.org/all/20260831143125.
151360-1-ivanrwcm25@gmail.com/) |
| 4.5 | No stable-specific discussion appeared in the recovered thread.
A wider stable-list search was inconclusive because direct archive
requests returned HTTP 403 and fallback searches yielded no verifiable
discussion. |

### Phase 5 — Code semantics

| Step | Record: |
|---|---|
| 5.1 | The patch modifies no functions. The relevant implementation is
the VDUSE ioctl handler, vDPA callbacks, and per-device read/write
handlers. |
| 5.2 | The control-device ioctl dispatches `VDUSE_CREATE_DEV` through
`vduse_validate_config()`, which checks the device allowlist. The per-
device file operations dispatch queue setup and interrupt injection to
`vduse_dev_ioctl()`. The vDPA operation tables register the group-ASID
and queue-ready callbacks. The driver selects the suspend-capable table
when `VDUSE_F_SUSPEND` is enabled. [VDUSE driver](/home/sasha/linux-
cve/drivers/vdpa/vdpa_user/vduse_dev.c:2566) |
| 5.3 | `VDUSE_VQ_SETUP` validates and stores `config.group`.
`vduse_set_group_asid()` sends the group and ASID together and updates
the mapping after a successful response. The queue-ready callback tests
`VDUSE_F_QUEUE_READY` before sending its request. [Queue
setup](/home/sasha/linux-cve/drivers/vdpa/vdpa_user/vduse_dev.c:1574) ·
[Group-ASID callback](/home/sasha/linux-
cve/drivers/vdpa/vdpa_user/vduse_dev.c:736) |
| 5.4 | All six request types have driver producers. They use
`vduse_dev_msg_sync()` to queue a request. The backend reads it through
`vduse_dev_read_iter()` and writes a response matched by request ID
through `vduse_dev_write_iter()`. These are userspace-facing operations
on the per-device file. [Request enum](/home/sasha/linux-
cve/include/uapi/linux/vduse.h:335) · [Message
handling](/home/sasha/linux-cve/drivers/vdpa/vdpa_user/vduse_dev.c:258)
|
| 5.5 | A scoped search found the reversed IRQ spelling only in the
guide. The UAPI definition and driver ioctl case agree on
`VDUSE_VQ_INJECT_IRQ`. The nearby `VDUSE_IOTLB_GET_FD2` example
legitimately uses `.asid` on a *different structure*, which explains why
the field distinction matters. [Ioctl definition](/home/sasha/linux-
cve/include/uapi/linux/vduse.h:245) · [IOTLB example](/home/sasha/linux-
cve/Documentation/userspace-api/vduse.rst:258) |

### Phase 6 — Local applicability

| Step | Record: |
|---|---|
| 6.1 | `git describe HEAD` reports `v7.3.6` at `1a0388846138`. The
guide’s blob is `81479d47c8b91`, exactly the candidate’s preimage. All
four discrepancies are present. |
| 6.2 | `git apply --check --verbose` succeeded on the checkout. No
context adjustment or prerequisite backport is needed. |
| 6.3 | The local file history, exact blob match, and direct inspection
confirm that no equivalent correction has reached this guide. |

### Phase 7 — Subsystem context

| Step | Record: |
|---|---|
| 7.1 | **IMPORTANT, subsystem-specific.** This is the userspace API
guide for VDUSE backends. Runtime use of the driver is gated by
`CONFIG_VDPA_USER`. [Kconfig](/home/sasha/linux-
cve/drivers/vdpa/Kconfig:35) |
| 7.2 | The last 20 local VDUSE driver commits include feature
negotiation, queue-ready, suspend, alignment validation, and compat
ioctl changes. The guide’s most recent local update covers ASIDs and
predates the two newest message types. |

### Phase 8 — Impact and risk

| Step | Record: |
|---|---|
| 8.1 | The affected population is developers implementing VDUSE
userspace backends, particularly those using queue groups or negotiating
queue-ready or suspend support. |
| 8.2 | Following either incorrect identifier in C triggers a
deterministic compiler error. This requires no privilege, running VDUSE
device, or timing condition. Receiving the optional messages at runtime
requires the corresponding API version or feature. |
| 8.3 | **LOW kernel severity, concrete userspace build impact.** The
compiler rejected both `VDUSE_INJECT_VQ_IRQ` and `.asid` on `struct
vduse_vq_config`. No kernel crash, corruption, security incident, or
deployed backend failure was established. |
| 8.4 | **Moderate benefit for affected developers, very low backport
risk.** The change supplies usable names and a complete request list for
this checkout. Its only identified drawback is the unclear security
wording. |

### Phase 9 — Synthesis

| Step | Record: |
|---|---|
| 9.1 | **For:** two reproduced compilation errors, three omitted
request types, verified device support, exact preimage, and a clean
apply. **Against:** limited audience, low severity, and Corbet’s wording
concern. **Unresolved:** independent stable-list discussion, field
incidence, and end-to-end backend testing. None is needed to establish
the two identifier errors. |
| 9.2 | **1. Correct and tested — PASS.** UAPI compiler probes, driver
inspection, and RST parsing verified the changes. **2. Real user-facing
bug — PASS.** Two documented instructions fail against the shipped
header. **3. Serious runtime issue — FAIL.** No crash, security failure,
corruption, or deadlock was established. **4. Small and contained —
PASS.** One RST file, +21/−12. **5. No new feature or API — PASS.** All
documented interfaces exist locally. **6. Applies locally — PASS.**
Direct apply check succeeded. |
| 9.3 | The documentation-fix exception applies. The local stable rules
exclude trivial edits without user benefit. Correcting two unusable
programming instructions has a demonstrated benefit. [Local stable
rules](/home/sasha/linux-cve/Documentation/process/stable-kernel-
rules.rst:10) |
| 9.4 | The technical corrections are accurate for v7.3.6 and
independently useful. The wording concern does not undermine the device
IDs, message conditions, ioctl name, or queue-group semantics. |

### Verification

- **Phase 1.** Located the candidate by a path-limited subject search.
  `git show -s` verified the author, committer, body, and complete
  trailers.
- **Phase 2.** `git show --numstat` and the full diff verified the file
  count, line counts, and five hunks. `git diff --check` passed.
  Docutils parsed both Git blobs without diagnostics.
- **Phase 3.** Range-limited `git blame`, path-limited file and author
  logs, historical header inspection, and `git merge-base --is-ancestor`
  against release tags and `HEAD` verified the origins, release
  boundaries, and local prerequisites.
- **Phase 4.** `b4 dig -c`, `-a`, `-w`, and `-m` identified the exact
  patch, revision, recipients, and discussion. I read the recovered
  12-message thread, including Corbet’s patch-specific reply. Direct web
  access failed, mirror requests failed, and the `lei` retries timed out
  or returned no messages. An independent stable-list discussion remains
  **unverified**.
- **Phase 5.** Semcode was unavailable. Scoped `git grep`, `rg`, and
  direct reads verified the six request producers, feature checks,
  callback tables, file operations, group storage, response matching,
  and IRQ dispatch. I also checked the separate management-device class
  table: it advertises block and net, while the actual VDUSE creation
  allowlist accepts block, net, and filesystem.
- **Phase 6.** `git describe HEAD`, the Makefile version, the guide’s
  blob ID, a targeted worktree comparison, file history, and `git apply
  --check --verbose` verified the exact target and clean applicability.
- **Phase 7.** `MAINTAINERS`, VDUSE Kconfig, and path-limited driver and
  guide histories verified ownership, configuration, and subsystem
  activity.
- **Phase 8.** Separate `cc -fsyntax-only` probes against the checkout’s
  header rejected the old macro and old member. A probe using the
  corrected ioctl, `.group`, all six request types, both feature bits,
  and the group-ASID payload passed. No runtime backend or full kernel
  documentation build was run.
- **Phase 9.** Read the checkout’s stable rules and compared them with
  the verified scope, compiler results, review concern, and apply
  result. The initial shell sandbox failed because `/tmp` had exhausted
  its inodes. The repository checks were rerun successfully, and all
  verification commands finished.

**YES**

 Documentation/userspace-api/vduse.rst | 33 +++++++++++++++++----------
 1 file changed, 21 insertions(+), 12 deletions(-)

diff --git a/Documentation/userspace-api/vduse.rst b/Documentation/userspace-api/vduse.rst
index 81479d47c8b91..d316857ca5bde 100644
--- a/Documentation/userspace-api/vduse.rst
+++ b/Documentation/userspace-api/vduse.rst
@@ -11,11 +11,10 @@ to make the device emulation more secure, the emulated vDPA device's
 control path is handled in the kernel and only the data path is
 implemented in the userspace.
 
-Note that only virtio block device is supported by VDUSE framework now,
-which can reduce security risks when the userspace process that implements
-the data path is run by an unprivileged user. The support for other device
-types can be added after the security issue of corresponding device driver
-is clarified or fixed in the future.
+Note that virtio block, network, and filesystem device types are supported
+by the VDUSE framework. Other device types may be added after the security
+implications of the corresponding device driver are clarified or fixed in
+the future.
 
 Create/Destroy VDUSE devices
 ----------------------------
@@ -135,7 +134,8 @@ module as follows:
 		return 0;
 	}
 
-There are now three types of messages introduced by VDUSE framework:
+The following control message types may be delivered via read(2) on
+/dev/vduse/$NAME:
 
 - VDUSE_GET_VQ_STATE: Get the state for virtqueue, userspace should return
   avail index for split virtqueue or the device/driver ring wrap counters and
@@ -151,6 +151,15 @@ There are now three types of messages introduced by VDUSE framework:
   IOVA range, userspace should firstly remove the old mapping, then setup the new
   mapping via the VDUSE_IOTLB_GET_FD ioctl.
 
+- VDUSE_SET_VQ_GROUP_ASID: Notify userspace to change the address space of a
+  virtqueue group (API version 1).
+
+- VDUSE_SET_VQ_READY: Notify userspace that a virtqueue should become ready or
+  not ready (when VDUSE_F_QUEUE_READY is negotiated).
+
+- VDUSE_SUSPEND: Notify userspace that the device is being suspended (when
+  VDUSE_F_SUSPEND is negotiated).
+
 After DRIVER_OK status bit is set via the VDUSE_SET_STATUS message, userspace is
 able to start the dataplane processing as follows:
 
@@ -227,7 +236,7 @@ able to start the dataplane processing as follows:
    described by the descriptors in the descriptor table should be also mapped into
    userspace via the VDUSE_IOTLB_GET_FD ioctl before accessing.
 
-5. Inject an interrupt for specific virtqueue with the VDUSE_INJECT_VQ_IRQ ioctl
+5. Inject an interrupt for specific virtqueue with the VDUSE_VQ_INJECT_IRQ ioctl
    after the used ring is filled.
 
 Enabling ASID (API version 1)
@@ -238,11 +247,11 @@ version 1. Set it up with ioctl(VDUSE_SET_API_VERSION) on `/dev/vduse/control`
 and pass `VDUSE_API_VERSION_1` before creating a new VDUSE instance with
 ioctl(VDUSE_CREATE_DEV).
 
-Afterwards, you can use the member asid of ioctl(VDUSE_VQ_SETUP) argument to
-select the address space of the IOTLB you are querying.  The driver could
-change the address space of any virtqueue group by using the
-VDUSE_SET_VQ_GROUP_ASID VDUSE message type, and the VDUSE instance needs to
-reply with VDUSE_REQ_RESULT_OK if it was possible to change it.
+Afterwards, ioctl(VDUSE_VQ_SETUP) takes a virtqueue group index in
+struct vduse_vq_config::group.  The driver can change the address space
+of any virtqueue group by using the VDUSE_SET_VQ_GROUP_ASID message type,
+and the VDUSE instance needs to reply with VDUSE_REQ_RESULT_OK if it was
+possible to change it.
 
 Similarly, you can use ioctl(VDUSE_IOTLB_GET_FD2) to obtain the file descriptor
 describing an IOVA region of a specific ASID. Example usage:
-- 
2.53.0

