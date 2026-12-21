Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797873401;
	b=LDBqPzrtAUitYIshRdYWUUeY2e6OL0HIGUfqiMoHYH/0x66NvXX47sbAog842HBmDNV8
	 kck6PSuICvzYdjqtLGL7hH3TXn8g2o4PvB9+4WQH/L0q3qo8KN1kukxpXMMlG/u67Dno1
	 s+lXr+cd4MVbY5lU8H1Mo5gfhUtGvRfSTlF8FD3fkKbUiV+HgfwvpAcpsOZNo47+DBjjZ
	 8UuhLP+5rP3mwdJvZUCTOQKJ9uNA3feIDGxddFOlAyrTmjsnREn1lPiBqLaN63MH49ESD
	 EiXAZ7sDHLMxaQwgG9bMG7HKRpP6cp8WmfmPpv5HB/8LyRnwYKZ7mRWKn9FJnabfmbg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797873401;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=lIzskb97XTIM+RStIlA576CBX/RG1tUNbhgyqNvm8s8=;
	b=oGo6zJf5nlxa7iLA0zPjdQK7lQcXrnIcIqbqRO8oSZWF7y9VJdmTLiqgBA4gIhGUwXHS
	 pYVzAhhclw1ngeVU6yezp54K551dEP3BanV3taqKARuWxwAMDL4qXNPMCOE5gAAHDKMSi
	 8dBrTD+i4P1T5HfFySimN7MSEqksG+FuKEjgwXO2Ld8WgDxZMLcjWSzWcla8kPon/T981
	 2iPJQkZykaKXrsvpMBsajdHUtM/wybgur48+4xBuIEqA63hzXhLk22Z8t9Zp8ly7d/wXN
	 3W3NX0wnbzfws5wTqKRDTQTxXW9mV+mAF7ieU6MIVtO4pfDpGkjM/HRebw5UNu7f0Qg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bjo0ml9z;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C8DD6606E11A;
	Mon, 21 Dec 2026 17:16:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bjo0ml9z
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 261A31F000E8;
	Mon, 21 Dec 2026 17:16:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797873401;
	bh=lIzskb97XTIM+RStIlA576CBX/RG1tUNbhgyqNvm8s8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=bjo0ml9zrCpZkkGAo+KgGgMIyiC/IEDlO2chgyasiCLSCfMTAp+Y14X25z8d4hmPg
	 XMdZSx4RwWNLVNIwr3PLESFCb68kBj+ePK2Oc8riCrjRMZV+gE8AsEzigIBf/DJCc/
	 PAvB/89MgfEBKA9Mk+DzkoOj6dp9uUJoHdX/oMH1FszkAcGGZlWDnwRx5klswmPMbK
	 U3ESOcDxkR3udEbR66q7/yxVm4+DwRyYlwh+S0x+b0Y7YdmdvPqplmbWMpDSlcUxAZ
	 XMrvIpr8INRjd2Z3XHpP3N+arNPj1md3Egwe+TjmKaHq0eEdjS77S40QErGFqxn0aI
	 v/Rm1QRdU/JDQ==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Markus Stockhausen <markus.stockhausen@gmx.de>,
	Andrew Lunn <andrew@lunn.ch>,
	Jakub Kicinski <kuba@kernel.org>,
	Sasha Levin <sashal@kernel.org>,
	hkallweit1@gmail.com,
	davem@davemloft.net,
	edumazet@google.com,
	pabeni@redhat.com,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3] net: mdio: realtek-rtl9300: suppress sysfs bind/unbind attributes
Date: Mon, 21 Dec 2026 11:50:25 -0500
Message-ID: <20261221171316.1184659-110-sashal@kernel.org>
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

From: Markus Stockhausen <markus.stockhausen@gmx.de>

[ Upstream commit fe7a07ff5194e3b0168ca65c5e0ebde689eb73a9 ]

The Realtek MDIO driver relies on devm managed resources for lifetime
management and allocates its internal central controller structure
otto_emdio_priv via devm_kzalloc(). This can lead to a use-after-free
in the following sitauation:

- If the driver is removed or unbound via sysfs the controller devm
  cleanup is triggered immediately. A corrupt devicetree might produce
  a load failure and a cleanup too.
- However the MDIO buses are allocated with devm_mdiobus_alloc_size()
  and are reference counted. So if a MAC driver still holds a reference
  to a PHY device on the bus, the mii_bus will remain alive.
