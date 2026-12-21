Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797874370;
	b=ssR77XeNzNT7tdA3UjtpIb1Tyjeni3alYmvutjxtk44tu1NykE7do7xTmCrS/UxheDYK
	 Kops+FQtSTCL+aTQWazqI8kRHFh0iPZScoa6Cz1dZiBNrVH5Hj/8PzavVh5JSyRaN1AFd
	 lg+Udcfui2K5JAVY+PA04aMUpuS87IkG4yFFJhBjWu9ntVGFTIziKcPTJa9pzw0H9cUqe
	 jYOOSqzE77TXsHnPX/y4Rg9p0+y4HFSOCj9PX7ESMqwr23OZL/VrYWP5u+T9wRxupiUJT
	 xY0KQV9HexMYz963oE7ahw36oT0U09TtUnMobQbp9NGIuHevxY+6o0KGWEU4D6J1wxg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797874370;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=MBS4+Nf9/24P0DgdKFko6KKZBQrnHaRrsQlSQS2vJiU=;
	b=edX8HKkT7auezVqSFDtK2N+CRSKRs3tWkffKCG6VGuUO0lJQMR/LtNcLBTOkPN7/VEA4
	 BYEk5HbB+raQBr8VxDSuSy3tRFbxdKV/XbyCB3ZSU3zCT11+y1n3AoZlp9BGhwygnbD/6
	 sofFyXJ+6HyTl95+nhST9gAhIL7C9vFJ1soxj0KONM/rMOoz3/S9fHBlsoeqRxryxzxWu
	 rHP9aJRnxoJMQsvsMxMwIBNJg2vDkzH4Xdy4TcRlza6IVRHBpQ/cR3MEOYJkr6EwWoqcN
	 jD65PWEr00ykk4bt3LGJTK2Cla4y4P9WcQowmG1MTsdBlVHLGs2ZsR6NzMEFSNfGYow==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cEw1F8Lr;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BBF78610EF56;
	Mon, 21 Dec 2026 17:32:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cEw1F8Lr
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9B6B41F000E4;
	Mon, 21 Dec 2026 17:32:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797874370;
	bh=MBS4+Nf9/24P0DgdKFko6KKZBQrnHaRrsQlSQS2vJiU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=cEw1F8LriY/7XVc/cxG04kILdDBLsL6L0jIRbLN12O5Tq0EWB+dUxC4/uh/QBtK2R
	 OYq5QNvPdeFyaZjAC2P31dkmigqi8k+N7Usmoc4ZDPmCEEVh6zcCLA5SyLyBONfAet
	 262/+YLBrgx9mPNiSEeMGHntCZIwi9KvP8UmC1kLCdAFGuLM5oMIYEPmzllN7I/z9a
	 4vd/l+j+VCP6xHaJK0FQTgrGVZGySDffBFs4KqNkwKph+CMFs+UOS9V8VYM8Fdq11K
	 1EXI9QSk2wSd8ADQ7QYcP0BOtSr7q+z/dZpJtxu771J/sAmA5ZHsSpEkcTyskDpyGk
	 xeNsXMv8FDvKA==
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
Subject: [PATCH AUTOSEL 7.3-6.1] wifi: brcmfmac: Add per-board clm_blob firmware binaries
Date: Mon, 21 Dec 2026 11:59:00 -0500
Message-ID: <20261221171316.1184659-625-sashal@kernel.org>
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

[ Upstream commit 8a0f175488bdb899b13d4ebd2347223a40ff3276 ]

On Ubuntu 26.10 these firmware file are missing inside the initrd when
including the brcmfmac kernel module:

