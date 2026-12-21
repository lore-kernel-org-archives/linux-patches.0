Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797874378;
	b=f5W9uDi9NsxDipu1kGTlAdbVymrO9Pg87qVdcs7HndbebU6jzL4UNpg+VAfJrFfdx8SY
	 xlyUVE1oQIPg6oV3ATj+g2uc5KQ8SM4w/5ataAvBa/3HRiO2JiQ8QMvAQL6mlIWMQoxMJ
	 c6Zkm/iLKsDciqvvtODM5UQGv1h40WiZo1h9Cytq7lgJ0pCF79fEbyu4Iorr8JyE55iEG
	 jy/2R4RpmQHDtpuIgJ9tJNBm5iwGMQveGrzWvu61uJ1VGyPCGf7dKLtYHnP2hz3dDtmPs
	 VgMWsLY0GpztRNZMhnri/uUqFCFmIBnBoUILRc3L7cRK1OcTfvO2I1EoVUYf6Ew4bHA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797874378;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=Z3Vvzh82mCucDFciNF1hH++vHsYeoNKYCudsQfZdw5c=;
	b=nwvZgUHdrcKtfO9yXd3B7UEKE20/EJOL7pVhWgIbNuTb9+4Wig/JalJ5A8wIjFC/1t3Q
	 zV6EuoSI3nUVBFCPdl97ZdfEEvp7vr6kPioRwkzlDNfiF4PaYRDGThgTR0MGkyUvykbiu
	 SvLyPhQ1bWxq2AWBPPZHRZPTCfleXC8Yl30ly0c67SJQjtR7Jaz3eyt2jOdUaFn4NGELE
	 1iAh3sKD1BFGRi7gi5ohk7ooCXuR6XoS8gOVS0Zo7DH7DsWfN+VSmq2rTnyFGI3T5xWtE
	 cYuR2N+o8OqyHmBnNQ1YXyMQkd5oMgxz4lHK8BaAwRDu6wNB1CKAXkSvGOQDnd1wHSg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mtFFzTIz;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 37079606E131;
	Mon, 21 Dec 2026 17:32:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mtFFzTIz
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 53B851F000DA;
	Mon, 21 Dec 2026 17:32:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797874378;
	bh=Z3Vvzh82mCucDFciNF1hH++vHsYeoNKYCudsQfZdw5c=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=mtFFzTIz8Z6ln2MAIaEEJlpVHo5OSihm9+dyoahzAGp7DM22x960irIqwC9kKj6TU
	 LtH6ZOeE1WLoMQNF+0oaLFMddk/2mnaj7NOVJti0tddKs3yeZbRZJyADNP1cnPkAo4
	 7z719OO5PvoB63er5NH7CltKCGYvcgvNOJrP6k7v7zOuGswdTZxTyUFDJPuuseT15e
	 TnPCHrKIpm7jipv2+YUZwCWos2FlRzauDmEY+/6Jvu4/uuOKPjXo0K7kflP9YGvWic
	 HGXC9hRhPVfYqBivZafWpE5HX2o/rK/cnPlIFo8nDGTeR3ychevye3XnIl3bZtnO+B
	 pCc9j8stvCklw==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: John Hubbard <jhubbard@nvidia.com>,
	Timur Tabi <ttabi@nvidia.com>,
	Zhi Wang <zhiw@nvidia.com>,
	Alexandre Courbot <acourbot@nvidia.com>,
	Sasha Levin <sashal@kernel.org>,
	airlied@gmail.com,
	daniel@ffwll.ch,
	maarten.lankhorst@linux.intel.com,
	mripard@kernel.org,
	tzimmermann@suse.de,
	corbet@lwn.net,
	dri-devel@lists.freedesktop.org,
	linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3] gpu: nova-core: set MCTP transport header version to 1
Date: Mon, 21 Dec 2026 11:59:04 -0500
Message-ID: <20261221171316.1184659-629-sashal@kernel.org>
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

From: John Hubbard <jhubbard@nvidia.com>

[ Upstream commit 6f0bdccfff6c84bd33f0385517c6f1f331a5ea04 ]

FSP, the GPU's Foundation Security Processor, receives the driver's
messages as packets of MCTP, the Management Component Transport
Protocol. It requires header version 1 in bits 3:0 of the MCTP transport
header.

Nova-core left those bits at zero, so every Chain of Trust request and
every Product Reconfiguration Control request that it sent carried an
invalid transport header.

Declare the version field and set it. Declare the destination endpoint
ID field as well. The driver leaves that field at zero.

