Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797875090;
	b=KmKfP2LZLHUNHShqDE5TjNY2PrnwWSlvGgLzprl8Ys47XUSENvcT6hgZDTxnoIoUaG8h
	 2sWfAT5Iflbb/ttNLKAfQcarv5h3xIfD5VaV4X5foV4hvLjAlbJAnfs2IT0Fhq/27XXil
	 a2YoVnOFsWccohrUdvsmga7Bh1AncjmOFr8tRGyVrUeROoTzpVU4kIYHuAC9mMyFJcfpu
	 uQirx1b8UHBW0d1x5anjzqaK8+I2+jtH97GinoGXUpIN8ZOodMDayI8qAhAaItbBFaso/
	 WsvN9mgg85bbdO4jsWBNott9uA+yXd16viTghl/9WYYi9zLq+DxFJmjpNvaNioCnuKA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797875090;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=jO44WvIBuoBU6i2BKwimEB9Zbt/M0ocU+4UkhpFuefY=;
	b=lLb6VmuoBze+oJ7a06F7Sz+NgAaa1IcsPGmSQdog70fQM3YHKWjr9LBvmq9kQrY+AiKf
	 nazaMqh/auWpb4EnbVwtpvU63Ar3MNm0RknqJIY1DJ54hjaG/VL4P7OGpgww9GjKIrM6+
	 Tt4oK8L0DwR1ZrE9dnYr8yvAHMz/b12zWZ24Hac5vvD+vNA9uPEyASxrhQ3KCaT07wtT9
	 hjd+P5RAkUsE0TjLZ9LvxYq/QBenHrKOpH19BX627vXmHj+NQoaeMtaQ6W7pmc60cZ7J+
	 gQV0oYVwPYLOvkEi/+KDeBG12CxO4/DsvDB0C85M+UT5xnHOkq6mw9zNvBJ4/4TTPYA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ek+Z+RIL;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CDB366073D33;
	Mon, 21 Dec 2026 17:44:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ek+Z+RIL
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3469A1F000D9;
	Mon, 21 Dec 2026 17:44:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797875090;
	bh=jO44WvIBuoBU6i2BKwimEB9Zbt/M0ocU+4UkhpFuefY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=ek+Z+RILJthrRMVfjsD/ranWAHJVTDxp29lfsF2pDTHjw8GbEsNwTI92phAsyQotz
	 GPtKDtESc6i18e1IaeHKoCeJP1gSHNq8wF+377S9a6Q7YBxrEwdCmZfW1It4EzwCzi
	 +CrKrE+O4MFh4YXH1nE+qhtTQYV660YKjWnMmW2YX1l8iGLi2F25S3vaKvSK1tIwe2
	 eb7/WELjBazOL4vEA1VCqT/n1zkL8YBnU+vw5+DEP04tenNz7Qv794fgXEwAOfGqj/
	 PVOM5VDN65JLd5jzG4e9ejLBqNz1h2UQrxKcGp86PqDAnPdNQXltAlPEJSYECGDIn6
	 YIxtKwhgT9qkQ==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Baochen Qiang <baochen.qiang@oss.qualcomm.com>,
	Rameshkumar Sundaram <rameshkumar.sundaram@oss.qualcomm.com>,
	Jeff Johnson <jeff.johnson@oss.qualcomm.com>,
	Sasha Levin <sashal@kernel.org>,
	kvalo@kernel.org,
	davem@davemloft.net,
	edumazet@google.com,
	kuba@kernel.org,
	pabeni@redhat.com,
	linux-wireless@vger.kernel.org,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3] wifi: ath12k: use per-device max QMI chunk size
Date: Mon, 21 Dec 2026 12:05:51 -0500
Message-ID: <20261221171316.1184659-1036-sashal@kernel.org>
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

From: Baochen Qiang <baochen.qiang@oss.qualcomm.com>