```
/usr/lib/firmware/brcm/brcmfmac43430-sdio.raspberrypi,3-model-b.clm_blob.zst
/usr/lib/firmware/brcm/brcmfmac43430b0-sdio.raspberrypi,model-zero-2-w.clm_blob.zst
/usr/lib/firmware/brcm/brcmfmac43436-sdio.raspberrypi,model-zero-2-w.clm_blob.zst
/usr/lib/firmware/brcm/brcmfmac43455-sdio.raspberrypi,3-model-a-plus.clm_blob.zst
/usr/lib/firmware/brcm/brcmfmac43455-sdio.raspberrypi,3-model-b-plus.clm_blob.zst
/usr/lib/firmware/brcm/brcmfmac43455-sdio.raspberrypi,4-compute-module.clm_blob.zst
/usr/lib/firmware/brcm/brcmfmac43455-sdio.raspberrypi,4-model-b.clm_blob.zst
/usr/lib/firmware/brcm/brcmfmac43455-sdio.raspberrypi,5-compute-module.clm_blob.zst
/usr/lib/firmware/brcm/brcmfmac43455-sdio.raspberrypi,5-model-b.clm_blob.zst
/usr/lib/firmware/brcm/brcmfmac43455-sdio.raspberrypi,500.clm_blob.zst
/usr/lib/firmware/brcm/brcmfmac43456-sdio.raspberrypi,4-compute-module.clm_blob.zst
/usr/lib/firmware/brcm/brcmfmac43456-sdio.raspberrypi,400.clm_blob.zst
```

Commit 885f256f61f9 ("brcmfmac: Add clm_blob firmware files to modinfo")
added clm_blob firmware binaries, but did not add them for per-board
firmware binaries. So add a similar glob for the per-board firmware
binaries.

Signed-off-by: Benjamin Drung <benjamin.drung@canonical.com>
Reviewed-by: Matthias Brugger <mbrugger@suse.com>
Acked-by: Arend van Spriel <arend.vanspriel@broadcom.com>
Link: https://patch.msgid.link/20260923203739.2560527-2-benjamin.drung@canonical.com
Signed-off-by: Johannes Berg <johannes.berg@intel.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

**Backport `8a0f175488bd` to the checked-out Linux v7.3.6 tree.** Its
Broadcom SDIO Wi-Fi driver already requests board-specific Country Local
Matrix (CLM) firmware, but its module metadata omits those filenames. In
a local packaging test using the twelve names from the Ubuntu report,
`dracut-install` copied **0 of 12 before the patch and 12 of 12 after
it**. The patch applied cleanly, and the compiled module’s `.text`
section was byte-identical.

### Phase 1 — Commit message

| Step | Record: |
|---|---|
| 1.1 Subject | Subsystem `wifi: brcmfmac`. Action `Add`. The intent is
to advertise board-specific SDIO CLM firmware to image builders. |
| 1.2 Tags | `Signed-off-by: Benjamin Drung
<benjamin.drung@canonical.com>` · `Reviewed-by: Matthias Brugger
<mbrugger@suse.com>` · `Acked-by: Arend van Spriel
<arend.vanspriel@broadcom.com>` · `Link:` to the original submission ·
`Signed-off-by: Johannes Berg <johannes.berg@intel.com>`. The commit has
no `Fixes`, `Reported-by`, `Tested-by`, or stable `Cc` trailer.
[Original submission](https://patch.msgid.link/20260923203739.2560527-2-
benjamin.drung@canonical.com) |
| 1.3 Body | Drung lists twelve compressed firmware files missing from
an Ubuntu 26.10 initrd containing `brcmfmac`. He traces the omission to
metadata that covers generic CLM names but misses board-qualified names.
The reported symptom is missing files in the image. |
| 1.4 Hidden fix | The word “Add” describes the declaration. The defect
is a mismatch between the firmware names the driver requests and the
names it advertises to userspace. |

### Phase 2 — Diff

| Step | Record: |
|---|---|
| 2.1 Inventory | One file,
`drivers/net/wireless/broadcom/brcm80211/brcmfmac/sdio.c`, **+1/−0**.
The sole hunk is at file scope. It modifies no function. |
| 2.2 Before and after | The SDIO metadata already advertises board-
specific `.txt` and `.bin` files and selected generic `.clm_blob` files.
The patch adds `brcm/brcmfmac*-sdio.*.clm_blob`. The dot following
`sdio` distinguishes a board-qualified name from a generic name such as
`brcmfmac43456-sdio.clm_blob`. |
| 2.3 Mechanism | Firmware dependency metadata was incomplete.
`MODULE_FIRMWARE` emits a `firmware=` entry in `.modinfo`, which gives
the image builder the missing pattern. [Macro
definition](/home/sasha/linux-cve/include/linux/module.h:300) |
| 2.4 Quality | The pattern follows the existing SDIO naming convention
and has a direct PCIe counterpart. The material trade-off is additional
firmware in images that use the glob. The test found exactly the
expected additions. |

