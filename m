Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797873969;
	b=EgVtW4U0C0QTCXwGOg2cUJUggyy18OY5K/Pmxwo42efMtJ3qo4no87gAOfGMS4nH52XR
	 EHA3SCIAx9f/CABsTNbrmTWwmlni/xHiLXSsyZjXtC03fISmugVrlKgZwoGU9IFWSH1t5
	 TSlWTeuGGL2c+mRFKBlkLQ6y/SURPDD2bUT+qAGjhnZ2n0ETrcv+x5wFGNEa2KfekZsp7
	 DYUDNZkyW3ehPVMrzCcKvZDoSnGY9d19gNrMUX2R5ahe9ptAfVgfmnr42XBYgZB81nXue
	 bHInSZlZc7WyXFwos4t3UEwb1dAeZfB1g4cr2G0FTEzI/meNKn3pQD6giwebblBe5fw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797873969;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=+1UXJPlq/IsvYskZUvEY8DOJzlIPK86hB1SYCq/N22w=;
	b=T1FOXrAql4jQecu0G+Nnzp02xd0tkFKLTaYYJRsdkbzOrdJA0M7V72raGaylM8z9UBTr
	 ANTbBw4C8kb1uQl3uen+NQ4uAI9tsauFlLpzVFnQDBWL28VyGjwLIaDTaf+mJFxYgeEYS
	 syleGoTkTLHfWKJMNMUhVnxq+3Dm9pQUjI5WUNwHUKHnLkd9Kl3r3x2bNwBVoniSji6HX
	 a75iIVgySsGvIZ+9ie4bXOgwKz+CdQI+3qGhIbluJQv/qvZ8ricaCHRfM16SWPC1FbPPd
	 +cjURAGJqf/E2Gm6SlY5SWnQtbfDDJKJuUbyytqMKuFXduyLbcu+fjBCJ8O7XM1GwrQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Hs9lgCYT;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3E84260D1477;
	Mon, 21 Dec 2026 17:26:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Hs9lgCYT
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1925E1F000DB;
	Mon, 21 Dec 2026 17:26:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797873969;
	bh=+1UXJPlq/IsvYskZUvEY8DOJzlIPK86hB1SYCq/N22w=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Hs9lgCYTtxJcWYZxUouxoq3hbPwsUeoqHrRvoDdfSAOFnkGEtEvZUO/mW4+7DMvwr
	 HvqAX+VKEsCkL3kzdjm8hO8fS5RQ154RveVt+1QCpt5i98uzIXbCwMebw39C4Sgkd6
	 Gq79P1/jDcEPiWIhZXlqV6ZS0bXu7Z8JdVG9fKF/9/tni1+9fWMmBq6FXiypLTSC9Y
	 JKOPxzVA+7xlUmUF591aGU7JGyPN9kwTyPyeKVRSc/e9ytM4XkgAA85uub0i3jH8cR
	 zDexVdiEmrK+39NF/90fWYhHJGXgRjCo4gFMmGsK5/so0/1SloG+OFwEpAktSmUasZ
	 ZaEqO2yy/+FLg==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Benjamin Drung <benjamin.drung@canonical.com>,
	Matthias Brugger <mbrugger@suse.com>,
	Arend van Spriel <arend.vanspriel@broadcom.com>,
	Johannes Berg <johannes.berg@intel.com>,
	Sasha Levin <sashal@kernel.org>,
	aspriel@gmail.com,
	franky.lin@broadcom.com,
	hante.meuleman@broadcom.com,
	kvalo@kernel.org,
	davem@davemloft.net,
	edumazet@google.com,
	kuba@kernel.org,
	pabeni@redhat.com,
	linux-wireless@vger.kernel.org,
	brcm80211-dev-list.pdl@broadcom.com,
	SHA-cyfmac-dev-list@infineon.com,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.1] wifi: brcmfmac: Add clm_blob firmware for brcmfmac43456-sdio
Date: Mon, 21 Dec 2026 11:55:27 -0500
Message-ID: <20261221171316.1184659-412-sashal@kernel.org>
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

From: Benjamin Drung <benjamin.drung@canonical.com>

[ Upstream commit 37f9b5f2465dbcee24d86c6a53e504469b787cf1 ]

