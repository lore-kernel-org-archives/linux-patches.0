Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797873463;
	b=AtHdBd9jCRCqC5lEuCO/YyjkXMb3yI5hSoBzrRqSzX/5GTz3Na7XzRUuUb5Qfnr+Rgxy
	 Kr+44dQ7kxqcbLLB/S+FNImm3exNAlhtJPXl6axqnc99/W6TROGHfBUzdAupPnmwzSSxP
	 CzA0q/uaOGo+M8hucExM4EOC/xpZFpOOCyLiH49xAWtL2ntCWY3e/WCnMJDOewYdCxQiD
	 r2NdS9+aBQ5NQ24RTfc8vq4EPwvGB56r+g+J2t5gnTGhTDhkz6KeDyGHUMahnwCtYNR3K
	 y286b3TMsLNfZ8tq1P4VjjaT1N2Js81Pk2XVG1a+/+KTsUcagsXpODDm0q7zrThZt3Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797873463;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=O4D8c1gc0TxmWenBWwn7+uVf1r02acv3iSz9GEUtopA=;
	b=B0jLtpbLvbzENGHnfPxL07exawGQ6r5L6YWeLKxPVjuHL7i6XO38apMa34J+lWe8Uq6/
	 db3KOS3NSgsk8buDtyguMQCOsPhNKqrqWvOBNlMc1JQnKCnlbfr2JTwvqjc+iqv5ysc6p
	 CWXoVFCuZXMK3vm6FqvfMq0DGUkAOLpRR9E8nCf4ugK1fYYVKkKf7S8eTWVFFUm3IoUM3
	 De2rgOOgpKTzo05HukhtHw7Gi5zAAAu5ew2zEPIJE4ZlLyfdQQxcU582EqFZ4B50YnR4c
	 PXZNSkbK/VlBjao+locq51ygC/BHtSmPqIMSZdM5vhnBpMSxl2eWzRG+XprfLbiX/Mw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MPYAFNv2;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E0886606F9EF;
	Mon, 21 Dec 2026 17:17:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MPYAFNv2
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6FF8D1F000DE;
	Mon, 21 Dec 2026 17:17:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797873462;
	bh=O4D8c1gc0TxmWenBWwn7+uVf1r02acv3iSz9GEUtopA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=MPYAFNv27PSB2sy7lOOBtmZxRaRrguTdoSD/GmmPubK/MAviVkEFldtTKNr1/L/dG
	 kULjogp3GPqUPIXCrwY4r8rZLaX86S6y3nuHG7/ZY6nQhnN2Hv3olDoRysqcKw05km
	 OJtsIpc7EQZ26yJxk26zhIA+ksCqzDEq07Kv/VbZsVmoGVlddPxYOTGVkJPZtWRWYZ
	 FMKJs++I4X9P0GDlR5acCxVjwe4E1Q/4ZvHK2vc8NafaibWTo7/r6o7vPtVoeb/OD9
	 dZ2aeFNnMs7Wcty99nFBdO7uaFbIEujotaAv9YfNXdC+iiqMzyb3aHakr6MmMcvQkS
	 u//Aijlf0uBWQ==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Hans de Goede <johannes.goede@oss.qualcomm.com>,
	Bjorn Helgaas <bhelgaas@google.com>,
	Loic Poulain <loic.poulain@oss.qualcomm.com>,
	Manivannan Sadhasivam <mani@kernel.org>,
	Sasha Levin <sashal@kernel.org>,
	linux-pci@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.1] PCI: Add ACS quirk for Pericom PI7C9X2G304 switches [12d8:b304]
Date: Mon, 21 Dec 2026 11:50:57 -0500
Message-ID: <20261221171316.1184659-142-sashal@kernel.org>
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

From: Hans de Goede <johannes.goede@oss.qualcomm.com>

[ Upstream commit 7bff67d3d686be285b31b8b3d2b3739a5d4402b4 ]

According to the existing quirk the Pericom E5 errata for ACS P2P applies
to PI7C9X2G404, PI7C9X2G304 and PI7C9X2G303 models.