[ Upstream commit 4e286c780d75831a169b0489afd015214838affd ]

When a target memory chunk fails to allocate, ath12k_qmi_alloc_chunk()
compares the requested chunk size against ATH12K_QMI_MAX_CHUNK_SIZE to
decide whether to ask the firmware to retry with smaller chunks
(-EAGAIN) or to give up (-ENOMEM). This threshold is the boundary that
tells a first (big) request apart from a retry (small) request, so it
has to match the size the firmware actually falls back to on retry.

That fallback size is not the same across all firmware, though. On
WCN7850 and QCC2072 the firmware splits the request into 512 KB chunks
on retry, whereas on QCN9274, IPQ5332 and IPQ5424 the firmware retries
with larger 2 MB segments instead of 512 KB. A single hardcoded 2 MB
threshold is therefore wrong for the former, and a hardcoded 512 KB
threshold would be wrong for the latter.

Replace the hardcoded ATH12K_QMI_MAX_CHUNK_SIZE with a per-device
qmi_max_chunk_size parameter: SZ_512K for WCN7850 and QCC2072, SZ_2M for
QCN9274, IPQ5332 and IPQ5424. No functional change for the latter (the
value stays 2 MB); the former now use the correct 512 KB boundary.

Tested-on: WCN7850 hw2.0 PCI WLAN.HMT.1.1.c5-00302-QCAHMTSWPL_V1.0_V2.0_SILICONZ-1.115823.3
Tested-on: QCC2072 hw1.0 PCI WLAN.COL.1.0.c2-00074-QCACOLSWPL_V1_TO_SILICONZ-1

Signed-off-by: Baochen Qiang <baochen.qiang@oss.qualcomm.com>
Reviewed-by: Rameshkumar Sundaram <rameshkumar.sundaram@oss.qualcomm.com>
Link: https://patch.msgid.link/20260730-ath12k-align-qmi-memory-v1-1-0fef98dda614@oss.qualcomm.com
Signed-off-by: Jeff Johnson <jeff.johnson@oss.qualcomm.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

Backport `4e286c780d75` to the checked-out **Linux v7.3.6** tree. On
WCN7850 and QCC2072, a failed 1 MiB allocation illustrates the bug. The
driver returns `-ENOMEM` and exits the firmware callback without sending
a response. Both devices can retry with 512 KiB chunks. The patch lets
the driver send the existing retry response, so firmware bring-up can
continue. It applies cleanly, and both changed C files compiled against
this checkout. [Allocation decision](/home/sasha/linux-
cve/drivers/net/wireless/ath/ath12k/qmi.c:2658) · [Firmware
callback](/home/sasha/linux-
cve/drivers/net/wireless/ath/ath12k/qmi.c:3875)

### Phase 1 — Commit message

| Step | Record: |
|---|---|
| 1.1 | Subsystem `wifi: ath12k`. Verb `use`. The stated intent is to
select the QMI retry threshold for each device. |
| 1.2 | `Tested-on` WCN7850 hw2.0 PCI, firmware
`WLAN.HMT.1.1.c5-00302-QCAHMTSWPL_V1.0_V2.0_SILICONZ-1.115823.3`.
`Tested-on` QCC2072 hw1.0 PCI, firmware
`WLAN.COL.1.0.c2-00074-QCACOLSWPL_V1_TO_SILICONZ-1`. `Signed-off-by`
Baochen Qiang `<baochen.qiang@oss.qualcomm.com>`. `Reviewed-by`
Rameshkumar Sundaram `<rameshkumar.sundaram@oss.qualcomm.com>`. `Signed-
off-by` Jeff Johnson `<jeff.johnson@oss.qualcomm.com>`. The `Link`
points to the [original
submission](https://patch.msgid.link/20260730-ath12k-align-qmi-
memory-v1-1-0fef98dda614@oss.qualcomm.com). No `Fixes`, `Reported-by`,
`Tested-by`, `Acked-by`, or stable `Cc` appears. |
| 1.3 | The author identifies a mismatch between the driver's 2 MiB
cutoff and the 512 KiB retry size of two firmware families. The symptom
is a recoverable allocation failure being treated as terminal. The
message gives firmware builds but no affected kernel version, incident
trace, or failure frequency. |
| 1.4 | This is a correctness fix despite the neutral subject. It
changes whether the host answers a firmware memory request after
allocation fails. |