- Any action that is run for the buses afterwards still relies on the
  availability of the central priv structure. This will access already
  freed memory.

There are multiple mitigations to choose from

- Clone all controller->priv data into the bus->priv structure.
- disable sysfs bind/unbind attributes
- Check for "bus->state != MDIOBUS_REGISTERED" in all callbacks

This SoC-integrated MDIO controller cannot be physically hot-plugged
and manual unbinding gives no benefit. The driver is usually
integrated into the kernel and not loaded as a module. Avoid a
complex driver rewrite (data duplication) for now and set
suppress_bind_attrs to true to prevent unbinding via sysfs. This
mitigates issues for the known use cases.

Signed-off-by: Markus Stockhausen <markus.stockhausen@gmx.de>
Reviewed-by: Andrew Lunn <andrew@lunn.ch>
Link: https://patch.msgid.link/20260831143439.2404484-7-markus.stockhausen@gmx.de
Signed-off-by: Jakub Kicinski <kuba@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

The one-line `suppress_bind_attrs` change should be applied to this
7.3.6 tree. It closes a real use-after-free on sysfs unbind of the
RTL9300 MDIO driver, and the buggy lifetime pattern is already in this
checkout.

## Phase 1: Commit message forensics

**Step 1.1**
Record: [net: mdio: realtek-rtl9300] [suppress] [turn off sysfs
bind/unbind for the Otto MDIO platform driver]. The verb is not "fix",
but the body describes a use-after-free.

**Step 1.2**
Record: Tags in the applied commit: `Reviewed-by: Andrew Lunn
<andrew@lunn.ch>`, `Link: https://patch.msgid.link/20260831143439.240448
4-7-markus.stockhausen@gmx.de`, `Signed-off-by: Markus Stockhausen`,
`Signed-off-by: Jakub Kicinski`. No `Reported-by`, no syzbot, no
`Tested-by`, no `Cc: stable`. The original mailing-list copy of this
same text also carries `Fixes: 24e31e4747698 ("net: mdio: Add RTL9300
MDIO driver")`. That tag is absent from the candidate text presented
here.

**Step 1.3**
Record: `otto_emdio_priv` is allocated with `devm_kzalloc()`. Sysfs
unbind (and a failed probe) runs devm cleanup immediately. MDIO buses
come from `devm_mdiobus_alloc_size()` and stay alive if a MAC still
holds a PHY. Later bus operations dereference the freed controller
private data. Symptom is a use-after-free, not a logged oops in the
message. No affected-version range is stated. The author treats
`suppress_bind_attrs` as a mitigation, and lists stronger alternatives
(copy priv into each bus, or reject callbacks when `bus->state !=
MDIOBUS_REGISTERED`).

**Step 1.4**
Record: This is a bug fix written as a mitigation. "suppress" plus the
use-after-free description is the whole point of the change.

## Phase 2: Diff analysis

**Step 2.1**
Record: One file, `drivers/net/mdio/mdio-realtek-rtl9300.c`, one line
added in `otto_emdio_driver.driver`. Scope is a single-file surgical
change.

**Step 2.2**
Record: Before, the platform driver exposes sysfs `bind` and `unbind`.
After, `suppress_bind_attrs = true` skips those attributes
(`drivers/base/bus.c` only calls `add_bind_files()` when the flag is
clear). Normal probe, MDIO read/write, and module unload are unchanged.
`really_probe()` also skips `CONFIG_DEBUG_TEST_DRIVER_REMOVE` when the
flag is set.

**Step 2.3**
Record: [use-after-free / lifetime] [MDIO bus objects are refcounted and
can outlive the devm-managed `otto_emdio_priv` they point at. The patch
does not free that pointer safely. It removes the sysfs unbind trigger.]

In this tree the lifetime bug is present:

- `otto_emdio_probe()` allocates `priv` with `devm_kzalloc()` and has no
  `remove` callback.
- `otto_emdio_probe_one()` stores `chan->priv = priv` in memory owned by
  the `mii_bus`.
- `otto_emdio_read_c22()` / `write_c22()` / `read_c45()` / `write_c45()`
  call `otto_emdio_bus_to_priv()` and take `priv->lock` with no
  `bus->state` check.