The Arduino Ventuno Q board has a PI7C9X2G304 switch (verified from chip
markings) with a product-id of 0xb304. Add 12d8:b304 to the existing list
of quirks for this erratum.

Signed-off-by: Hans de Goede <johannes.goede@oss.qualcomm.com>
Signed-off-by: Bjorn Helgaas <bhelgaas@google.com>
Reviewed-by: Loic Poulain <loic.poulain@oss.qualcomm.com>
Reviewed-by: Manivannan Sadhasivam <mani@kernel.org>
Link: https://patch.msgid.link/20260820082041.13470-1-johannes.goede@oss.qualcomm.com
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

**Backport `7bff67d3d686` to the checked-out v7.3.6 tree.** This tree
already has the workaround for Pericom erratum E5, but its PCI fixup
table misses `12d8:b304`. Arduino identifies the switch on the Ventuno Q
as a PI7C9X2G304EV, and the chip manufacturer lists `12d8:b304` as its
default PCI ID. The four-line patch applies cleanly. I compiled the
patched PCI object and verified that both the enable and resume entries
point to the existing workaround. [Local quirk table](/home/sasha/linux-
cve/drivers/pci/quirks.c:6301) · [Arduino board diagram](https://docs.ar
duino.cc/static/f1df6fa7ce6f84bf6db015137f9597e2/ABX00181-block-
diagram.pdf) · [Diodes datasheet,
§6.1.4](https://www.diodes.com/datasheet/download/PI7C9X2G304EV.pdf)

## Verification

### Phase 1 — Commit message

| Step | Record: |
|---|---|
| 1.1 Subject | A path-limited history search located the upstream
commit. `git show` confirmed the subsystem is PCI, the action is “Add,”
and the requested change extends the ACS quirk to one switch ID. |
| 1.2 Tags | `Signed-off-by` Hans de Goede
`<johannes.goede@oss.qualcomm.com>` and Bjorn Helgaas
`<bhelgaas@google.com>`. `Reviewed-by` Loic Poulain
`<loic.poulain@oss.qualcomm.com>` and Manivannan Sadhasivam
`<mani@kernel.org>`. One `Link` points to the August submission. The
commit has no `Fixes`, `Reported-by`, `Tested-by`, `Acked-by`, or stable
`Cc` trailer. [Commit’s Link trailer](https://patch.msgid.link/202608200
82041.13470-1-johannes.goede@oss.qualcomm.com) |
| 1.3 Body | Hans identified the Ventuno Q switch from its chip markings
and reported device ID `0xb304`. The body identifies the missing match
and names the applicable erratum. It gives no affected kernel version,
crash trace, or board-specific I/O failure. |
| 1.4 Hidden fix | The subject describes an addition, but the functional
defect is a missed hardware match. The local E5 comment explicitly names
the PI7C9X2G304. [E5 description](/home/sasha/linux-
cve/drivers/pci/quirks.c:6260) |

### Phase 2 — Diff

| Step | Record: |
|---|---|
| 2.1 Inventory | `git show --numstat --patch` found one hunk in
`drivers/pci/quirks.c`, four insertions and zero deletions. It adds two
file-scope registrations. No function body changes. |
| 2.2 Before and after | Previously, neither the enable nor the resume
table matched `12d8:b304` for this callback. The hunk registers
`pci_fixup_pericom_acs_store_forward()` for both passes, following the
adjacent `0x2304` and `0xb404` entries. |
| 2.3 Mechanism | In cut-through mode, with ACS P2P Request Redirect
enabled and upstream/downstream bandwidth imbalanced, E5 can leave
packets queued instead of delivering them upstream. The existing
callback selects store-and-forward mode through the switch’s upstream
port. [Original quirk submission](https://lore.kernel.org/linux-
pci/20210910025823.196508-1-nathan@nathanrossi.com/) |
| 2.4 Quality | The match specifies both vendor and device. The callback
checks for a downstream port, ACS capability, enabled Request Redirect,
and an upstream bridge. It reads register `0x74` and sets bit 0 only if
clear, preserving the other bits. This bounds the behavioral change to
the intended hardware and configuration. [Callback](/home/sasha/linux-
cve/drivers/pci/quirks.c:6270) |

### Phase 3 — Git history

| Step | Record: |
|---|---|
| 3.1 Blame | `git blame -L 6259,6320` traced the callback, E5
description, and original three IDs to `acd61ffb2f167`. Ancestry checks
place it outside v5.15 and inside v5.16-rc1 and local `HEAD`. The
original table covered `0x2304` and omitted `0xb304`. This dates the
coverage gap, not the hardware defect. |
| 3.2 Introducing commit | There is no `Fixes` target. I inspected
`acd61ffb2f167` directly. It records poor downstream performance and
dropped device-generated data or interrupts, and carries Alex
Williamson’s `Tested-by` for the original workaround. |
| 3.3 Related history | The file history and blame identify
`5907a90551e9f` for `0xb404` and `062fb7f816439` for `0x2608`. Both are
ancestors of local `HEAD` and use the same paired registrations. The
`0xb404` commit also records a network card failing under load. |
| 3.4 Author | A path-limited author search found earlier PCI work by
Hans, including the RocketRAID DMA-alias quirk `1903be8222b7c`. The
upstream PCI author search covering June through October found only this
candidate. `MAINTAINERS` identifies its committer, Bjorn Helgaas, as PCI
maintainer. [PCI maintainership](/home/sasha/linux-
cve/MAINTAINERS:21116) |
| 3.5 Prerequisites | The callback, vendor constant, and both
registration macros exist locally. The commit references no prerequisite
patch. The local compile and object inspection in Phase 6 verify that it
stands alone. |

### Phase 4 — Mailing lists and hardware evidence

| Step | Record: |
|---|---|
| 4.1 Submission and revisions | `b4 dig -c` found the August 20
submission. `b4 dig -a` found the June 18 original. I retrieved both
threads and compared their `git patch-id --stable` results with the
commit. All three matched `8a34a7ea5284`. Hans called August a resend.
The threads contain no NAK, requested code change, or reviewer stable
nomination. [June original](https://lore.kernel.org/linux-
pci/20260618193030.69528-1-johannes.goede@oss.qualcomm.com/) · [August
resend](https://lore.kernel.org/linux-
pci/20260820082041.13470-1-johannes.goede@oss.qualcomm.com/) |
| 4.2 Review | `b4 dig -w` and the message headers confirmed that Bjorn,
Loic, Manivannan, and `linux-pci` received the patch. Loic checked the
schematics and documentation. Manivannan also reviewed it. Bjorn
acknowledged applying it upstream. [Loic’s hardware
confirmation](https://lore.kernel.org/linux-
pci/CAFEp6-2va6uTntquAaWjzVEeedAEbL0Dz43o5e-p526ZBU1sGQ@mail.gmail.com/)
|
| 4.3 Bug evidence | The Ventuno Q archive search returned the two
submission threads, with no separate board failure report. Historical
Bugzilla 177471 concerns `0x2404`. On that hardware, Alex observed NIC
timeouts and delayed DHCP before the workaround, then normal operation
on both ports afterward. The original author explicitly identified the
304 as covered by the erratum but unvalidated in that test. The number
of affected Ventuno Q users is unknown. [Bugzilla
record](https://bugzilla.kernel.org/rest/bug/177471) · [Hardware test
report](https://lore.kernel.org/linux-
pci/20210909115618.53a4da68.alex.williamson@redhat.com/) |
| 4.4 Series | Both submissions were standalone patches. The August
resend carried forward the two reviews. Arduino’s block diagram
identifies U34 as the PI7C9X2G304EV, and the Diodes datasheet
independently confirms its PCI ID. [Board diagram](https://docs.arduino.
cc/static/f1df6fa7ce6f84bf6db015137f9597e2/ABX00181-block-diagram.pdf) ·
[Chip
datasheet](https://www.diodes.com/datasheet/download/PI7C9X2G304EV.pdf)
|
| 4.5 Stable discussion | An exact `lei` stable-list subject search for
`PI7C9X2G304` or `b304` returned no matches. A broader Pericom search
found sibling-ID patches. I found no candidate-specific stable objection
or nomination. |

Direct web requests to lore and Bugzilla hit access controls, and some
`b4` requests returned HTTP 503. `b4` mbox retrieval, `lei`, and
Bugzilla’s REST endpoint supplied the records above. The web fetcher
also exceeded its size limit on the full Arduino schematic. I verified
the part number against Arduino’s block diagram.

### Phase 5 — Code semantics and reachability

| Step | Record: |
|---|---|
| 5.1 Functions | The only callback referenced by the diff is
`pci_fixup_pericom_acs_store_forward()`. The change adds two ways for
the PCI dispatcher to select it. |
| 5.2 Callers | On enable, `do_pci_enable_device()` invokes the enable
fixup pass. On resume, `pci_pm_default_resume()` and
`pci_legacy_resume()` invoke the resume pass. `pci_fixup_device()`
selects the table, and `pci_do_fixups()` checks vendor and device before
calling the hook. [Enable](/home/sasha/linux-cve/drivers/pci/pci.c:2059)
· [Default resume](/home/sasha/linux-cve/drivers/pci/pci-driver.c:606) ·
[Legacy resume](/home/sasha/linux-cve/drivers/pci/pci-driver.c:724) ·
[Dispatcher](/home/sasha/linux-cve/drivers/pci/quirks.c:159) |
| 5.3 Callees | The helper uses `pci_pcie_type()`,
`pci_read_config_word()`, `pci_upstream_bridge()`, `pci_info()`, and
`pci_write_config_word()`. Its sole hardware write selects the
forwarding mode. [Helper body](/home/sasha/linux-
cve/drivers/pci/quirks.c:6270) |
| 5.4 Reachability | The normal probe path runs from
`pcie_portdrv_probe()` through `pcie_port_device_register()`,
`pci_enable_device()`, and `pci_enable_device_flags()` to the enable
fixup. System and runtime resume also reach the dispatcher. The explicit
sysfs enable path requires `CAP_SYS_ADMIN` and an unbound device. [Port
probe](/home/sasha/linux-cve/drivers/pci/pcie/portdrv.c:685) · [Enable
path](/home/sasha/linux-cve/drivers/pci/pci.c:2118) · [Sysfs permission
check](/home/sasha/linux-cve/drivers/pci/pci-sysfs.c:322) |
| 5.5 Similar patterns | The local table registers enable and resume for
`0x2404`, `0x2304`, `0x2303`, `0xb404`, and `0x2608`. Every pair uses
this same callback. [Sibling registrations](/home/sasha/linux-
cve/drivers/pci/quirks.c:6301) |

### Phase 6 — Local applicability

| Step | Record: |
|---|---|
| 6.1 Target | `git describe HEAD` returned **v7.3.6** at
`1a0388846138`. The Makefile and generated kernel release agreed.
Searching local PCI code and `pci_ids.h` confirmed the Pericom vendor ID
is `0x12d8` and found no `0xb304` match. |
| 6.2 Apply and build | `git apply --check --index --verbose` succeeded
at a 47-line offset with no conflict. I applied the exact diff to a
temporary copy of the `HEAD` file and compiled `quirks.o` against the
checkout’s x86-64 configuration with `CONFIG_PCI_QUIRKS=y`. `objdump`
found one `12d8:b304` entry in each fixup section. Both relocations
resolved to the callback address reported by `nm`. A temporary `/tmp`
space failure cleared on retry. The final source diff against `HEAD` was
empty. |
| 6.3 Equivalent fix | The path-limited Pericom history search found the
original quirk and the two sibling-ID extensions. Inspection of the
actual dispatch table confirmed that none covers `0xb304`. No backport
adjustment is needed. |

### Phase 7 — Subsystem context

| Step | Record: |
|---|---|
| 7.1 Criticality | **IMPORTANT, hardware-specific.** PCI core
dispatches the quirk, but the new entry selects one vendor/device pair.
`drivers/pci/Makefile` builds `quirks.o` under `CONFIG_PCI_QUIRKS`,
which defaults on. [Kconfig](/home/sasha/linux-
cve/drivers/pci/Kconfig:62) · [Makefile](/home/sasha/linux-
cve/drivers/pci/Makefile:22) |
| 7.2 Activity | The latest 20 local `drivers/pci/` commits include
power-control, endpoint, sysfs, and quirk fixes. The file history shows
recent fixes elsewhere in `quirks.c`, while blame dates this callback
body to the original implementation. |

### Phase 8 — Impact and risk

| Step | Record: |
|---|---|
| 8.1 Population | Systems with a `12d8:b304` switch and PCI quirks
enabled can benefit. The Ventuno Q is a verified example. The match does
not extend to unrelated PCI IDs. |
| 8.2 Trigger | E5 requires cut-through forwarding, enabled ACS P2P
Request Redirect, and a bandwidth imbalance. The quirk runs at enable or
resume so it can select the safe mode before affected traffic flows.
Trigger frequency on the Ventuno Q and direct unprivileged control of
the failure are unverified. |
| 8.3 Severity | **HIGH for affected device I/O.** The original quirk
records lost data or interrupts and severe slowdown. The historical NIC
test demonstrates a user-visible timeout and recovery. A Ventuno Q
crash, storage corruption, or security exploit is unverified and carries
no weight in this verdict. |
| 8.4 Trade-off | **High benefit on affected hardware, low regression
risk.** The change addresses a documented packet-delivery failure using
a tested callback. The remaining uncertainty is runtime behavior on this
exact ID. Exact-ID matching, independent chip identification, and
verification of both compiled registrations limit the backport risk. |

### Phase 9 — Stable-rule decision

| Step | Record: |
|---|---|
| 9.1 Evidence balance | **For:** documented E5 coverage, independently
verified hardware identity, a demonstrated workaround on sibling
hardware, two reviews, clean application, and verified compiled entries.
**Against:** no published before-and-after test on `12d8:b304` was
found. Board-specific incidence remains unknown. |
| 9.2 Stable rules | **1. Correct and tested — PASS.** The device ID and
compiled registrations were verified, and the existing workaround has a
published hardware test. **2. Real bug — PASS.** Local dispatch misses
an affected model. **3. Important issue — PASS.** Failed packet delivery
can disrupt downstream I/O. **4. Small and contained — PASS.** Four
added lines in one file. **5. No new feature or API — PASS.** Two
registrations reuse an existing callback. **6. Applies locally — PASS.**
Clean apply and successful targeted build. [Local stable
rules](/home/sasha/linux-cve/Documentation/process/stable-kernel-
rules.rst:8) |
| 9.3 Exception | Qualifies as both a device-ID addition and a hardware-
erratum workaround under the local stable rules. |
| 9.4 Decision | Backport the upstream commit as written to v7.3.6. |

**YES**

 drivers/pci/quirks.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/drivers/pci/quirks.c b/drivers/pci/quirks.c
index 96552a5c9d7bb..3affed5caa370 100644
--- a/drivers/pci/quirks.c
+++ b/drivers/pci/quirks.c
@@ -6311,6 +6311,10 @@ DECLARE_PCI_FIXUP_ENABLE(PCI_VENDOR_ID_PERICOM, 0x2303,
 			 pci_fixup_pericom_acs_store_forward);
 DECLARE_PCI_FIXUP_RESUME(PCI_VENDOR_ID_PERICOM, 0x2303,
 			 pci_fixup_pericom_acs_store_forward);
+DECLARE_PCI_FIXUP_ENABLE(PCI_VENDOR_ID_PERICOM, 0xb304,
+			 pci_fixup_pericom_acs_store_forward);
+DECLARE_PCI_FIXUP_RESUME(PCI_VENDOR_ID_PERICOM, 0xb304,
+			 pci_fixup_pericom_acs_store_forward);
 DECLARE_PCI_FIXUP_ENABLE(PCI_VENDOR_ID_PERICOM, 0xb404,
 			 pci_fixup_pericom_acs_store_forward);
 DECLARE_PCI_FIXUP_RESUME(PCI_VENDOR_ID_PERICOM, 0xb404,
-- 
2.53.0