### Phase 2 — Diff

| Step | Record: |
|---|---|
| 2.1 | `hw.h` +1/−0, `qmi.c` +1/−2, `wifi7/hw.c` +7/−0. Total **+9/−2**
in one driver. `ath12k_qmi_alloc_chunk()` is the only function modified.
|
| 2.2 | The header hunk adds a private `u32` field. Two QMI hunks remove
the global constant and read the field after `dma_alloc_coherent()`
fails. The hardware-table file adds `<linux/sizes.h>` and six
initializers. WCN7850 hw2.0 and QCC2072 hw1.0 get `SZ_512K`. QCN9274
hw1.0 and hw2.0, IPQ5332 hw1.0, and IPQ5424 hw1.0 get `SZ_2M`. |
| 2.3 | The strict `>` comparison makes the affected interval **greater
than 512 KiB through exactly 2 MiB**. On the two affected devices,
failure in that interval now produces `-EAGAIN`. A failed allocation of
exactly 512 KiB still produces `-ENOMEM`, so a failed fallback-size
request cannot keep requesting the same retry through this branch. |
| 2.4 | Every entry in the local hardware table receives an explicit
value. The patch changes one error-path comparison and uses the existing
cleanup and response code. It introduces no locking, allocation, or
userspace API change. [Hardware table](/home/sasha/linux-
cve/drivers/net/wireless/ath/ath12k/wifi7/hw.c:358) |

### Phase 3 — Git history

| Step | Record: |
|---|---|
| 3.1 | `d889913205cf7` introduced both the 2 MiB constant and the
comparison in the original ath12k driver, including WCN7850. The file is
absent at v6.2 and contains the comparison at v6.3. Blame attributes the
current helper to `786f34b5b4a40`, which moved the existing logic.
`12048e2c052b1` later added the QCC2072 hardware parameters. |
| 3.2 | There is no `Fixes` tag to follow. Inspection of `d889913205cf7`
established the origin independently, and ancestry checks confirmed the
driver introduction and both later changes are in local `HEAD`. |
| 3.3 | `78cf6fd165729` established the `-EAGAIN` handling used here.
`26d529b998617` changed the nearby log formatting. The candidate is
patch 1 of 3 and has a standalone effect on this tree. |
| 3.4 | Baochen Qiang co-developed the original driver, authored the
QCC2072 parameter table, and authored `303c017821d88` on the same QMI
memory path. The local maintainer entry names Jeff Johnson, who signed
off on this patch. [MAINTAINERS](/home/sasha/linux-
cve/MAINTAINERS:22297) |
| 3.5 | The local tree contains the allocator, retry translation,
firmware response, and all six hardware entries. Neither later series
commit supplies a prerequisite. |

### Phase 4 — Mailing-list evidence