- `__mdiobus_read()` calls `bus->read` with no state check.
- `mdiobus_free()` only `put_device()`s the bus. A PHY that is still
  referenced keeps the bus, because `device_add()` holds the parent and
  that reference is dropped only in device release.
- `phy_attach_direct()` does `get_device()` on the PHY and sets
  `dev->phydev`. `phy_remove()` cancels the state machine and does not
  call `phy_detach()`, so the netdev keeps the PHY.
- Devres runs in reverse order, so bus unregister/free happens before
  `priv` is freed. A later `phy_mii_ioctl()` `SIOCGMIIREG` path calls
  `mdiobus_read()` on that bus and touches freed memory.

**Step 2.4**
Record: The line is obviously correct and is the usual driver-core way
to mark a non-removable SoC device. Regression risk is limited to losing
manual bind/unbind. It does not fix module removal or a probe that fails
after a bus has already been registered and an external PHY reference
has been taken. The author says those are outside the known cases: the
controller is not hot-pluggable, and the driver is usually built-in.
`phy_attach_direct()` also `try_module_get()`s a different bus owner,
which blocks `rmmod` while a PHY from another module is attached.

## Phase 3: Git history

**Step 3.1**
Record: `priv = devm_kzalloc()` and the platform driver skeleton come
from `24e31e4747698` ("net: mdio: Add RTL9300 MDIO driver", 2025-04-10,
Chris Packham). That commit is an ancestor of HEAD. Later commits in
this file refactor register access and add RTL931x; they do not add a
remove path or `suppress_bind_attrs`.

**Step 3.2**
Record: The mailing-list patch has `Fixes: 24e31e4747698`. `git merge-
base --is-ancestor 24e31e4747698 HEAD` succeeds. That commit introduced
this driver and the devm lifetime pattern. No intermediate fix for
unbind is in this file's history.

**Step 3.3**
Record: Recent history on this file is Markus Stockhausen's RTL9300/931x
refactor (May–June 2026) plus `89a8a1eef2d44` (RTL931x C22 page
selection). None of those commits is a prerequisite for this one line.
The change is standalone, even though it was sent as part of a larger
series.

**Step 3.4**
Record: Markus Stockhausen is the main recent author of this driver (15
commits on `drivers/net/mdio/` in this tree). Andrew Lunn, the MDIO
maintainer, reviewed the applied commit. Jakub Kicinski applied it.

**Step 3.5**
Record: No new helper or structure is required. `suppress_bind_attrs`
exists in `include/linux/device/driver.h` in this tree. The patch can be
applied on its own.

## Phase 4: Mailing list

`b4 dig` needs a commit that is in the local repository, and
lore.kernel.org returned an Anubis challenge. The thread was read from
MARC.