### Phase 3 — Git history

| Step | Record: |
|---|---|
| 3.1 Blame | `885f256f61f9` introduced generic CLM metadata in v5.14.
`c2dac3d2d3f1` added the SDIO board-specific `.bin` glob in v5.15. The
CLM mismatch became relevant in v6.1, when `e263d7229411` and
`a1b5a9022436` enabled board-specific CLM lookup and routed SDIO CLM
through it. The latter commit also added the corresponding PCIe glob. |
| 3.2 Referenced commit | There is no `Fixes` trailer. I inspected the
body’s reference, `885f256f61f9`, and verified it is an ancestor of
local HEAD. Its `BRCMF_FW_CLM_DEF` emits a literal chip-base `.clm_blob`
name. |
| 3.3 File history | Recent SDIO changes address probe, teardown, and
memory handling. The relevant intervening firmware change,
`368f5098ed0b`, suppresses warnings for absent optional firmware. It
leaves the metadata omission in place. |
| 3.4 Author | Benjamin Drung authored both firmware metadata patches in
this series. The scoped author history yielded those two changes.
`MAINTAINERS` identifies Arend van Spriel, who acknowledged this patch,
as the brcm80211 maintainer. [Maintainer entry](/home/sasha/linux-
cve/MAINTAINERS:5369) |
| 3.5 Dependencies | Both runtime lookup commits are ancestors of HEAD.
The candidate needs no prerequisite backport. Companion commit
`37f9b5f2465d` advertises a separate **generic** BCM43456 file. |

### Phase 4 — Mailing list and bug report