| Step | Record: |
|---|---|
| 4.1 | `b4 dig` matched the exact patch ID. Its revision search found
v1, posted July 30, 2026. The six-message thread contains Rameshkumar
Sundaram’s series review and Jeff Johnson’s upstream application reply.
It contains no objection, requested change, or stable nomination.
[Review reply](https://lore.kernel.org/ath12k/65b0de31-7bce-4ef7-af43-
7f298d867bc9@oss.qualcomm.com/) · [Maintainer reply](https://lore.kernel
.org/ath12k/179035001448.3875741.8716218454908283754.b4-
ty@oss.qualcomm.com/) |
| 4.2 | `b4 dig -w` identified Baochen Qiang, Jeff Johnson, `linux-
wireless@vger.kernel.org`, and `ath12k@lists.infradead.org`. Both lists
match the local ath12k maintainer entry. |
| 4.3 | The commit links to the submission. I found no independent
incident report for a failed allocation in the changed size interval.
Earlier commit `303c017821d88` does provide WCN7850 logs showing
firmware requesting 524,288-byte segments after the host declined a
large allocation. That corroborates the fallback size. Its reported
resume crash had a separate cause. [Earlier WCN7850 report](https://lore
.kernel.org/ath12k/20240419034034.2842-1-quic_bqiang@quicinc.com/) |
| 4.4 | Patch 2, `a1af8645cf2dc`, clears stale address and size fields
after free. Patch 3, `f7f05c443361e`, aligns target memory to 64 KiB.
The series’ firmware-crash report concerns alignment. Patch 1
independently corrects retry negotiation. [Series cover
letter](https://lore.kernel.org/ath12k/20260730-ath12k-align-qmi-
memory-v1-0-0fef98dda614@oss.qualcomm.com/) |
| 4.5 | The stable archive returned “No results found” for the exact
subject and for a search combining `target_mem_delayed` with the
affected devices. I found no stable-specific technical objection or
nomination in those searches. |

### Phase 5 — Code semantics

| Step | Record: |
|---|---|
| 5.1 | The sole modified function is `ath12k_qmi_alloc_chunk()`. The
other changes are a structure member and constant table data. |
| 5.2 | `ath12k_qmi_alloc_target_mem_chunk()` is its sole direct caller,
with one call site for ordinary supported regions and one for new MLO
global chunks. It holds the hardware-group mutex. The firmware
indication is dispatched from QMI receive work. [Call
sites](/home/sasha/linux-cve/drivers/net/wireless/ath/ath12k/qmi.c:2677)
· [QMI receive worker](/home/sasha/linux-
cve/drivers/soc/qcom/qmi_interface.c:523) |
| 5.3 | The helper reuses matching memory or calls
`dma_alloc_coherent()`. On a retryable failure it sets
`target_mem_delayed`, calls `ath12k_qmi_free_target_mem_chunk()`, and
returns `-EAGAIN`. The caller translates that return to zero so the
callback can post the response event. It propagates `-ENOMEM`. [Return
handling](/home/sasha/linux-
cve/drivers/net/wireless/ath/ath12k/qmi.c:2763) |
| 5.4 | `QMI_WLFW_REQUEST_MEM_IND_V01` invokes
`ath12k_qmi_msg_mem_request_cb()`. On the dynamic-memory path, a
terminal error exits before the event is posted. The retry path posts
`ATH12K_QMI_EVENT_REQUEST_MEM`, and the worker sends a response with
zero memory segments, allowing firmware to request smaller chunks. This
is reachable during firmware bring-up or reload. I found no direct
unprivileged userspace entry point. [Callback](/home/sasha/linux-
cve/drivers/net/wireless/ath/ath12k/qmi.c:3841) · [Response
construction](/home/sasha/linux-
cve/drivers/net/wireless/ath/ath12k/qmi.c:2463) |
| 5.5 | A driver-wide search found one use of the ath12k threshold in
executable code. The sibling ath11k driver also supports delayed memory
requests, using segment count to identify them. [ath11k
allocator](/home/sasha/linux-
cve/drivers/net/wireless/ath/ath11k/qmi.c:1979) |

### Phase 6 — Local applicability