Assisted-by: LLM
Signed-off-by: John Hubbard <jhubbard@nvidia.com>
Reviewed-by: Timur Tabi <ttabi@nvidia.com>
Reviewed-by: Zhi Wang <zhiw@nvidia.com>
Link: https://patch.msgid.link/20260918010719.1176945-3-jhubbard@nvidia.com
[acourbot: explicitly set deid field]
Signed-off-by: Alexandre Courbot <acourbot@nvidia.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

**Backport `6f0bdccfff6c` to the checked-out v7.3.6 tree.** Nova-core
sends `0xc0000000` as the MCTP transport header on its Chain of Trust
and Product Reconfiguration Control requests. The required value is
`0xc0000001`. Both request paths are live in this checkout, and the
patch applies cleanly. The malformed packet is verified. How often
deployed firmware rejects it is unknown. [Local header
constructor](/home/sasha/linux-cve/drivers/gpu/nova-core/mctp.rs:50) ·
[DMTF MCTP Base Specification](https://www.dmtf.org/sites/default/files/
standards/documents/DSP0236_1.3.pdf)

### Phase 1 — Commit message

- **1.1 Record:** Subsystem `gpu: nova-core`. Action `set`. The subject
  specifies the required MCTP transport-header version.
- **1.2 Record:** The complete trailers are `Assisted-by: LLM`, `Signed-
  off-by: John Hubbard <jhubbard@nvidia.com>`, `Reviewed-by: Timur Tabi
  <ttabi@nvidia.com>`, `Reviewed-by: Zhi Wang <zhiw@nvidia.com>`, the
  `Link` below, and `Signed-off-by: Alexandre Courbot
  <acourbot@nvidia.com>`. Courbot also records that he explicitly set
  `deid`. There are no `Fixes`, `Reported-by`, `Tested-by`, `Acked-by`,
  or stable `Cc` trailers. [Submission link from the commit](https://pat
  ch.msgid.link/20260918010719.1176945-3-jhubbard@nvidia.com)
- **1.3 Record:** The author identifies the failure at the firmware
  interface. The constructor leaves bits 3:0 at zero on every outgoing
  COT and PRC request. The message gives no affected kernel version,
  observed boot failure, error log, or reproducer.
- **1.4 Record:** This is an explicit protocol correctness fix. The
  subject says “set,” and the body identifies both the invalid value and
  the requests carrying it.

### Phase 2 — Diff

- **2.1 Record:** `drivers/gpu/nova-core/mctp.rs` changes by **+14/−2**.
  `Documentation/gpu/nova/core/fsp.rst` changes by **+2/−0**. The only
  hand-written function changed is `MctpHeader::single_packet()`. Total
  scope is **+16/−2** within one driver and its documentation.
- **2.2 Record:** The Rust hunk declares destination endpoint ID at bits
  15:8 and version at bits 3:0. The constructor starts from zero, writes
  version 1 and destination 0, and sets SOM and EOM. The documentation
  hunk adds those two fields to the packet layout. [Local layout
  documentation](/home/sasha/linux-
  cve/Documentation/gpu/nova/core/fsp.rst:99)
- **2.3 Record:** The bug is an omitted wire-format field on the normal
  transmit path. Evaluating the old and new constructors gives an XOR of
  `0x00000001`. Explicitly assigning destination zero contributes no
  change to the transmitted value.
- **2.4 Record:** Regression risk is low. The existing `u32` storage
  accommodates both fields, the local bitfield macro checks constant
  values against field width, and the diff leaves packet size and
  receive validation intact. [Bitfield setter](/home/sasha/linux-
  cve/rust/kernel/bitfield.rs:498)

### Phase 3 — Git history

- **3.1 Record:** `944a0fedca7ed` introduced the constructor with the
  version omitted. `d317e4585fa39` put it on the COT boot path. Both
  first appeared in the v7.2 development cycle. Blame attributes the
  current `Self::zeroed()` expression to `064375c89bd10`, a bitfield
  conversion that preserved the original encoding. The adjacent
  documentation came from `9b81ca3c96d21`.
- **3.2 Record:** There is no `Fixes` target. I checked the original
  constructor, its default implementation, the conversion diff, and
  ancestry directly.
- **3.3 Record:** `56006044df9c6` factored out the common FSP message
  header. `29073113cf004` added the PRC vGPU-mode read. Both are
  ancestors of local `HEAD`. The candidate was posted in a series but
  has standalone value for these existing callers.