On Ubuntu 26.10 these firmware file are missing inside the initrd when
including the brcmfmac kernel module:

```
/usr/lib/firmware/brcm/brcmfmac43436-sdio.clm_blob.zst
/usr/lib/firmware/brcm/brcmfmac43456-sdio.clm_blob.zst
```

So include the clm_blob firmware file for brcmfmac43456-sdio similar to
the other firmware files.

Signed-off-by: Benjamin Drung <benjamin.drung@canonical.com>
Reviewed-by: Matthias Brugger <mbrugger@suse.com>
Acked-by: Arend van Spriel <arend.vanspriel@broadcom.com>
Link: https://patch.msgid.link/20260923203739.2560527-3-benjamin.drung@canonical.com
Signed-off-by: Johannes Berg <johannes.berg@intel.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

Backport `37f9b5f2465d` to the checked-out **v7.3.6** tree. Its brcmfmac
driver already requests the 43456 SDIO Country Local Matrix (CLM) blob,
but its module metadata omits the filename. I built the driver before
and after the change. With the same compressed firmware files available,
`dracut-install` copied the `.bin.zst` in both tests and copied the
`.clm_blob.zst` only with the patch. The one-line change applies cleanly
on its own.

### Phase 1 — Commit message

| Step | Record: |
|---|---|
| 1.1 Subject | Subsystem `wifi: brcmfmac`. Action `Add`. The claimed
intent is to include the generic 43456 SDIO CLM firmware in the initrd.
|
| 1.2 Tags | `Signed-off-by: Benjamin Drung
<benjamin.drung@canonical.com>` · `Reviewed-by: Matthias Brugger
<mbrugger@suse.com>` · `Acked-by: Arend van Spriel
<arend.vanspriel@broadcom.com>` · `Link:` [original patch](https://patch
.msgid.link/20260923203739.2560527-3-benjamin.drung@canonical.com) ·
`Signed-off-by: Johannes Berg <johannes.berg@intel.com>`. The commit
carries no `Fixes`, `Reported-by`, `Tested-by`, or stable `Cc` trailer.
|
| 1.3 Body | The author observed missing 43436 and 43456 `.clm_blob.zst`
files in an Ubuntu 26.10 initrd containing brcmfmac. This patch
explicitly declares only the 43456 file. The reported symptom is an
incomplete image. The message gives no crash trace or failed boot. |
| 1.4 Hidden fix | “Add” describes a correction to firmware dependency
metadata. The affected hardware, filename selection, and CLM download
path already exist in this checkout. |

### Phase 2 — Diff

| Step | Record: |
|---|---|
| 2.1 Inventory | One file,
`drivers/net/wireless/broadcom/brcm80211/brcmfmac/sdio.c`, with one
insertion and one deletion. The sole hunk replaces a file-scope macro
invocation. It modifies no function. |
| 2.2 Before and after | `BRCMF_FW_DEF` declares the firmware basename
and advertises `.bin`. `BRCMF_FW_CLM_DEF` emits the same basename and
`.bin` entry and adds `firmware=brcm/brcmfmac43456-sdio.clm_blob`. The
change takes effect when tools inspect the built module. |
| 2.3 Mechanism | Firmware discovery during initramfs construction was
incomplete. A packaging tool using the old module metadata could omit an
installed blob that the driver requests during probe. |
| 2.4 Quality | The existing macro expresses the exact missing
dependency. Comparing the two SDIO objects showed one additional
`.modinfo` entry and byte-identical executable `.text`. The intended
behavioral change is that early probe can now receive the packaged blob.
[Macro definitions](/home/sasha/linux-
cve/drivers/net/wireless/broadcom/brcm80211/brcmfmac/firmware.h:32) |

### Phase 3 — Git history