| Step | Record: |
|---|---|
| 6.1 | `HEAD` is exactly **v7.3.6**, `1a0388846138`. The checkout
contains the hardcoded comparison and PCI support for both affected
hardware revisions. [Local comparison](/home/sasha/linux-
cve/drivers/net/wireless/ath/ath12k/qmi.c:2658) · [PCI revision
selection](/home/sasha/linux-
cve/drivers/net/wireless/ath/ath12k/wifi7/pci.c:134) |
| 6.2 | `git apply --check --verbose` passed. Two table hunks applied
with a one-line offset. I then applied the patch to an isolated copy of
the local driver and compiled `qmi.o` and `wifi7/hw.o` against this
checkout. No backport edit was required. |
| 6.3 | The local source still has a single 2 MiB threshold. The path-
limited history and inspection of the error path found no equivalent
fix. |

### Phase 7 — Subsystem

| Step | Record: |
|---|---|
| 7.1 | **IMPORTANT**, hardware-specific wireless networking. The
failure affects availability of the supported Wi-Fi device during
firmware initialization. |
| 7.2 | The driver is actively maintained. The latest 20 local ath12k
history entries include IRQ cleanup, DMA handling, and TX fixes. The
most recent entries are dated November 23, 2026. |

### Phase 8 — Impact and risk

| Step | Record: |
|---|---|
| 8.1 | The affected population is users of `CONFIG_ATH12K` with WCN7850
hw2.0 or QCC2072 hw1.0 using host-allocated QMI memory. Fixed-memory
assignment takes a separate branch. [Kconfig](/home/sasha/linux-
cve/drivers/net/wireless/ath/ath12k/Kconfig:2) · [Memory-path
selection](/home/sasha/linux-
cve/drivers/net/wireless/ath/ath12k/qmi.c:3867) |
| 8.2 | Firmware must request a chunk in the affected interval and
coherent DMA allocation must fail. This is an allocation failure during
a device operation. Its frequency in deployed systems is unverified. |
| 8.3 | **HIGH for device availability.** The verified failure is that
the driver drops the memory request without sending the response needed
for fallback. This can leave Wi-Fi unavailable during bring-up or
reload. I found no evidence attributing a host crash, corruption, or
security failure to this threshold. |
| 8.4 | **High benefit for affected devices, low regression risk.** The
patch restores an existing recovery path. A boundary test of the actual
helper covered all six hardware entries, seven request sizes, and
allocation success and failure. All 84 cases passed on each of the
original and patched versions. DMA and cleanup were stubbed for this
test. |

### Phase 9 — Stable criteria and decision

| Step | Record: |
|---|---|
| 9.1 | **For backporting:** a locally verified dropped response, a
documented firmware fallback, testing reported on both affected devices,
subsystem review, clean application, and successful compilation.
**Limits:** field incidence and on-device testing of a failure
specifically inside the changed interval are unverified. |
| 9.2 | The six criteria are evaluated below against the checked-out
tree and its [stable rules](/home/sasha/linux-
cve/Documentation/process/stable-kernel-rules.rst:9). |
| 9.3 | The applicable exception is a device-specific firmware
workaround for existing hardware. |
| 9.4 | The local driver can recover from this allocation failure once
it uses the correct threshold. The verified device-availability benefit
justifies the small error-path change. |

| Stable criterion | Result | Evidence |
|---|---|---|
| Obviously correct and tested | PASS | Strict boundary verified, both
changed objects compiled, and hardware testing reported on both affected
devices. |
| Fixes a real user-affecting bug | PASS | Local `-ENOMEM` handling
drops the firmware request before sending the fallback response. |
| Important issue | PASS | The affected Wi-Fi device can fail to
complete bring-up or reload. |
| Small and contained | PASS | Three files in one driver, +9/−2, one
executable comparison changed. |
| No new feature or API | PASS | A private hardware parameter selects an
existing recovery path. |
| Applies to this tree | PASS | Exact upstream diff applied to v7.3.6
and the changed objects built. |

### Verification

- **Phase 1.** Matched the supplied subject in path-limited git history
  and read the full message of
  `4e286c780d75831a169b0489afd015214838affd`, including both firmware
  identifiers and every trailer.