- **3.4 Record:** John Hubbard is a regular contributor to this code.
  His local history includes the MCTP types, FSP messaging, and
  Hopper/Blackwell COT boot. The listed Nova-core maintainers are Danilo
  Krummrich and Alexandre Courbot. [MAINTAINERS](/home/sasha/linux-
  cve/MAINTAINERS:8373)
- **3.5 Record:** The candidate needs the local bitfield macro and
  existing constructor. Both are present. The neighboring NVDM
  constructor already uses a generated `with_const_*` setter. No
  additional commit is needed. [NVDM constructor](/home/sasha/linux-
  cve/drivers/gpu/nova-core/mctp.rs:75)

### Phase 4 — Mailing list and external evidence

- **4.1 Record:** The patch progressed from v1 **03/27**, through v2
  **04/31**, to v3 **02/33**. Zhi Wang requested the documentation
  update in v1. Courbot requested the explicit destination-zero
  assignment in v3 and incorporated it. V3 was the latest revision
  found. The patch-specific replies contain neither a NAK nor a stable
  nomination. [v1
  review](https://lore.kernel.org/all/20260820123819.20bc6289@inno-
  dell/) · [v2 submission](https://lore.kernel.org/all/20260822015448.23
  8214-5-jhubbard@nvidia.com/) · [v3 maintainer reply](https://lore.kern
  el.org/all/DLLVM3MU2HNN.1XWJYDUX8954I@nvidia.com/)
- **4.2 Record:** `b4 dig -w` and the original mail headers confirm that
  both listed maintainers received the patch, along with the `nova-gpu`
  and `linux-kernel` lists. Tabi and Wang supplied the review trailers.
  [Original submission](https://lore.kernel.org/all/20260918010719.11769
  45-3-jhubbard@nvidia.com/)
- **4.3 Record:** The commit link leads to the submission. I found no
  separate incident report or affected-user count. Hubbard reported
  series testing on Turing, Ampere, and Blackwell, including an RTX PRO
  6000 Blackwell. Blackwell exercises the relevant FSP boot
  architecture. The report gives no isolated before-and-after test of
  this patch. [Author’s test report](https://lore.kernel.org/all/2026091
  8010719.1176945-1-jhubbard@nvidia.com/)
- **4.4 Record:** The series moves Nova-core to the r000 firmware ABI at
  patch 27. The author states that the earlier patches still boot r570.
  Patch 2 corrects an existing packet constructor and uses none of the
  later firmware interfaces. [Series cover letter](https://lore.kernel.o
  rg/all/20260918010719.1176945-1-jhubbard@nvidia.com/)
- **4.5 Record:** No stable-specific discussion surfaced in the
  searches. Direct stable-list queries returned HTTP 403 or a server
  error, so the archive-wide result is **unverified**. It carries no
  weight in the decision.

### Phase 5 — Code semantics and reachability

- **5.1 Record:** The modified function is
  `MctpHeader::single_packet()`. `MctpHeader::is_single_packet()` is a
  separate receive-side predicate.
- **5.2 Record:** The constructor has one direct caller,
  `FspMessageHeader::new()`. Both `FspCotMessage::new()` and
  `FspPrcMessage::new()` call it. [Common
  constructor](/home/sasha/linux-cve/drivers/gpu/nova-core/fsp.rs:185) ·
  [COT caller](/home/sasha/linux-cve/drivers/gpu/nova-core/fsp.rs:291) ·
  [PRC caller](/home/sasha/linux-cve/drivers/gpu/nova-core/fsp.rs:328)
- **5.3 Record:** The constructor calls only zero-initialization and
  field setters. Downstream, `send_sync_fsp()` passes the message bytes
  to `falcon.send_msg()`, which writes them to FSP memory and updates
  the queue pointers. No later step supplies the missing version. [FSP
  send path](/home/sasha/linux-cve/drivers/gpu/nova-core/fsp.rs:442) ·
  [Falcon queue writer](/home/sasha/linux-cve/drivers/gpu/nova-
  core/falcon/fsp.rs:135)
- **5.4 Record:** PCI probe calls `Gpu::new()`. For COT, GPU
  initialization calls `Gsp::boot()`, the chipset boot method, then
  `Fsp::boot_fmc()`. For PRC, `VgpuManager::new()` calls
  `detect_state()`, which calls `Fsp::read_vgpu_mode()` on eligible
  hardware. This is device-probe context. I found no direct unprivileged
  syscall caller. [PCI probe](/home/sasha/linux-cve/drivers/gpu/nova-
  core/driver.rs:70) · [GPU initialization](/home/sasha/linux-
  cve/drivers/gpu/nova-core/gpu.rs:369) · [COT boot](/home/sasha/linux-
  cve/drivers/gpu/nova-core/gsp/hal/gh100.rs:175) · [PRC
  detection](/home/sasha/linux-cve/drivers/gpu/nova-core/vgpu.rs:57)