| Step | Record: |
|---|---|
| 3.1 Blame | `git blame` traces the 43456 declaration to
`e3062e05e1cf`, which gave BCM4345 revision 9 the correct firmware
basename. It first appeared in the v5.2 development cycle.
`885f256f61f9` introduced CLM metadata for neighboring chips in the
v5.14 cycle and left 43456 on the binary-only macro. Both commits are
ancestors of local `HEAD`. |
| 3.2 Fixes target | No `Fixes` trailer to follow. Inspection of those
two historical diffs establishes the origin of the declaration and the
later omission. The date when a distribution first shipped this
particular blob is unverified. |
| 3.3 File history | Recent local `sdio.c` changes concern control
reads, reset, and probe cleanup. The related upstream change is
`8a0f175488bd`, patch 1/2 of this series, which adds a board-qualified
CLM filename pattern. |
| 3.4 Author | The path-limited author search found Benjamin Drung’s two
patches in this series. `MAINTAINERS` lists Arend van Spriel as the
brcm80211 maintainer. Matthias Brugger, who reviewed this change,
authored the earlier CLM metadata commit. [Maintainer
entry](/home/sasha/linux-cve/MAINTAINERS:5369) |
| 3.5 Prerequisites | The local tree contains the CLM declaration macro,
chip mapping, and firmware loader. Patch 1/2 is independent. Its
`brcmfmac*-sdio.*.clm_blob` pattern requires a board component and does
not match `brcmfmac43456-sdio.clm_blob`. |

### Phase 4 — Mailing list and bug report

