Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797874066;
	b=jayBfdiaDWI8RggP+0jlSg+TbP+Ea+m2bHhI5IQI70wvfVxd8CygprAkjjcmwj5OB2uy
	 LFh+B7bzAzheSHSRKyE12ujlctdoGQlT+QKf2DpvnjxEmhRyaXzQuhs6yyQdAh2zFPbbS
	 Ller8g5+Kripj2gWGy0zcaGPIVCChLhQ+OsH9sTNE7VCxq5ScU4nlJahXzHSyx/9gkfq/
	 oPeyp6rdiI+44S7ZC3HFbMv6SeXIeoIeQ4glmpGzxxBjcIen+LNeIJCNNp4hfF8xp/tQQ
	 f+C60LP4OfSCnYo5a5N5JySw2ptPkKak/UJtHIR7Ul+7AVUsX5F/0/CxcJ5WWUHSObg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797874066;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:X-stable:
	 X-Patchwork-Hint:X-stable-base:Content-Transfer-Encoding;
	bh=EPPMIw2fmjwFknLtW87hldz1FM6UHtoITwJWta7fxHk=;
	b=EMcsONbEdD3VV82WEjkwl2DuThHva56ExThOQgVzJFubI5dagD54h4ha02NViswJNALh
	 l9heWuXobeM+Ibb9tUn74r/+d6QSbagr4dSSBhkBKelchjgZ7RIP4rAkDJy5iRlQDopx4
	 IBLjEO8X1zLBIFswzzszUXM682DgHIpS74SB0ReEN3BzCNC5iOL/z52wBLJ+r0vw+xeuF
	 qNoHtN+5dW0E/9VtMzNW/KOpN5KJHCuqSzhiIekhJuccBxf3DJQM0HOHLFkt7ZnBiToC3
	 MkPhRFRnt42KtPqUkx3qjgzfXkAQtNFqL4EdS1bKpBvLyD3FdVhs+VREx6UMZp9iQNg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VHV0QBu1;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8933D60DEEEE;
	Mon, 21 Dec 2026 17:27:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VHV0QBu1
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0DF3A1F008B5;
	Mon, 21 Dec 2026 17:27:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797874066;
	bh=EPPMIw2fmjwFknLtW87hldz1FM6UHtoITwJWta7fxHk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=VHV0QBu1rTuXPyOWWTSXGTuzi+gQdNcSNXw/pemPbE/dCCxev41X4EYGK7fLiEm8n
	 cVlKDIqS2V2cEt48EcQpq9Te79qYhwFNoAR3BOaOeBJxCpNcYeGObmT8JfDcilQxM5
	 fGAHYeqycK98vYH+ESbt0Z8XsnPSxXUlve7uhEhXxs3b1ZnpI2uHFGHnC54eDkkTrN
	 7zmVTvezt+5zwNLOas4Iny3tMa/l7+e8Ye+7aFETeoEh/xUyM0DYsiT/Kh2DgGr7YU
	 ApKZLhGY6DWp6wr1zH1OiDOzVTePXhzCLTq32Ovh9mXAUDu0wIZZrAXMwIPSrfGZcA
	 z9ju34iR0KcQg==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: =?UTF-8?q?Marek=20Beh=C3=BAn?= <kabel@kernel.org>,
	Andrew Lunn <andrew@lunn.ch>,
	Jakub Kicinski <kuba@kernel.org>,
	Sasha Levin <sashal@kernel.org>,
	linux@armlinux.org.uk,
	hkallweit1@gmail.com,
	davem@davemloft.net,
	edumazet@google.com,
	pabeni@redhat.com,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.6] net: sfp: ignore LOS also on Hisense GPON modules
Date: Mon, 21 Dec 2026 11:56:16 -0500
Message-ID: <20261221171316.1184659-461-sashal@kernel.org>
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

From: Marek Behún <kabel@kernel.org>

[ Upstream commit 0fd5dfa99cfc7555fe7eb034136e0bad12c5e2c1 ]