- **5.5 Record:** The generic kernel MCTP transmitter sets version 1.
  Nouveau’s GH100 COT sender also omits the version when constructing
  its header. That is a separate implementation outside this candidate’s
  scope. [Generic MCTP transmitter](/home/sasha/linux-
  cve/net/mctp/route.c:1200) · [Nouveau COT sender](/home/sasha/linux-
  cve/drivers/gpu/drm/nouveau/nvkm/subdev/fsp/gh100.c:214)

### Phase 6 — Local applicability

- **6.1 Record:** `git describe HEAD` reports **v7.3.6** at
  `1a0388846138`. The Makefile agrees. The checked-out constructor still
  sets only SOM and EOM. [Local constructor](/home/sasha/linux-
  cve/drivers/gpu/nova-core/mctp.rs:50)
- **6.2 Record:** Both affected files are byte-identical to the
  candidate parent’s versions. `git apply --check --verbose` succeeded
  for both. Backport difficulty is **clean apply**, with no adjustment.
- **6.3 Record:** Local path history, the constructor, and the send path
  show no equivalent correction. The earlier bitfield conversion and
  shared-header refactor still produce version zero.

### Phase 7 — Subsystem context

- **7.1 Record:** **IMPORTANT** for affected NVIDIA GPUs. This code
  participates in GPU firmware boot. `CONFIG_NOVA_CORE` defaults off,
  requires Rust and little-endian 64-bit PCI, and its Kconfig describes
  the driver as work in progress. [Nova-core Kconfig](/home/sasha/linux-
  cve/drivers/gpu/nova-core/Kconfig:1)
- **7.2 Record:** The subsystem is active. The latest 20 local path-
  history entries include firmware loading, FSP changes, and
  `6eaaa743e3cc8`, which corrected initial RPC ordering during GSP boot.

### Phase 8 — Impact and risk

- **8.1 Record:** COT affects Nova-core on Hopper and Blackwell FSP
  paths. The local PRC query is narrower: vGPU capability is enabled for
  Blackwell GB20x, and detection requires SR-IOV with at least two total
  VFs. [FSP chipset selection](/home/sasha/linux-cve/drivers/gpu/nova-
  core/fsp/hal.rs:29) · [vGPU chipset selection](/home/sasha/linux-
  cve/drivers/gpu/nova-core/vgpu/hal.rs:16)
- **8.2 Record:** Every request that reaches either constructor gets the
  wrong version. There is no timing window. Frequency of firmware
  rejection is unverified.
- **8.3 Record:** **HIGH device-level impact if firmware rejects COT:**
  the boot error propagates through GPU construction and fails probe. A
  PRC read error instead causes a warning and disables vGPU in the
  driver’s detected state. The verified defect is the malformed
  transmission. I found no report establishing a host crash, data loss,
  or security impact. [COT error propagation](/home/sasha/linux-
  cve/drivers/gpu/nova-core/fsp.rs:535) · [PRC error
  handling](/home/sasha/linux-cve/drivers/gpu/nova-core/vgpu.rs:44)
- **8.4 Record:** The benefit is correcting every affected request at
  its shared source. The regression risk is low because exactly one
  transmitted bit changes to its specified value. That trade-off favors
  backporting even without a measured rejection rate.

### Phase 9 — Stable rules and decision

**9.1 Record:** The protocol requirement, incorrect local encoding, live
callers, hardware-tested series, maintainer review, and clean
application support inclusion. The limiting evidence is the driver’s
opt-in status and the absence of a reported failure tied specifically to
version zero. The decision rests on the verified protocol defect.

**9.2 Record:** I applied the six requested criteria against the local
rules. [Stable kernel rules](/home/sasha/linux-
cve/Documentation/process/stable-kernel-rules.rst:7)

| Criterion | Result | Evidence |
|---|---|---|
| Obviously correct and tested | PASS | Specified encoding, one-bit
numerical difference, reviewed patch, author-reported Blackwell series
test |
| Real bug affecting users | PASS | Existing device initialization sends
malformed COT and eligible PRC requests |
| Important issue | PASS | The incorrect field is on the required GPU
firmware boot exchange |
| Small and contained | PASS | +16/−2 across one driver source and its
documentation |
| No new feature or public API | PASS | Corrects serialization in an
existing private constructor |
| Applies to this tree | PASS | Exact preimages and successful `git
apply --check` |