| Step | Record: |
|---|---|
| 4.1 Discussion | `b4 dig` matched the patch by patch ID. `-a` found
v1, patch 1/2, dated September 23, 2026. The seven-message thread
contains Brugger’s review and van Spriel’s acknowledgment. Neither
requested changes or raised an objection. Drung explicitly requested
stable backports in the cover letter. [Cover letter](https://patch.msgid
.link/20260923203739.2560527-1-benjamin.drung@canonical.com) |
| 4.2 Recipients | `b4 dig -w` identified van Spriel, Brugger, `linux-
wireless`, both brcm80211 lists, and `linux-kernel` among the original
recipients. [Review](https://patch.msgid.link/c2f3dd05-97a8-43c8-9825-
46f62cb5d41e@suse.com) · [Maintainer acknowledgment](https://patch.msgid
.link/20261004122841.1391116-1-arend.vanspriel@broadcom.com) |
| 4.3 Bug report | The submitted patch links Ubuntu bug 2168109. Drung
compared dracut images made in a Pi 5 Ubuntu environment using `linux-
image-7.3.0-5-generic`. Removing the distribution’s explicit firmware
list exposed the omissions. Launchpad recorded one affected user and
zero duplicates. The report verifies image contents and gives no
measurement of lost channels. [Ubuntu bug
2168109](https://bugs.launchpad.net/bugs/2168109) |
| 4.4 Series | Patch 2/2 changes the BCM43456 declaration to include its
generic CLM file. Patch 1/2 passed the local packaging test
independently. [Companion submission](https://patch.msgid.link/202609232
03739.2560527-3-benjamin.drung@canonical.com) |
| 4.5 Stable discussion | The cover letter contains an author
nomination. Stable-list searches by subject terms and bug number found
no separate discussion of this candidate or technical objection to it. |

### Phase 5 — Code semantics

| Step | Record: |
|---|---|
| 5.1 Functions | No function is added or modified. The only change is
the file-scope firmware declaration. |
| 5.2 Callers | The declaration has no runtime caller. On the packaging
side, the installed initramfs-tools hook invokes `dracut-install` to
collect modules and firmware. |
| 5.3 Callees | The declaration emits static metadata. In the existing
loader, `brcm_alt_fw_path()` inserts the board type before the
extension. `brcmf_fw_request_firmware()` tries that name first, then
falls back to the generic path. [Firmware lookup](/home/sasha/linux-
cve/drivers/net/wireless/broadcom/brcm80211/brcmfmac/firmware.c:621) |
| 5.4 Reachability | SDIO enumeration calls `brcmf_ops_sdio_probe()` →
`brcmf_sdiod_probe()` → `brcmf_sdio_probe()`. The last function prepares
and submits a request containing the optional CLM item and the board
type. During interface initialization, `brcmf_c_process_clm_blob()`
downloads an available blob. If none is available, it returns success
and reports that channel availability may be limited. [SDIO
request](/home/sasha/linux-
cve/drivers/net/wireless/broadcom/brcm80211/brcmfmac/sdio.c:4425) · [CLM
handling](/home/sasha/linux-
cve/drivers/net/wireless/broadcom/brcm80211/brcmfmac/common.c:177) |
| 5.5 Similar patterns | The local PCIe driver already declares
`brcmfmac*-pcie.*.clm_blob`. The adjacent SDIO `.bin` declaration uses
the same board-name pattern as the candidate. [PCIe
declaration](/home/sasha/linux-
cve/drivers/net/wireless/broadcom/brcm80211/brcmfmac/pcie.c:82) |

### Phase 6 — Local applicability

| Step | Record: |
|---|---|
| 6.1 Affected tree | `git describe --exact-match HEAD` returned
**v7.3.6**, at `1a0388846138`. This checkout contains both the board-
aware runtime lookup and the incomplete SDIO declarations. [Local
declarations](/home/sasha/linux-
cve/drivers/net/wireless/broadcom/brcm80211/brcmfmac/sdio.c:629) |
| 6.2 Backport difficulty | **Clean apply.** Local `sdio.c` and the
upstream parent’s file have the same Git blob ID, `381801af3ac98`. `git
apply --check` passed, and the patch applied to a scratch copy with zero
fuzz. |
| 6.3 Equivalent fixes | The local source and baseline `modinfo` output
both lack the SDIO per-board CLM glob. The generic CLM entries and PCIe
glob cover different filenames. |

### Phase 7 — Subsystem

| Step | Record: |
|---|---|
| 7.1 Criticality | **Peripheral, driver-specific.** The affected
component is the SDIO transport in the Broadcom FullMAC WLAN driver. |
| 7.2 Activity | The last 20 local brcmfmac commits include active work
on SDIO, P2P, DMA, and firmware handling. Blame dates this particular
metadata gap to the earlier board-aware CLM work. |

### Phase 8 — Impact and risk

| Step | Record: |
|---|---|
| 8.1 Population | Systems using `CONFIG_BRCMFMAC_SDIO` that package
`brcmfmac` in an initrd, have board-qualified firmware installed, and
rely on module metadata to include it. The Ubuntu report supplies
concrete Raspberry Pi examples. |
| 8.2 Trigger | Building the image without a separate list of those
files reproduces the omission. The packaging comparison ran as an
unprivileged user in a writable staging directory. The device-side
lookup occurs during probe. |
| 8.3 Severity | **Medium.** The image loses board-specific regulatory
data. Generic fallback can succeed. If no CLM data is available, the
driver explicitly identifies possible channel restrictions. A boot
failure or Wi-Fi outage on a particular board was unverified. |
| 8.4 Risk versus benefit | **Clear benefit, low risk.** The test
restored all twelve reported names. Images can grow by the firmware they
now include. The patch changes one metadata entry, and the compiled
`.text` comparison passed. |

### Phase 9 — Synthesis

**9.1 Record:** The case for backporting rests on the reproduced
omission, the exact source match, the existing runtime consumer, and the
independent before/after packaging result. The costs and limits are
additional initrd space, generic fallback on some systems, and the
absence of a measured radio impact on physical hardware.

**9.2 Record:** Assessment against the [local stable-kernel
rules](/home/sasha/linux-cve/Documentation/process/stable-kernel-
rules.rst:9).

| Criterion | Result | Evidence |
|---|---|---|
| 1. Obviously correct and tested | PASS | `modinfo` gained exactly one
entry. All twelve board-qualified test files were staged after the
change. |
| 2. Fixes a real user bug | PASS | Ubuntu documented the image-content
difference, and the local test reproduced it. |
| 3. Important issue | PASS | Affected early-boot images omit regulatory
firmware the driver already requests. This meets the rule for a real
problem that bothers users at medium severity. |
| 4. Small and contained | PASS | One added declaration in one SDIO
file. |
| 5. No new feature or API | PASS | The existing driver already
implements the lookup. |
| 6. Applies to this tree | PASS | Identical preimage, successful dry
run, and successful scratch application. |

**9.3 Record:** No exception is needed. This qualifies as a firmware
dependency metadata bug fix for existing hardware.

**9.4 Record:** The candidate independently corrects the demonstrated
packaging defect in v7.3.6 and can be taken as written.

### Verification

- **Phase 1.** Located the upstream commit by path-limited subject
  search and read its full message. Cross-checked the filenames,
  trailers, and referenced commit against the original submission.
- **Phase 2.** Inspected `git show --numstat`, the complete diff, and
  the definitions of `BRCMF_FW_DEFAULT_PATH`, `BRCMF_FW_CLM_DEF`,
  `MODULE_FIRMWARE`, and `MODULE_INFO`. Confirmed one file-scope
  addition.
- **Phase 3.** Used line-limited blame, path-limited file and author
  histories, `git show`, and `git merge-base --is-ancestor`. Checked
  release boundaries for the generic declaration, the SDIO `.bin` glob,
  and board-aware CLM loading.
- **Phase 4.** Ran `b4 dig -c`, then `-a`, `-w`, and `-m` separately
  after `b4` rejected combined modes. Read all seven archived messages.
  Direct web access to lore failed, so I used the `b4` archive and `lei`
  searches. Retrieved the bug, comments, and affected-user count through
  Launchpad’s API. The independent stable-list search was limited to its
  indexed results.
- **Phase 5.** Semcode was unavailable. Used `git grep` and source reads
  to trace SDIO probe, firmware-name construction, fallback, the CLM
  callback, and blob download. Checked device-tree board naming, the
  PCIe declaration, and the installed initramfs-tools hook.
- **Phase 6.** Checked HEAD, Makefile version, both file blob IDs, path
  history, and `git apply --check`. Applied the upstream diff only to
  the scratch copy. The checkout’s `sdio.c` remained identical to HEAD.
- **Phase 7.** Read brcmfmac Kconfig, its Makefile, `MAINTAINERS`, and
  the last 20 commits scoped to the driver.
- **Phase 8.** Built SDIO-enabled before/after module artifacts from the
  local source. The initial final link lacked a generated linker script
  and succeeded with a private build directory. The checkout also lacked
  `Module.symvers`, so these artifacts were used only for metadata and
  packaging tests. `modinfo -F firmware` went from 33 to 34 entries.
  With compressed fixture files bearing the reported names, `dracut-
  install` copied 0/12 before and 12/12 after. The generic CLM and board
  `.bin` controls were copied both times. The PCIe control was excluded
  both times. `cmp` confirmed identical 187,118-byte `.text` sections.
- **Phase 9.** Checked the six criteria against the local rules.
  **Unverified:** physical-board behavior, the exact channel
  differences, and production initrd size growth. The decision rests on
  the verified packaging correction.

**YES**

 drivers/net/wireless/broadcom/brcm80211/brcmfmac/sdio.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/net/wireless/broadcom/brcm80211/brcmfmac/sdio.c b/drivers/net/wireless/broadcom/brcm80211/brcmfmac/sdio.c
index 381801af3ac98..3cff0f1fe25fa 100644
--- a/drivers/net/wireless/broadcom/brcm80211/brcmfmac/sdio.c
+++ b/drivers/net/wireless/broadcom/brcm80211/brcmfmac/sdio.c
@@ -631,6 +631,7 @@ MODULE_FIRMWARE(BRCMF_FW_DEFAULT_PATH "brcmfmac*-sdio.*.txt");
 
 /* per-board firmware binaries */
 MODULE_FIRMWARE(BRCMF_FW_DEFAULT_PATH "brcmfmac*-sdio.*.bin");
+MODULE_FIRMWARE(BRCMF_FW_DEFAULT_PATH "brcmfmac*-sdio.*.clm_blob");
 
 static const struct brcmf_firmware_mapping brcmf_sdio_fwnames[] = {
 	BRCMF_FW_ENTRY(BRCM_CC_43143_CHIP_ID, 0xFFFFFFFF, 43143),
-- 
2.53.0