Similar to commit 87d126852158467a ("net: sfp: improve Huawei MA5671a
fixup"), in order to be able to communicate with the module for
configuration even if the fiber is not connected, apply also the
sfp_fixup_ignore_los() fixup to the following SFP modules:

  Hisense-Leox LXT-010S-H
  Hisense ZNID-GPON-2311NA
  HSGQ HSGQ-XPON-Stick

Note: tested only on the Hisense-Leox LXT-010S-H module, but applying to
all three modules, since they were all added in the same
commit 95aca8602ef70ffd ("net: sfp: add quirks for Hisense and HSGQ GPON
ONT SFP modules"), which says they are all based on the same chipset
Realtek RTL960x.

Signed-off-by: Marek Behún <kabel@kernel.org>
Reviewed-by: Andrew Lunn <andrew@lunn.ch>
Link: https://patch.msgid.link/20260924115055.196631-1-kabel@kernel.org
Signed-off-by: Jakub Kicinski <kuba@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

**Backport `0fd5dfa99cfc` to the checked-out v7.3.6 tree.** With the
fiber disconnected, optical loss of signal (LOS) can keep the host from
reaching the GPON module for configuration. The patch fixes that on the
tested Hisense-Leox LXT-010S-H by changing one callback in its existing
quirk entry. It makes the same change for two related modules. All
prerequisites are present, the patch applies cleanly, and the patched
driver object compiles. The main uncertainty is hardware behavior on
those two untested models.

### Phase 1 — Commit message

| Step | Record: |
|---|---|
| 1.1 Subject | Subsystem `net: sfp`. Action `ignore`. Extend the
existing workaround so optical LOS no longer blocks host-side
configuration on three named GPON modules. |
| 1.2 Tags | `Signed-off-by: Marek Behún <kabel@kernel.org>` ·
`Reviewed-by: Andrew Lunn <andrew@lunn.ch>` · `Link:
https://patch.msgid.link/20260924115055.196631-1-kabel@kernel.org` ·
`Signed-off-by: Jakub Kicinski <kuba@kernel.org>`. No `Fixes`,
`Reported-by`, `Tested-by`, `Acked-by`, or `Cc` trailer. The author
records his hardware test in the body. |
| 1.3 Body | The author reports that configuration requires
communication with the module even when the fiber is disconnected. He
tested the LXT-010S-H and cites the common Realtek RTL960x chipset
family as the reason to include the ZNID-GPON-2311NA and HSGQ-XPON-
Stick. The message identifies the Huawei precedent and the original
three-device quirk. It gives no affected kernel version or crash report.
|
| 1.4 Hidden fix | The user-visible fault is explicit. An optical-side
condition prevents use of the host-side management link. |

### Phase 2 — Diff

| Step | Record: |
|---|---|
| 2.1 Inventory | One file, `drivers/net/phy/sfp.c`, with 3 additions
and 3 deletions in one hunk of `sfp_quirks[]`. No function body changes.
|
| 2.2 Before and after | The `Hisense-Leox` / `LXT-010S-H`, `Hisense` /
`ZNID-GPON-2311NA`, and `HSGQ` / `HSGQ-XPON-Stick` entries each switch
from `sfp_fixup_ignore_tx_fault` to `sfp_fixup_ignore_tx_fault_and_los`
during module probe. All three retain `sfp_quirk_2500basex`. |
| 2.3 Mechanism | The combined helper calls the existing TX-fault fixup,
masks `SFP_F_LOS`, and clears both LOS-polarity flags in the driver’s
cached EEPROM options. The link-state check then treats LOS as
unavailable and can signal host-side link-up. |
| 2.4 Quality and risk | Three exact vendor/part matches bound the
change. The main behavioral trade-off is that a later optical LOS
transition also ceases to drive the SFP link down on those models. |

### Phase 3 — Git history

| Step | Record: |
|---|---|
| 3.1 Blame | `git blame` attributes all three TX-fault-only entries to
John Pavlick’s `95aca8602ef7`. Ancestry checks place their first
mainline release at v7.0, after v7.0-rc7. |
| 3.2 Origin | There is no `Fixes` trailer. I checked both commits cited
in the body. `95aca8602ef7` added 2500BASE-X support and the TX-fault
workaround for the three RTL960x modules. `87d126852158` introduced the
combined helper for offline configuration of the Huawei MA5671A. Both
are ancestors of local `HEAD`. |
| 3.3 Related history | Subsequent local changes include prefix matching
and quirks for other devices. The three target entries still use exact
matches and the original callback. |
| 3.4 Author | Marek Behún is a recurring SFP contributor. His prior
changes include the Lantech LOS quirk (`86a8e8e0ddbc`) and Ubiquiti SFP
fixes (`adcbadfd8e05`, `eeee5a710f26`). `MAINTAINERS` lists Russell King
for SFP module support. |
| 3.5 Dependencies | The table entries and the combined helper are the
code prerequisites. Both exist here. The upstream parent also has an
unrelated XikeStor quirk, which the candidate does not use. |

### Phase 4 — Mailing-list evidence

| Step | Record: |
|---|---|
| 4.1 Submission and review | `b4 dig` matched the exact patch ID. It
found one revision, a standalone `[PATCH net-next]` dated September 24,
2026. The recovered thread contains the submission, Andrew Lunn’s
review, and the netdev bot’s reply. It contains no objection, change
request, or stable nomination. [Original submission](https://lore.kernel
.org/netdev/20260924115055.196631-1-kabel@kernel.org/) |
| 4.2 Recipients | The patch went to `netdev`, with Russell King, Marcin
Nita, John Pavlick, Andrew Lunn, and the author copied. Lunn, listed as
an Ethernet PHY library maintainer, supplied the review. [Review reply](
https://lore.kernel.org/netdev/099ef2ac-a9d0-41db-9356-
65205c79c21e@lunn.ch/) |
| 4.3 Bug report | The linked submission is the first-hand source for
the LXT-010S-H test. The thread identifies no independent reporter,
affected-user count, or hardware test on either sibling model. |
| 4.4 Series | `b4 dig -a` found only v1. Its patch ID matches the
commit. No companion patch was identified. |
| 4.5 Stable history | A model-name search recovered discussion of the
original three-device quirk. I found no stable-specific rationale for or
against this LOS change. The exact-subject stable archive query returned
a server error, so the wider archive result is incomplete. |

### Phase 5 — Code semantics

| Step | Record: |
|---|---|
| 5.1 Affected code | Only `sfp_quirks[]` changes. The relevant existing
functions are `sfp_lookup_quirk()`, `sfp_sm_mod_probe()`, the TX-
fault/LOS fixups, and `sfp_sm_link_check_los()`. |
| 5.2 Callers | Module insertion schedules a probe timeout.
`sfp_sm_module()` handles that timeout and calls `sfp_sm_mod_probe()`,
which matches the EEPROM vendor and part and invokes `quirk->fixup`
under `st_mutex`. |
| 5.3 Callees | The combined callback invokes the TX-fault and LOS
helpers. Probe removes ignored bits from the hardware mask, and software
polling also excludes them. With both LOS-polarity flags clear,
`sfp_sm_link_check_los()` calls `sfp_sm_link_up()`. |
| 5.4 Reachability | With the module present and the host interface up,
`sfp_sm_main()` starts the module and checks LOS. Recognized active LOS
enters `SFP_S_WAIT_LOS`; an active LOS event can also take an
established SFP link down. The link-up path notifies the SFP bus and
allows phylink to resolve the host link. This accounts for the
configuration failure reported by the author. |
| 5.5 Similar patterns | The local Huawei MA5671A entry already uses the
identical combined helper. The Lantech 8330-265D independently uses the
LOS-only helper. |

### Phase 6 — Local applicability

| Step | Record: |
|---|---|
| 6.1 Bug present | `git describe HEAD` returned `v7.3.6`, at
`1a0388846138`. All three entries select the TX-fault-only callback in
this checkout. [Local quirk table](/home/sasha/linux-
cve/drivers/net/phy/sfp.c:583) |
| 6.2 Backport difficulty | `git apply --check --index` succeeded with a
13-line offset. A second check using the wider supplied context also
succeeded. No edit or prerequisite backport is needed. |
| 6.3 Equivalent fix | The current table, helper bodies, LOS state
checks, and path-limited history show no equivalent fix for these three
entries in local `HEAD`. |

### Phase 7 — Subsystem

| Step | Record: |
|---|---|
| 7.1 Criticality | **IMPORTANT** — networking PHY/SFP support. The
driver serves SFP cages, while this patch changes behavior for three
module identities. |
| 7.2 Activity | The latest 20 non-merge commits under
`drivers/net/phy/` include active PHY, phylink, and module-quirk work.
Blame still traces the target callbacks to their original addition. |

### Phase 8 — Impact and risk

| Step | Record: |
|---|---|
| 8.1 Population | Hardware- and configuration-specific. The host must
use `CONFIG_SFP` and a matching module. |
| 8.2 Trigger | The host interface is up and the module presents active
LOS while its fiber is disconnected. This is an ordinary offline-
configuration scenario. The evidence establishes a physical trigger;
unprivileged software-only triggering is unverified. |
| 8.3 Severity | **MEDIUM** — loss of management access when configuring
the device offline. The demonstrated impact is functional. |
| 8.4 Balance | **High benefit for affected users, low regression risk
overall.** The tested model regains an existing management capability.
Exact matching limits exposure, while ignoring optical link-down
indications is a real trade-off for the two models without direct test
evidence. |

### Phase 9 — Decision

**9.1 Record:** The local failure path, the author’s hardware test, the
existing Huawei implementation, maintainer review, and the clean apply
support backporting. The evidence against is the lack of hardware
results for two models and the intentional loss of LOS-driven link-down
on all three. The shared chipset family is documented; equivalent
behavior across models and firmware revisions remains unverified.

**9.2 Record:**

| Stable criterion | Result | Evidence |
|---|---|---|
| Obviously correct and tested | **PASS** | Existing helper implements
the required behavior. The author tested one model, and the patched
object compiled locally. |
| Fixes a real user-visible bug | **PASS** | The author reports offline
configuration access on the tested module, and the local state machine
explains the failure. |
| Important issue | **PASS** | Loss of access needed to configure
hardware qualifies under the stable rules’ hardware-quirk provision. |
| Small and contained | **PASS** | Three callback substitutions in one
driver table. |
| No new feature or API | **PASS** | The patch reuses existing callbacks
for existing device entries. |
| Applies to the local tree | **PASS** | Both dry runs succeeded without
adjustment. |

**9.3 Record:** Hardware-specific SFP quirk for existing devices. [Local
stable kernel rules](/home/sasha/linux-cve/Documentation/process/stable-
kernel-rules.rst:9)

**9.4 Record:** The verified management failure and narrow
implementation justify taking the upstream patch as written for v7.3.6.

### Verification

- **Phase 1.** Located the commit by exact subject in path-limited Git
  history and read its full message and trailers. It matches the
  supplied candidate. [Upstream
  commit](https://git.kernel.org/netdev/net-next/c/0fd5dfa99cfc)
- **Phase 2.** Checked `git show --numstat --patch`, the parent blob,
  and the local callback bodies. Confirmed `+3/−3`, unchanged speed
  callbacks, and both LOS operations. [Local fixups](/home/sasha/linux-
  cve/drivers/net/phy/sfp.c:374)
- **Phase 3.** Ran targeted blame, inspected both cited commits, checked
  release and `HEAD` ancestry, and searched file and author history.
  These established the origin, first release, prerequisites, and author
  experience.
- **Phase 4.** Ran `b4 dig -c`, `-a`, `-w`, and `-m`; read all three
  recovered messages and cross-checked recipients against `MAINTAINERS`.
  Direct web access failed and some archive queries returned server
  errors. The recovered thread verifies the review; archive-wide absence
  of other discussion is **unverified**.
- **Phase 5.** Semcode was unavailable. Used source searches and
  function-body inspection to trace exact matching, timed probe,
  hardware and software masks, LOS transitions, bus notification, and
  phylink resolution. [Quirk lookup](/home/sasha/linux-
  cve/drivers/net/phy/sfp.c:668) · [Probe callback](/home/sasha/linux-
  cve/drivers/net/phy/sfp.c:2677) · [LOS decision](/home/sasha/linux-
  cve/drivers/net/phy/sfp.c:2153) · [Phylink
  callback](/home/sasha/linux-cve/drivers/net/phy/phylink.c:3924)
- **Phase 6.** Checked `HEAD`, the Makefile version, local entries, path
  history, and the diff against the upstream parent. Ran both apply
  checks. Applied the patch to a temporary copy and compiled `sfp.o`
  against the checkout’s prepared x86-64 headers with SFP and PHYLINK
  enabled for that compilation. This was an object build; runtime
  verification is limited to the author’s reported test.
- **Phase 7.** Read the SFP and Ethernet PHY maintainer entries, SFP
  Kconfig and Makefile, and the latest 20 non-merge PHY commits. [SFP
  maintainership](/home/sasha/linux-cve/MAINTAINERS:24913) · [SFP
  configuration](/home/sasha/linux-cve/drivers/net/phy/Kconfig:73)
- **Phase 8.** Cross-checked the author’s offline-configuration account
  against both the startup wait and established-link down transition.
  Hardware behavior on the ZNID-GPON-2311NA and HSGQ-XPON-Stick,
  affected-user counts, and software-only triggering remain
  **unverified**. [Link-state transitions](/home/sasha/linux-
  cve/drivers/net/phy/sfp.c:2990)
- **Phase 9.** Compared the verified scope, test coverage, hardware
  impact, and apply results with the acceptance criteria in the
  checkout’s stable rules.

**YES**

 drivers/net/phy/sfp.c | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/drivers/net/phy/sfp.c b/drivers/net/phy/sfp.c
index 6bbb02117217a..96361584791b4 100644
--- a/drivers/net/phy/sfp.c
+++ b/drivers/net/phy/sfp.c
@@ -594,17 +594,17 @@ static const struct sfp_quirk sfp_quirks[] = {
 	// can operate at 2500base-X, but reports 1000BASE-LX / 1300MBd in its
 	// EEPROM
 	SFP_QUIRK("Hisense-Leox", "LXT-010S-H", sfp_quirk_2500basex,
-		  sfp_fixup_ignore_tx_fault),
+		  sfp_fixup_ignore_tx_fault_and_los),
 
 	// Hisense ZNID-GPON-2311NA can operate at 2500base-X, but reports
 	// 1000BASE-LX / 1300MBd in its EEPROM
 	SFP_QUIRK("Hisense", "ZNID-GPON-2311NA", sfp_quirk_2500basex,
-		  sfp_fixup_ignore_tx_fault),
+		  sfp_fixup_ignore_tx_fault_and_los),
 
 	// HSGQ HSGQ-XPON-Stick can operate at 2500base-X, but reports
 	// 1000BASE-LX / 1300MBd in its EEPROM
 	SFP_QUIRK("HSGQ", "HSGQ-XPON-Stick", sfp_quirk_2500basex,
-		  sfp_fixup_ignore_tx_fault),
+		  sfp_fixup_ignore_tx_fault_and_los),
 
 	// Lantech 8330-262D-E and 8330-265D can operate at 2500base-X, but
 	// incorrectly report 2500MBd NRZ in their EEPROM.
-- 
2.53.0