**9.3 Record:** No exception is needed. The documentation accompanies a
runtime protocol fix.

**9.4 Record:** The individual commit is suitable for v7.3.6. It
corrects the existing FSP exchange independently of the wider firmware
series.

### Verification

| Phase | Actions and results |
|---|---|
| 1 | Identified `HEAD` with `git describe`, `rev-parse`, and the
Makefile. Located the upstream candidate by path-limited subject search
and read its full message and trailers. |
| 2 | Inspected the patch, `--numstat`, both original files, and the
setter implementation. A source-based encoding check produced
`0xc0000000 → 0xc0000001`, XOR `1`. |
| 3 | Blamed both changed regions, read the original constructor and
macro conversion, checked release and `HEAD` ancestry, and searched file
and author history. These established introduction, later consumers, and
local prerequisites. |
| 4 | Plain `b4 dig` timed out. The revision lookup succeeded on retry,
and `-w` returned the v3 link and recipients. Read all three Lore thread
mboxes, verified the reviews and cover-letter testing, and checked the
DMTF specification. Direct web and stable-archive lookups had access
errors. Separate indexed searches yielded no stable-specific discussion.
|
| 5 | Semcode was unavailable. `git grep`, `rg`, and direct source reads
traced both request constructors through PCI probe and the firmware
queue. Checked chipset dispatch, receive handling, generic MCTP, and
Nouveau. |
| 6 | Compared both candidate-parent blobs to `HEAD`, checked the
working copies, searched local history for an equivalent fix, and ran
the application and whitespace checks successfully. |
| 7 | Read `MAINTAINERS`, Kconfig, and the latest 20 path-limited driver
history entries to verify ownership, configuration, and activity. |
| 8 | Traced COT error propagation and PRC fallback separately.
**Unverified:** rejection frequency, affected-user count, and a direct
unprivileged trigger. |
| 9 | Read the checkout’s stable rules and confirmed candidate ancestry
in the Torvalds remote. I did not build or hardware-test the patch
locally. The hardware evidence comes from the author’s series report. |

**YES**

 Documentation/gpu/nova/core/fsp.rst |  2 ++
 drivers/gpu/nova-core/mctp.rs       | 16 ++++++++++++++--
 2 files changed, 16 insertions(+), 2 deletions(-)

diff --git a/Documentation/gpu/nova/core/fsp.rst b/Documentation/gpu/nova/core/fsp.rst
index 52d618d22bb89..60c647181da03 100644
--- a/Documentation/gpu/nova/core/fsp.rst
+++ b/Documentation/gpu/nova/core/fsp.rst
@@ -106,6 +106,8 @@ All FSP messages share a common header format consisting of two 32-bit words:
 - Bit 30: EOM (End of Message)
 - Bits 29:28: Packet sequence number
 - Bits 23:16: Source Endpoint ID
+- Bits 15:8: Destination Endpoint ID
+- Bits 3:0: MCTP header version (1)
 
 **NVDM header** (NVIDIA Vendor Defined Message):
 
diff --git a/drivers/gpu/nova-core/mctp.rs b/drivers/gpu/nova-core/mctp.rs
index 90c642c91a724..f62e79f56b05a 100644
--- a/drivers/gpu/nova-core/mctp.rs
+++ b/drivers/gpu/nova-core/mctp.rs
@@ -42,13 +42,25 @@ bitfield! {
         29:28 seq;
         /// Source endpoint ID.
         23:16 seid;
+        /// Destination endpoint ID.
+        15:8 deid;
+        /// MCTP header version.
+        3:0 version;
     }
 }
 
 impl MctpHeader {
-    /// Builds a single-packet MCTP header (`SOM=1`, `EOM=1`, `SEQ=0`, `SEID=0`).
+    /// The MCTP header version that this driver uses.
+    const VERSION: u32 = 1;
+
+    /// Builds the MCTP header of a message that fits in one packet: `SOM` and `EOM` set, the
+    /// version set, and every other field zero.
     pub(crate) fn single_packet() -> Self {
-        Self::zeroed().with_som(true).with_eom(true)
+        Self::zeroed()
+            .with_const_version::<{ Self::VERSION }>()
+            .with_const_deid::<0>()
+            .with_som(true)
+            .with_eom(true)
     }
 
     /// Returns whether this is a complete single-packet message (`SOM=1` and `EOM=1`).
-- 
2.53.0