- **Phase 2.** Checked `git show --numstat --patch`, all ten hunks, the
  six table entries, and the definitions of `SZ_512K` and `SZ_2M`. The
  diff has 71 changed and context lines with standard three-line
  context.
- **Phase 3.** Used targeted blame, historical source at
  `d889913205cf7`, release-tree inspection, `git merge-base --is-
  ancestor`, and path-limited file and author logs. These distinguished
  the original threshold from the helper refactor and subsequent retry
  handling.
- **Phase 4.** Ran `b4 dig -c` and its `-a`, `-w`, and `-m` modes. Read
  the six-message mailbox and checked both companion commits. Direct
  browser and initial archive requests failed. The b4 mailbox fetch
  succeeded, and subsequent lore searches returned explicit empty stable
  results and 21 unique general-archive messages for the error-string
  search.
- **Phase 5.** Semcode was unavailable. Source searches and function-
  body inspection verified both call sites, QMI worker dispatch, mutex
  context, error translation, event posting, the delayed response, and
  the sibling-driver comparison.
- **Phase 6.** Checked the exact HEAD tag, Makefile version, PCI
  mapping, and local source. Dry-run application and application to a
  temporary driver copy both passed. A targeted Kbuild with
  `CONFIG_ATH12K=m` produced both object files. The checkout’s existing
  `.config` has ath12k disabled, and the tracked driver files stayed
  clean.
- **Phase 7.** Checked the local `MAINTAINERS` entry, Kconfig, and the
  20 most recent path-limited ath12k commits for ownership, scope, and
  activity.
- **Phase 8.** Ran the extracted original and patched helpers with
  stubbed DMA and cleanup. Assertions checked the return code, delayed
  flag, and cleanup call at both thresholds, around their boundaries,
  and at 1 MiB. No local hardware run or field-frequency measurement was
  performed.
- **Phase 9.** Checked the local stable rules, verified upstream
  ancestry, and assessed this candidate independently of the separate
  alignment fix.

**YES**

 drivers/net/wireless/ath/ath12k/hw.h       | 1 +
 drivers/net/wireless/ath/ath12k/qmi.c      | 3 +--
 drivers/net/wireless/ath/ath12k/wifi7/hw.c | 7 +++++++
 3 files changed, 9 insertions(+), 2 deletions(-)