| Step | Record: |
|---|---|
| 4.1 Submission | `b4 dig` matched the commit by patch ID to `[PATCH
2/2]` from September 23, 2026. `b4 dig -a` found v1. The retrieved
thread contains Brugger’s review and van Spriel’s acknowledgement.
Neither requested changes or raised an objection. The author explicitly
requested stable backports in the cover letter. [Patch](https://patch.ms
gid.link/20260923203739.2560527-3-benjamin.drung@canonical.com) · [Cover
letter](https://patch.msgid.link/20260923203739.2560527-1-
benjamin.drung@canonical.com) |
| 4.2 Recipients | `b4 dig -w` identified Drung, van Spriel, Brugger,
`linux-wireless`, both brcm80211 lists, and `linux-kernel`. The
maintainer’s acknowledgement is confirmed by his reply. [Maintainer repl
y](https://patch.msgid.link/20261004122841.1391116-2-
arend.vanspriel@broadcom.com) |
| 4.3 Bug report | The posted patch links Ubuntu bug 2168109. On a Pi 5
Ubuntu image, the reporter generated initrds with and without the
distribution’s explicit firmware list. Removing the list caused the
43456 blob to disappear. Launchpad recorded one affected user and zero
duplicates. The report documents image contents. It provides no measured
channel loss or hardware boot failure. [Ubuntu bug
2168109](https://launchpad.net/bugs/2168109) |
| 4.4 Series | Patch 1/2 advertises board-specific blobs. Patch 2/2
advertises the generic 43456 fallback. I tested patch 2/2 alone.
[Companion patch](https://patch.msgid.link/20260923203739.2560527-2-
benjamin.drung@canonical.com) |
| 4.5 Stable discussion | The cover letter verifies the author’s stable
request. Separate stable-list discussion is **unverified**. Direct
archive requests returned HTTP 403, and stable-scoped liblore queries
returned HTTP 404. |

### Phase 5 — Code semantics

| Step | Record: |
|---|---|
| 5.1 Functions changed | None. The changed declaration feeds
`brcmf_sdio_fwnames[]` through the existing 43456 mapping. [Declaration
and mapping](/home/sasha/linux-
cve/drivers/net/wireless/broadcom/brcm80211/brcmfmac/sdio.c:621) |
| 5.2 Callers | `brcmf_sdio_probe()` calls
`brcmf_sdio_prepare_fw_request()`, which uses that table. The normal
entry path is the registered `brcmf_ops_sdio_probe()` callback through
`brcmf_sdiod_probe()`. [SDIO probe](/home/sasha/linux-
cve/drivers/net/wireless/broadcom/brcm80211/brcmfmac/bcmsdh.c:1098) |
| 5.3 Callees | `brcmf_fw_alloc_request()` selects the basename by chip
ID and revision mask. The SDIO request includes `.clm_blob` and marks it
optional. `brcmf_fw_request_firmware()` tries board-specific names
first, then the generic path. [SDIO request](/home/sasha/linux-
cve/drivers/net/wireless/broadcom/brcm80211/brcmfmac/sdio.c:4425) ·
[Firmware fallback](/home/sasha/linux-
cve/drivers/net/wireless/broadcom/brcm80211/brcmfmac/firmware.c:648) |
| 5.4 Reachability | On device probe, firmware completion leads through
`brcmf_attach()`, `brcmf_bus_started()`, and `brcmf_c_preinit_dcmds()`
to `brcmf_c_process_clm_blob()`. A present blob is downloaded. For an
absent blob, the driver logs that channels may be limited and returns
success. The packaging omission is reachable simply by building an
initramfs from module metadata. [CLM handling](/home/sasha/linux-
cve/drivers/net/wireless/broadcom/brcm80211/brcmfmac/common.c:177) |
| 5.5 Similar patterns | Local SDIO declarations for 43439, 43455, 4354,
and 4356 already use `BRCMF_FW_CLM_DEF`. The 43456 change follows the
same convention. [Sibling declarations](/home/sasha/linux-
cve/drivers/net/wireless/broadcom/brcm80211/brcmfmac/sdio.c:619) |

### Phase 6 — Local applicability

| Step | Record: |
|---|---|
| 6.1 Affected tree | `git describe HEAD` returned **v7.3.6**, commit
`1a0388846138`. The top-level Makefile agrees. Line 621 contains the
binary-only 43456 declaration, and the baseline module confirmed the
missing CLM entry. [Local declaration](/home/sasha/linux-
cve/drivers/net/wireless/broadcom/brcm80211/brcmfmac/sdio.c:621) |
| 6.2 Applicability | `git apply --check --verbose` passed for the
upstream commit diff. The isolated builds used this checkout’s driver
sources with SDIO enabled. No source adjustment or companion patch was
needed. |
| 6.3 Equivalent fixes | Path-limited history, source inspection, and
baseline `modinfo` found no equivalent generic declaration. The baseline
packaging test independently confirmed the omission. |

### Phase 7 — Subsystem

| Step | Record: |
|---|---|
| 7.1 Criticality | **PERIPHERAL** in scope. The affected code is the
Broadcom FullMAC SDIO Wi-Fi driver. The runtime benefit concerns devices
mapped to the 43456 basename. |
| 7.2 Activity | The latest 20 local brcmfmac commits include recent
firmware, SDIO, authentication, and device-removal work. Blame shows the
particular declaration under review dates to 2019. |

### Phase 8 — Impact and risk

| Step | Record: |
|---|---|
| 8.1 Affected users | Systems building an initramfs with brcmfmac SDIO
and the 43456 blob available in their firmware package. The runtime
benefit applies when the device probes from that image and needs the
generic CLM fallback. |
| 8.2 Trigger | With the module and both compressed firmware files
installed in the test fixture, metadata-driven packaging consistently
omitted the CLM file before the change. An explicit distribution
firmware list can mask the omission. Device timing played no part in the
reproduction. No unprivileged runtime trigger was established. |
| 8.3 Severity | **MEDIUM.** The verified failure is an incomplete
early-boot firmware set for supported Wi-Fi hardware. The driver
identifies reduced channel availability as a possible consequence.
Hardware-specific channel loss remains unverified. |
| 8.4 Trade-off | **Benefit outweighs low risk.** The change fixes a
reproduced packaging failure. Its costs are one additional file when
available and use of that file by the existing firmware path during
early probe. The test verified packaging only. |

### Phase 9 — Stable decision

| Step | Record: |
|---|---|
| 9.1 Evidence | **For:** independently reproduced omission and
correction, existing chip support, one-line scope, clean application,
maintainer acknowledgement, and author nomination. **Limits:** the blob
is optional, firmware package contents vary, and the report documents
one affected user. **Unverified:** physical-radio behavior, actual
channel loss, and separate stable-list feedback. |
| 9.2 Stable rules | **1. Correct and tested — PASS.** Object, module,
and packaging comparisons verified the change. **2. Real user bug —
PASS.** The distribution report and local fixture reproduce it. **3.
Important issue — PASS.** Supported hardware can lack its regulatory
firmware during early initialization. **4. Small and contained — PASS.**
One declaration in one driver. **5. No new feature or API — PASS.**
Existing firmware discovery and download interfaces suffice. **6.
Applies locally — PASS.** The upstream diff applies cleanly and works
independently. [Local stable rules](/home/sasha/linux-
cve/Documentation/process/stable-kernel-rules.rst:8) |
| 9.3 Exception | No special exception is needed. This is a firmware
dependency correction for existing hardware. |
| 9.4 Decision | Backport `37f9b5f2465d` on its own to this checkout. |

### Verification

- **Phase 1.** Located the candidate on `origin/master` with a path-
  limited subject search. `git show` verified the commit identity,
  message, trailers, and submitted link.
- **Phase 2.** `git show --numstat --patch`, the two firmware macros,
  and `MODULE_FIRMWARE` established the one-line scope. Compared both
  compiled objects’ `.modinfo` and `.text` sections. The sole metadata
  addition was the generic 43456 CLM filename.
- **Phase 3.** Ran line-limited `git blame`, inspected `e3062e05e1cf`,
  `885f256f61f9`, `fdd0bd88ceae`, and `8a0f175488bd`, and tested
  ancestry against `HEAD` and historical release boundaries. File-,
  author-, and subject-limited logs established the neighboring changes
  and series relationship. Checked `MAINTAINERS` for reviewer roles.
- **Phase 4.** Ran `b4 dig -c` and its `-a`, `-w`, and `-m` variants.
  Read the cover letter, both patches, and review replies from the saved
  mailbox. Direct web fetches failed, but `b4` retrieved the thread and
  the Launchpad API returned the bug, comments, affected-user count, and
  duplicate count. Separate stable-list searches remained inconclusive.
- **Phase 5.** Traced SDIO registration, probe, firmware mapping and
  fallback, completion, attach, and CLM download in the local source.
  Checked the optional-file branch and neighboring SDIO and PCIe
  declarations.
- **Phase 6.** Verified the tag, SHA, Makefile version, clean patch
  application, and tracked working-tree state. The checkout’s `.config`
  disables brcmfmac, so I enabled SDIO for isolated test builds. The
  first full-module link lacked the generated module linker script.
  Supplying it in the temporary build directory produced both modules.
  The checkout lacks `Module.symvers`, so these were packaging-test
  builds with modpost warnings. Neither module was loaded.
- **Phase 7.** Read the driver Kconfig, Makefile, maintainer entry, and
  latest 20 path-limited subsystem commits to establish configuration
  scope and activity.
- **Phase 8.** Compared `modinfo -F firmware`, ran `depmod` and `dracut-
  install` against temporary roots with compressed fixture files, then
  inspected both `cpio` archives. An initial staging run used the host
  firmware path and missed the binary control. With the fixture path
  supplied explicitly, both archives contained the module and
  `.bin.zst`. Only the patched archive contained `.clm_blob.zst`.
- **Phase 9.** Checked the six requested criteria against the local
  stable rules, upstream ancestry, clean-apply result, and packaging
  test. The recommendation rests on the verified missing firmware entry
  and its correction. No hardware test or additional stable-list
  evidence is assumed.

**YES**

 drivers/net/wireless/broadcom/brcm80211/brcmfmac/sdio.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/net/wireless/broadcom/brcm80211/brcmfmac/sdio.c b/drivers/net/wireless/broadcom/brcm80211/brcmfmac/sdio.c
index 3cff0f1fe25fa..cea52d4088177 100644
--- a/drivers/net/wireless/broadcom/brcm80211/brcmfmac/sdio.c
+++ b/drivers/net/wireless/broadcom/brcm80211/brcmfmac/sdio.c
@@ -618,7 +618,7 @@ BRCMF_FW_CLM_DEF(43430A1, "brcmfmac43430-sdio");
 BRCMF_FW_DEF(43430B0, "brcmfmac43430b0-sdio");
 BRCMF_FW_CLM_DEF(43439, "brcmfmac43439-sdio");
 BRCMF_FW_CLM_DEF(43455, "brcmfmac43455-sdio");
-BRCMF_FW_DEF(43456, "brcmfmac43456-sdio");
+BRCMF_FW_CLM_DEF(43456, "brcmfmac43456-sdio");
 BRCMF_FW_CLM_DEF(4354, "brcmfmac4354-sdio");
 BRCMF_FW_CLM_DEF(4356, "brcmfmac4356-sdio");
 BRCMF_FW_DEF(4359, "brcmfmac4359-sdio");
-- 
2.53.0