**Step 4.1**
Record: Cover letter and patch are on linux-netdev. Cover:
https://marc.info/?l=linux-netdev&m=178820553233342 (2026-08-31, `[PATCH
net-next v15 00/13]`). This change is "net: mdio: realtek-rtl9300:
suppress sysfs bind/unbind attributes" in that series. The series went
through v1–v15 while adding RTL838x/RTL839x support. The unbind problem
showed up in review: v8 tried to keep `priv` alive until the last bus
was released; v11 dropped that as too complex and switched to
`suppress_bind_attrs`; v13 reworded the text to say the mitigation is
enough for now; v14 added the `Fixes:` tag. The submitted v15 diff
matches the candidate. No NAK is visible in the cover-letter changelog.

**Step 4.2**
Record: The series was sent to netdev and reviewed by Andrew Lunn across
revisions (his comments are in the cover-letter changelog). The applied
commit carries his `Reviewed-by`. The individual v15 mail body retrieved
from MARC does not yet contain that trailer; it was recorded on the
applied commit. Jakub Kicinski's `Signed-off-by` is the maintainer
apply.

**Step 4.3**
Record: There is no bugzilla, syzbot, or user crash report. The use-
after-free was found during review of the net-next series (changelog
credits Sashiko). Severity in the writeup is a use-after-free if the
driver is unbound while a MAC still holds a PHY.

**Step 4.4**
Record: The other 12 patches add RTL83xx support, polling, page
tracking, and PHY attach/detach hooks. They are feature work and are not
needed for this line. This patch's `Fixes:` target is the original
driver, which is already in 7.3.6.

**Step 4.5**
Record: No stable-list discussion was retrieved. Lore search was
blocked. Nothing in the netdev cover letter says the patch should be
kept out of stable.

## Phase 5: Code semantic analysis

**Step 5.1**
Record: The only modified function-level object is the
`otto_emdio_driver` initializer. No function body changes.

**Step 5.2**
Record: `module_platform_driver()` registers it. Unbind is reached from
sysfs `unbind` (`drivers/base/bus.c`) and from
`CONFIG_DEBUG_TEST_DRIVER_REMOVE` in `really_probe()`
(`drivers/base/dd.c`). Callers of the vulnerable bus ops are phylib:
`mdiobus_read()` / `mdiobus_c45_read()`, including `phy_read()` and
`phy_mii_ioctl()`.

**Step 5.3**
Record: After the flag is set, driver core simply omits the bind/unbind
sysfs files. No new callees.

**Step 5.4**
Record: Reachable from userspace. Root can write the platform device
name to `/sys/bus/platform/drivers/mdio-rtl9300/unbind` while a switch
port netdev still has `phydev` set. A later `SIOCGMIIREG` ioctl reads
the bus. Unprivileged users cannot unbind the driver.

**Step 5.5**
Record: No other MDIO driver under `drivers/net/mdio/` sets
`suppress_bind_attrs` in this tree. The same devm-priv-versus-
refcounted-bus pattern is specific to this driver's `chan->priv`
pointer.

## Phase 6: This tree

**Step 6.1**
Record: `git describe HEAD` is `v7.3.6` (`VERSION = 7`, `PATCHLEVEL =
3`, `SUBLEVEL = 6`, tagged 2026-11-23). `drivers/net/mdio/mdio-realtek-
rtl9300.c` exists. `suppress_bind_attrs` is not set. The use-after-free
pattern has been here since the driver was added in 2025, well before
v7.3 (2026-10-18).

**Step 6.2**
Record: Clean apply with a line offset. The upstream hunk is around line
827; this file has the same `otto_emdio_9310_info` / `otto_emdio_ids` /
`otto_emdio_driver` block at lines 727–765. No conflicting local change.

**Step 6.3**
Record: `git log --grep='suppress_bind' -- drivers/net/mdio/
drivers/net/phy/` found nothing. This bug is not already fixed here.

## Phase 7: Subsystem

**Step 7.1**
Record: [networking / MDIO, `drivers/net/mdio`] [PERIPHERAL].
`MDIO_REALTEK_RTL9300` depends on `MACH_REALTEK_RTL || COMPILE_TEST`.
Users are RTL9300/9310 switch SoCs.

**Step 7.2**
Record: The file is actively reworked (about 30 commits since the driver
was added, mostly 2026). The lifetime bug is original, not an accident
of last month's refactor.

## Phase 8: Impact and risk

**Step 8.1**
Record: Driver-specific. Only systems that bind `realtek,rtl9301-mdio`
or `realtek,rtl9311-mdio`.

**Step 8.2**
Record: Trigger is root unbinding `mdio-rtl9300` through sysfs while a
MAC holds a PHY, or a debug kernel with
`CONFIG_DEBUG_TEST_DRIVER_REMOVE`. Ordinary traffic does not hit it.
Unprivileged users cannot trigger it.

**Step 8.3**
Record: [use-after-free in MDIO read/write, mutex and regmap on freed
`otto_emdio_priv`] [HIGH]. That is an oops if the path is taken. It is
not a default-boot crash.

**Step 8.4**
Record: Benefit is closing a real oops on a supported unbind interface
for hardware that cannot be hot-unplugged. Risk is one boolean in the
driver initializer. Benefit outweighs risk.

## Phase 9: Synthesis

**Step 9.1**
For: use-after-free on a concrete sysfs operation; one line; `Fixes:`
target is in this tree; context matches; MDIO maintainer reviewed it;
netdev maintainer applied it; failure mode is an oops.

Against: no user or syzbot report; the author calls it a mitigation and
left probe-failure and a full lifetime rewrite unfixed; the patch rode
along in a net-next feature series; only root can hit the path this
change closes.

Unresolved: lore itself could not be fetched (Anubis). Andrew Lunn's
review mail was not retrieved separately; his `Reviewed-by` is taken
from the applied commit message. No stable-list thread was found.

**Step 9.2**
1. Obviously correct and tested? PASS. One boolean, standard driver-core
   flag, maintainer review. No runtime test report is in the message.
2. Fixes a real bug that affects users? PASS. Sysfs unbind of a bound
   MDIO controller frees `priv` while phylib can still call `bus->read`.
3. Important issue? PASS. Use-after-free, severity high, root-triggered,
   narrow hardware.
4. Small and contained? PASS. One line, one driver.
5. No new features or APIs? PASS. It removes a userspace unbind
   interface that the driver cannot implement safely.
6. Can apply to this tree? PASS. Same driver struct, bug present, no
   missing dependency.

**Step 9.3**
Record: Not a device-ID, quirk-table, DT, build, or documentation
exception. It qualifies as a normal bug fix.

**Step 9.4**
This tree still has the broken lifetime. The patch is the small,
contained way to stop the unbind path that actually reaches it. The rest
of the v15 series should not come with it.

## Verification

- [Phase 1] Parsed the candidate subject and body. Tags present:
  Reviewed-by Andrew Lunn, Link to `20260831143439.2404484-7`, SOB
  Markus Stockhausen and Jakub Kicinski. No Reported-by, syzbot, Tested-
  by, or Cc: stable.
- [Phase 1] MARC copy of that patch (`m=178821427442201`) matches the
  body and the one-line diff, and includes `Fixes: 24e31e4747698`.
- [Phase 2] Local driver: `devm_kzalloc` of `priv` at line 667,
  `chan->priv = priv` at line 547, bus ops at lines 381–428, no
  `.remove`, no `suppress_bind_attrs`.
- [Phase 2] `mdiobus_free()` is `put_device()` (`mdio_bus_provider.c`);
  `devm_mdiobus_*` release order is unregister then free
  (`mdio_devres.c`).
- [Phase 2] `phy_remove()` does not call `phy_detach()`;
  `phy_attach_direct()` does `get_device()` and sets `dev->phydev`.
  `phy_mii_ioctl()` `SIOCGMIIREG` calls `mdiobus_read()` with no bus-
  state check.
- [Phase 2] `bus.c` skips bind/unbind files when `suppress_bind_attrs`
  is set. `really_probe()` skips test-remove when the flag is set.
- [Phase 3] `git blame` on the probe allocation and driver struct:
  introduced by `24e31e4747698` (2025-04-10). `git merge-base --is-
  ancestor 24e31e4747698 HEAD` is true.
- [Phase 3] `git log --oneline -30 -- drivers/net/mdio/mdio-realtek-
  rtl9300.c` shows no prior unbind fix. Author log shows Markus
  Stockhausen as the recent driver author.
- [Phase 4] MARC cover letter `m=178820553233342`: net-next v15 of 13,
  changelog v8 lifetime fix, v11 switch to `suppress_bind_attrs`, v14
  `Fixes:` tag. Lore and patchwork fetches returned 403 (Anubis). `b4
  dig` was not usable: the commit is not in this repository.
- [Phase 5] Call path checked in `mdio_bus.c`, `phy.c`, and
  `include/linux/phy.h` (`phy_read` -> `mdiobus_read`).
- [Phase 6] `git describe HEAD` is `v7.3.6`. Makefile is 7.3.6. Driver
  struct at lines 759–765 matches the hunk context. `git log
  --grep=suppress_bind` on the MDIO/PHY directories is empty.
- [Phase 7] `MDIO_REALTEK_RTL9300` is `tristate`, depends on
  `MACH_REALTEK_RTL || COMPILE_TEST`.
- [Phase 8] Failure mode is a use-after-free on root sysfs unbind, not a
  default boot path.
- UNVERIFIED: The separate mail where Andrew Lunn added `Reviewed-by`
  was not fetched. No stable@vger archive hit was retrieved.

**YES**

 drivers/net/mdio/mdio-realtek-rtl9300.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/net/mdio/mdio-realtek-rtl9300.c b/drivers/net/mdio/mdio-realtek-rtl9300.c
index 9ce2b78075320..7ff82cfacfe09 100644
--- a/drivers/net/mdio/mdio-realtek-rtl9300.c
+++ b/drivers/net/mdio/mdio-realtek-rtl9300.c
@@ -761,6 +761,7 @@ static struct platform_driver otto_emdio_driver = {
 	.driver = {
 		.name = "mdio-rtl9300",
 		.of_match_table = otto_emdio_ids,
+		.suppress_bind_attrs = true,
 	},
 };
 
-- 
2.53.0