diff --git a/drivers/net/wireless/ath/ath12k/hw.h b/drivers/net/wireless/ath/ath12k/hw.h
index 011bb22e21c7b..98a6634ff1e81 100644
--- a/drivers/net/wireless/ath/ath12k/hw.h
+++ b/drivers/net/wireless/ath/ath12k/hw.h
@@ -166,6 +166,7 @@ struct ath12k_hw_params {
 	u8 max_radios;
 	bool single_pdev_only:1;
 	u32 qmi_service_ins_id;
+	u32 qmi_max_chunk_size;
 	bool internal_sleep_clock:1;
 
 	const struct ath12k_hw_ops *hw_ops;
diff --git a/drivers/net/wireless/ath/ath12k/qmi.c b/drivers/net/wireless/ath/ath12k/qmi.c
index 280e50a1f31d8..ac62f1a9eba1f 100644
--- a/drivers/net/wireless/ath/ath12k/qmi.c
+++ b/drivers/net/wireless/ath/ath12k/qmi.c
@@ -18,7 +18,6 @@
 #define SLEEP_CLOCK_SELECT_INTERNAL_BIT	0x02
 #define HOST_CSTATE_BIT			0x04
 #define PLATFORM_CAP_PCIE_GLOBAL_RESET	0x08
-#define ATH12K_QMI_MAX_CHUNK_SIZE	2097152
 
 static const struct qmi_elem_info wlfw_host_mlo_chip_info_s_v01_ei[] = {
 	{
@@ -2655,7 +2654,7 @@ static int ath12k_qmi_alloc_chunk(struct ath12k_base *ab,
 					   &chunk->paddr,
 					   GFP_KERNEL | __GFP_NOWARN);
 	if (!chunk->v.addr) {
-		if (chunk->size > ATH12K_QMI_MAX_CHUNK_SIZE) {
+		if (chunk->size > ab->hw_params->qmi_max_chunk_size) {
 			ab->qmi.target_mem_delayed = true;
 			ath12k_warn(ab,
 				    "qmi dma allocation failed (%u B type %u), will try later with small size\n",
diff --git a/drivers/net/wireless/ath/ath12k/wifi7/hw.c b/drivers/net/wireless/ath/ath12k/wifi7/hw.c
index a20c218073449..e53f4ccb9ef32 100644
--- a/drivers/net/wireless/ath/ath12k/wifi7/hw.c
+++ b/drivers/net/wireless/ath/ath12k/wifi7/hw.c
@@ -7,6 +7,7 @@
 #include <linux/types.h>
 #include <linux/bitops.h>
 #include <linux/bitfield.h>
+#include <linux/sizes.h>
 
 #include "../debug.h"
 #include "../core.h"
@@ -369,6 +370,7 @@ static const struct ath12k_hw_params ath12k_wifi7_hw_params[] = {
 		.max_radios = 1,
 		.single_pdev_only = false,
 		.qmi_service_ins_id = ATH12K_QMI_WLFW_SERVICE_INS_ID_V01_QCN9274,
+		.qmi_max_chunk_size = SZ_2M,
 		.internal_sleep_clock = false,
 
 		.hw_ops = &qcn9274_ops,
@@ -461,6 +463,7 @@ static const struct ath12k_hw_params ath12k_wifi7_hw_params[] = {
 		.max_radios = 1,
 		.single_pdev_only = true,
 		.qmi_service_ins_id = ATH12K_QMI_WLFW_SERVICE_INS_ID_V01_WCN7850,
+		.qmi_max_chunk_size = SZ_512K,
 		.internal_sleep_clock = true,
 
 		.hw_ops = &wcn7850_ops,
@@ -553,6 +556,7 @@ static const struct ath12k_hw_params ath12k_wifi7_hw_params[] = {
 		.max_radios = 2,
 		.single_pdev_only = false,
 		.qmi_service_ins_id = ATH12K_QMI_WLFW_SERVICE_INS_ID_V01_QCN9274,
+		.qmi_max_chunk_size = SZ_2M,
 		.internal_sleep_clock = false,
 
 		.hw_ops = &qcn9274_ops,
@@ -643,6 +647,7 @@ static const struct ath12k_hw_params ath12k_wifi7_hw_params[] = {
 		.max_radios = 1,
 		.single_pdev_only = false,
 		.qmi_service_ins_id = ATH12K_QMI_WLFW_SERVICE_INS_ID_V01_IPQ5332,
+		.qmi_max_chunk_size = SZ_2M,
 		.internal_sleep_clock = false,
 
 		.hw_ops = &qcn9274_ops,
@@ -729,6 +734,7 @@ static const struct ath12k_hw_params ath12k_wifi7_hw_params[] = {
 		.max_radios = 1,
 		.single_pdev_only = true,
 		.qmi_service_ins_id = ATH12K_QMI_WLFW_SERVICE_INS_ID_V01_WCN7850,
+		.qmi_max_chunk_size = SZ_512K,
 		.internal_sleep_clock = true,
 
 		.hw_ops = &qcc2072_ops,
@@ -822,6 +828,7 @@ static const struct ath12k_hw_params ath12k_wifi7_hw_params[] = {
 		.max_radios = 1,
 		.single_pdev_only = false,
 		.qmi_service_ins_id = ATH12K_QMI_WLFW_SERVICE_INS_ID_V01_IPQ5332,
+		.qmi_max_chunk_size = SZ_2M,
 		.internal_sleep_clock = false,
 
 		.hw_ops = &qcn9274_ops,
-- 
2.53.0

