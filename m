Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797873415;
	b=HvF7JWyv+DhQ29Lq/VLSR4CGZPdeIu30FZeRxq7Bdp+kqdbINbUthshRpnzNYRStCui4
	 UYD2jGWm1QqvHQKuxYBq6lvdkB2eqO8umfnZlElDIuq9q8KoNIaB+XU33S3FVlzSlsFlT
	 zI85n99e6NgYdBHb258IuSSPjwG7vUXY0MsiYwMj9RmKDLv8AzvicZ10K6YKQcKL8HPWW
	 dY5LnZLlQVMdL2TFExA5N6rVYp9s47qSTGmsiT/XWaUnzamezGjBd/ScxXyVjOmMmWJFz
	 mLBg2g86o7o4T8AmqbJHMaI2cumMTYh0cL69InIu6LKeICj6t35QJmIszxdG0mMbP7A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797873415;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:X-stable:
	 X-Patchwork-Hint:X-stable-base:Content-Transfer-Encoding;
	bh=q/31VFULZSBxz2zzvfWcJC8ytnMuUKrtTKYH9e7YPv4=;
	b=SBvzeCY6VwzPQzThlXwymv+87TaPubHQc6jCJc9ob+PgfaKWeWcZnvapFmEtsqgCI7yS
	 n9gYFK8GCMhA3QRYXMg0e7qkBTAOMX+t/MHIpMFQgbGOB1IQZk3jpkoTttFYa5J1EtRmj
	 npPo7sl9mKoWh2Yl7AkKX0NZTmrJMatOw7yhZBUdiTezUnuGKUXiMprY41RzS1gqCVERf
	 SmJFPKsU13oGU9TLOHGOxCwPlBaWzOgct6hWf9kyfBH7jSopCTpxL98dfz4l9h/teN6Li
	 aDhpiAI0LhDje3VWSicJ6q/ibWl84XPDDNe8qumgacRo252fFHxKMeK+zd+ILgLJmZQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OWpsXZHe;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9F357607B8EF;
	Mon, 21 Dec 2026 17:16:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OWpsXZHe
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AFEFC1F000D9;
	Mon, 21 Dec 2026 17:16:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797873415;
	bh=q/31VFULZSBxz2zzvfWcJC8ytnMuUKrtTKYH9e7YPv4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=OWpsXZHevQ5hfEGZkGVod+SRO3qYxyU8nVCfwT8LAqd7yw+mRN3UWgxh/EQVBKsh/
	 13STtIw01bb/3lrHjd/5PP9Slx0WERRYLkjCAyhQtT+BVEmmigXuuHoGOe1zb6KJDw
	 kFkZQ0QiNtRAO9fTx30Ep3Uo2MpfqS/AmZdSwgKT+mO02gD+NMUh4vJHRmHC5u45ll
	 3+Lv2Pjdp4BMp/O4s9+oGo7fR5h7BEI6kO6QKCN/v6clO3lEdCkT0UC7SCV/pc8VKJ
	 gemmVbauTq6ypHardrHLHJu4qEhXllUHgHo2tACzIRRw3Wpc4hIgOidOrkAAGtPW5U
	 A97eO4ByBKo3g==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Kim Wooseok <5mghybrid@khu.ac.kr>,
	Nicolai Buchwitz <nb@tipi-net.de>,
	=?UTF-8?q?Th=C3=A9o=20Lebrun?= <theo.lebrun@bootlin.com>,
	Jakub Kicinski <kuba@kernel.org>,
	Sasha Levin <sashal@kernel.org>,
	nicolas.ferre@microchip.com,
	claudiu.beznea@microchip.com,
	davem@davemloft.net,
	edumazet@google.com,
	pabeni@redhat.com,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3] net: macb: Preserve timestamp settings on rejected requests
Date: Mon, 21 Dec 2026 11:50:31 -0500
Message-ID: <20261221171316.1184659-116-sashal@kernel.org>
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

From: Kim Wooseok <5mghybrid@khu.ac.kr>

[ Upstream commit 381cb968fa89bccbb20c324f0793eeced9fdbad4 ]

gem_set_hwtst() can reject a request after changing the TX one-step
setting, because it programs the TX mode before checking the RX
filter. The call returns -ERANGE, but the hardware may no longer match
the cached configuration.

Validate both settings first and keep the adjusted RX filter local
until validation succeeds. Then apply the register settings and update
the configuration. A rejected request now leaves the hardware, the
caller's settings and the cached configuration unchanged.

Protect the NCR read-modify-write with bp->lock, keeping the descriptor
writes and cache update in the same section. With the register writes
now in the setter, remove gem_ptp_set_one_step_sync() and
gem_ptp_set_ts_mode().

Reviewed-by: Nicolai Buchwitz <nb@tipi-net.de>
Reviewed-by: Théo Lebrun <theo.lebrun@bootlin.com>
Tested-by: Nicolai Buchwitz <nb@tipi-net.de>
Signed-off-by: Kim Wooseok <5mghybrid@khu.ac.kr>
Link: https://patch.msgid.link/20260923-macb-hwtstamp-rework-v2-1-75c909b2676d@khu.ac.kr
Signed-off-by: Jakub Kicinski <kuba@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

**Backport `381cb968fa89` to the checked-out Linux v7.3.6 tree.** A
rejected timestamp request can change how the Cadence GEM timestamps
outgoing PTP Sync packets while the driver continues to report the
previous mode. That violates the documented `-ERANGE` behavior. The
author observed the register change on hardware, the local file exactly
matches the patch’s preimage, and the modified object builds against
this checkout. [Timestamping contract](/home/sasha/linux-
cve/Documentation/networking/timestamping.rst:566) · [Hardware report](h
ttps://lore.kernel.org/netdev/178911388592.25348.177462085059763031.macb
-plaintext-resend-cover@khu.ac.kr/)

## Phase 1 — Commit message

| Step | Record: |
|---|---|
| 1.1 Subject | Subsystem `net: macb`, verb **Preserve**. The stated
intent is to keep a failed hardware-timestamp configuration request from
changing the active settings. |
| 1.2 Tags | `Reviewed-by` Nicolai Buchwitz `<nb@tipi-net.de>` and Théo
Lebrun `<theo.lebrun@bootlin.com>`. `Tested-by` Nicolai Buchwitz
`<nb@tipi-net.de>`. `Signed-off-by` Kim Wooseok `<5mghybrid@khu.ac.kr>`
and Jakub Kicinski `<kuba@kernel.org>`. The sixth trailer is the [patch
link](https://patch.msgid.link/20260923-macb-hwtstamp-
rework-v2-1-75c909b2676d@khu.ac.kr). |
| 1.3 Body | `gem_set_hwtst()` programs the TX one-step bit before
validating the RX filter. RX rejection then returns `-ERANGE` before
updating the cache. The message describes a hardware/software
configuration mismatch and gives no affected version or crash trace. |
| 1.4 Hidden fix | The failure is explicit. Removing two helpers lets
the setter finish validation before performing any register write. That
ordering has standalone value. |

## Phase 2 — Diff analysis

| Step | Record: |
|---|---|
| 2.1 Inventory | One file, `drivers/net/ethernet/cadence/macb_ptp.c`,
**25 insertions and 34 deletions**. The patch changes `gem_set_hwtst()`
and removes its private helpers `gem_ptp_set_one_step_sync()` and
`gem_ptp_set_ts_mode()`. |
| 2.2 Hunk behavior | **1.** Removes the descriptor-mode helper, which
wrote two registers and always returned zero. **2.** Removes the
immediate one-step register writer and introduces local RX and NCR
state. **3.** TX validation computes the `OSSMODE` mask and value.
**4.** RX validation computes the filter and `SRTSM` locally. On success
the setter locks `bp->lock`, updates NCR as needed, writes both
descriptor controls, publishes the adjusted filter and cache, and
unlocks. Unsupported RX returns before those operations. |
| 2.3 Mechanism | This is a partial hardware update on a configuration
error path. Previously, that path could also overwrite the **kernel
caller’s** `rx_filter` with `NONE`. The ioctl wrapper returns on error
before copying the configuration back to userspace. [Local
setter](/home/sasha/linux-
cve/drivers/net/ethernet/cadence/macb_ptp.c:423) · [Ioctl copy-
back](/home/sasha/linux-cve/net/core/dev_ioctl.c:425) |
| 2.4 Quality | Both validation switches finish before the first
hardware write. The critical section contains register access and
assignments, and takes no second lock. In a comparison using the actual
old and new setter bodies with mocked registers, all **168 accepted
cases** produced identical final settings. All **696 rejected cases**
preserved the patched register state, caller configuration, and cache,
with zero register writes. |

## Phase 3 — Git history

| Step | Record: |
|---|---|
| 3.1 Blame | `ab91f0a9b5f4` (“net: macb: Add hardware PTP support”)
introduced the one-step write before RX validation. It is an ancestor of
local `HEAD` and `v4.13-rc1`, and is absent from `v4.12`. The ordering
therefore dates to v4.13. |
| 3.2 Introducing commit | The commit object has no `Fixes` trailer. The
archived submission identifies `ab91f0a9b5f4`, and its source confirms
the attribution. Later, `5cebb40bc955` added the clearing of one-step
mode for ordinary TX timestamping. `202cb220026e` introduced the current
separate kernel request and cache assignment. Both retained the faulty
ordering. [Archived
submission](https://lore.kernel.org/netdev/20260923-macb-hwtstamp-
rework-v2-1-75c909b2676d@khu.ac.kr/) |
| 3.3 File history | Recent local changes include `9ca4ba242591` for PTP
timestamp read ordering and `e1406330d70e` for clock initialization.
Neither fixes request rejection. The candidate is patch 1 of a three-
patch series and works independently. |
| 3.4 Author | The path-limited author search found Kim Wooseok’s three
related patches in upstream history and no earlier Cadence commit by
that name in local `HEAD`. The listed MACB maintainer, Théo Lebrun,
reviewed this patch. [MAINTAINERS](/home/sasha/linux-
cve/MAINTAINERS:4304) |
| 3.5 Prerequisites | The local tree has the callback signature,
capability check, register definitions, and initialized `bp->lock` used
by the change. No prerequisite commit or source adjustment is needed. |

## Phase 4 — Mailing-list investigation

| Step | Record: |
|---|---|
| 4.1 Discussion and revisions | `b4 dig` matched v2 by exact patch ID.
`-a` listed v2 only, but its cover letter linked v1. I read both and the
earlier two-patch submission. Lebrun proposed validating both fields
before programming NCR. Buchwitz requested declaration ordering, and
Lebrun requested explicit TX cases. V2 incorporated both. A separate TX-
off behavior change was dropped after review. The v2 automated review
questioned the coverage of `bp->lock`, addressed in Phase 5. I found no
human NAK of the rejected-request fix. [Earlier design review](https://l
ore.kernel.org/netdev/DLL0PZY25HAD.1RWXC61P3MZRV@bootlin.com/) · [V2
cover letter](https://lore.kernel.org/netdev/20260923-macb-hwtstamp-
rework-v2-0-75c909b2676d@khu.ac.kr/) · [Locking review](https://lore.ker
nel.org/netdev/179028444580.2160803.8225052097255780320@kernel.org/) |
| 4.2 Reviewers | `b4 dig -w` confirmed recipients included MACB
maintainer Lebrun, reviewer Conor Dooley, PTP maintainer Richard
Cochran, the networking maintainers, `netdev`, and `linux-kernel`.
Buchwitz and Lebrun supplied reviews. Buchwitz also reported series
testing on a Raspberry Pi CM5. [Independent test report](https://lore.ke
rnel.org/netdev/1130cfbd992c343c4cc32d08b9bad662@tipi-net.de/) |
| 4.3 Bug report | The author reported that rejected requests on a
Raspberry Pi 5 changed `OSSMODE` **in both directions**. With the fix,
the same requests preserved the full NCR and the saved settings. This
establishes one firsthand reporter. The CM5 testing provides independent
validation. [Board results](https://lore.kernel.org/netdev/178911388592.
25348.177462085059763031.macb-plaintext-resend-cover@khu.ac.kr/) |
| 4.4 Series | `059a5a238c22` handles accepted PTPv1 Sync/Delay_Req
filters. `7ca3702d40d9` clears `SRTSM` when leaving PTPv2. Both follow
the candidate and address successful configuration changes. Neither is
required to preserve state on rejection. [Series
breakdown](https://lore.kernel.org/netdev/20260923-macb-hwtstamp-
rework-v2-0-75c909b2676d@khu.ac.kr/) |
| 4.5 Stable discussion | The stable-list search returned older release
announcements. I found no reviewer nomination, objection, or stable-
specific rationale for this fix in the retrieved material. The decision
rests on the local code and hardware evidence. |

## Phase 5 — Code semantics and reachability

| Step | Record: |
|---|---|
| 5.1 Functions | `gem_set_hwtst()` is the changed entry point. Its two
removed helpers were private to this file. `gem_get_hwtst()` is relevant
because it returns `bp->tstamp_config`. |
| 5.2 Callers | `gem_ptp_info.set_hwtst` points to `gem_set_hwtst()`.
The driver’s `ndo_hwtstamp_set` callback, `macb_hwtstamp_set()`,
dispatches through that pointer after checking the interface is running
and has PTP operations. The two removed helpers had only this setter as
a caller. [PTP operations](/home/sasha/linux-
cve/drivers/net/ethernet/cadence/macb_main.c:3810) · [Driver
callback](/home/sasha/linux-
cve/drivers/net/ethernet/cadence/macb_main.c:4228) |
| 5.3 Callees | The setter checks `macb_dma_ptp()`. Its hardware
operations resolve to register reads and writes for `NCR`, `TXBDCTRL`,
and `RXBDCTRL`. The new lock also protects the NCR update in the normal
transmit path, so those two writers now serialize. [Register
accessors](/home/sasha/linux-
cve/drivers/net/ethernet/cadence/macb.h:821) · [Transmit
path](/home/sasha/linux-
cve/drivers/net/ethernet/cadence/macb_main.c:2587) |
| 5.4 Userspace reachability | `SIOCSHWTSTAMP` reaches
`dev_set_hwtstamp()`, generic validation, `dev_set_hwtstamp_phylib()`,
the MACB callback, and the GEM setter when the MAC is the timestamp
provider. Generic validation accepts `HWTSTAMP_FILTER_NTP_ALL`, which
GEM rejects. The ethtool timestamp-configuration setter also reaches the
same dispatch. Both userspace setters require `CAP_NET_ADMIN` in the
relevant namespace. [Generic validator](/home/sasha/linux-
cve/net/core/dev_ioctl.c:189) · [Ioctl permission
check](/home/sasha/linux-cve/net/core/dev_ioctl.c:801) · [Ethtool
setter](/home/sasha/linux-cve/net/ethtool/tsconfig.c:403) · [Netlink
permission](/home/sasha/linux-cve/net/ethtool/netlink.c:1539) |
| 5.5 Similar patterns | The review’s locking caveat is supported by
local code. `macb_mac_link_up()` updates NCR after releasing `bp->lock`,
and the HRESP error worker updates NCR without that lock. This limits
serialization with those paths. The rejected-request guarantee still
holds because the patched setter performs zero writes on rejection.
[Link-up NCR update](/home/sasha/linux-
cve/drivers/net/ethernet/cadence/macb_main.c:935) · [HRESP
worker](/home/sasha/linux-
cve/drivers/net/ethernet/cadence/macb_main.c:1993) |

## Phase 6 — Local applicability

| Step | Record: |
|---|---|
| 6.1 Bug present | `git describe HEAD` returned **v7.3.6**, commit
`1a0388846138`. The checked-out setter changes `OSSMODE` at lines 427 or
431, can reject RX at line 466, and updates its cache only at line 469.
[Checked-out source](/home/sasha/linux-
cve/drivers/net/ethernet/cadence/macb_ptp.c:427) |
| 6.2 Backport difficulty | **Clean apply.** The candidate’s parent and
local `HEAD` have the identical file blob `14ae57fa00cba`. `git apply
--check` passed. The candidate’s `macb_ptp.o` also compiled against this
checkout with `W=1` and hardware timestamping enabled for the object
build. |
| 6.3 Related fixes | The local source, file history, and path-limited
searches confirm that the early register write is still present. The
nearby PTP read-ordering and initialization changes leave this setter
behavior intact. |

## Phase 7 — Subsystem

| Step | Record: |
|---|---|
| 7.1 Criticality | **PERIPHERAL, driver-specific.** The change controls
IEEE 1588 hardware timestamping on Cadence GEM Ethernet devices. Its
demonstrated impact is on users of that hardware and feature. |
| 7.2 Activity | The last 20 local Cadence commits include PTP, TX-ring,
DMA, and link-handling fixes. The driver is actively maintained, while
this particular ordering defect dates to its original PTP
implementation. |

## Phase 8 — Impact and risk

| Step | Record: |
|---|---|
| 8.1 Affected users | Users configuring MAC-provided hardware
timestamps on a running GEM interface with `CONFIG_MACB_USE_HWSTAMP` and
DMA PTP capability. [Capability check](/home/sasha/linux-
cve/drivers/net/ethernet/cadence/macb.h:1468) |
| 8.2 Trigger | A privileged configuration request selects a TX mode
that changes `OSSMODE` together with a core-valid RX filter that GEM
rejects. The failure is deterministic for that starting state and
request. It requires no timing race. Its frequency in deployed systems
is unknown. |
| 8.3 Severity | **MEDIUM.** A failed request can silently enable or
disable timestamp insertion into outgoing Sync packets, and a subsequent
GET reports the old mode. The hardware register mismatch was observed.
Resulting clock offset or synchronization loss was not measured. [One-
step mode semantics](/home/sasha/linux-
cve/include/uapi/linux/net_tstamp.h:127) · [Observed failure](https://lo
re.kernel.org/netdev/178911388614.25348.8892025153904636456.macb-
resend-1@khu.ac.kr/) |
| 8.4 Trade-off | **High benefit for affected PTP users, low regression
risk.** The fix restores a documented error guarantee, retains the
accepted mode mappings, and adds a short critical section on the
configuration path. The outstanding NCR locking concern concerns other
writers and predates this patch. |

## Phase 9 — Synthesis

**9.1 Record:** The evidence for backporting is a documented contract
violation, a hardware-observed failure, independent series testing,
maintainer review, exact source compatibility, and a successful local
object build. The qualifications are the privilege and hardware
requirements, incomplete lock coverage elsewhere in the driver, and the
absence of a local board run or measured clock error.

**9.2 Record:** The six requested stable criteria evaluate as follows.
[Local stable rules](/home/sasha/linux-cve/Documentation/process/stable-
kernel-rules.rst:7)

| Criterion | Result | Evidence |
|---|---|---|
| 1. Obviously correct and tested | PASS | Both fields are validated
before writes. Board reports, the local object build, and the mocked-
register comparison support the change. |
| 2. Real user-affecting bug | PASS | The Pi 5 report observed the
active hardware mode changing after failure. |
| 3. Important issue | PASS | Silently changing an active PTP
configuration violates an explicit interface guarantee. Severity is
medium. |
| 4. Small and contained | PASS | One driver file, 59 changed lines. The
default three-line-context diff has 109 hunk-body lines, above the
documentation’s literal 100-line threshold. The identical edit with one
context line is 94 lines including headers and passes `git apply
--check`. |
| 5. No new features or APIs | PASS | The accepted modes, callback
interface, and userspace ABI are preserved. |
| 6. Applies to this tree | PASS | Exact preimage, clean applicability
check, and successful object compilation. |

**9.3 Record:** No exception category is needed. This is a driver
correctness fix.

**9.4 Record:** The decisive evidence is that a failed request changes
live hardware on a supported device, the local tree contains that exact
code, and this commit independently corrects the failure.

## Verification

| Phase | Actions and results |
|---|---|
| 1 | Checked the repository root, `git describe HEAD`, and Makefile
version fields. Located the upstream commit by a file-scoped subject
search and compared its subject, body, and trailers with the submission.
|
| 2 | Read both Git blobs, the four default-context hunks, `--numstat`,
and the complete local setter and getter. Compiled the old and new
setter bodies in a temporary mocked-register harness. Of 864
comparisons, all 168 successes agreed and all 696 patched rejections
preserved state. The old setter changed NCR in 16 of those rejection
comparisons. |
| 3 | Ran line-limited `git blame`, inspected the original PTP code and
callback conversion, checked ancestry against `HEAD`, `v4.12`, and
`v4.13-rc1`, and read file-scoped history, function-message searches,
author history, and the three series commits. |
| 4 | Ran `b4 dig -c` and its `-a`, `-w`, and `-m` forms. Read the
initial submission feedback, earlier resend, 18-message v1 thread, and
six-message v2 thread. Direct web fetches failed, including HTTP 403
responses. After correcting b4 library initialization, archive searches
succeeded. A narrower stable query returned 404, so the stable-list
finding is limited to the material retrieved. |
| 5 | Semcode was unavailable. Used source searches and function-body
inspection to trace the ioctl and ethtool paths, permission checks, MAC
provider selection, both private helpers, register accessors, normal TX
writer, link-up writer, and interrupt-queued HRESP worker. |
| 6 | Compared the working file, `HEAD` blob, and candidate parent blob.
Ran `git apply --check`, checked related local history, and compiled the
patched `macb_ptp.o` with the prepared v7.3.6 headers and `W=1` in a
temporary directory. The driver checkout remained clean. |
| 7 | Read the Cadence, networking, and PTP entries in `MAINTAINERS`,
the driver Kconfig and capability checks, and the 20 most recent path-
scoped subsystem commits. |
| 8 | Cross-checked the timestamping contract and one-step UAPI
description against the driver, the Pi 5 report, and the independent CM5
test report. **Unverified:** deployment frequency, clock-error
magnitude, and runtime behavior on this exact checkout on physical GEM
hardware. |
| 9 | Checked the six criteria against the local stable rules, measured
the diff with three, two, and one context lines, and verified the
reduced-context forms apply. The verdict uses the demonstrated
configuration failure. |

**YES**

 drivers/net/ethernet/cadence/macb_ptp.c | 59 +++++++++++--------------
 1 file changed, 25 insertions(+), 34 deletions(-)

diff --git a/drivers/net/ethernet/cadence/macb_ptp.c b/drivers/net/ethernet/cadence/macb_ptp.c
index 9565c5eee7ca9..af2e36f81096f 100644
--- a/drivers/net/ethernet/cadence/macb_ptp.c
+++ b/drivers/net/ethernet/cadence/macb_ptp.c
@@ -374,16 +374,6 @@ void gem_ptp_remove(struct net_device *netdev)
 		 GEM_PTP_TIMER_NAME);
 }
 
-static int gem_ptp_set_ts_mode(struct macb *bp,
-			       enum macb_bd_control tx_bd_control,
-			       enum macb_bd_control rx_bd_control)
-{
-	gem_writel(bp, TXBDCTRL, GEM_BF(TXTSMODE, tx_bd_control));
-	gem_writel(bp, RXBDCTRL, GEM_BF(RXTSMODE, rx_bd_control));
-
-	return 0;
-}
-
 int gem_get_hwtst(struct net_device *netdev,
 		  struct kernel_hwtstamp_config *tstamp_config)
 {
@@ -396,25 +386,17 @@ int gem_get_hwtst(struct net_device *netdev,
 	return 0;
 }
 
-static void gem_ptp_set_one_step_sync(struct macb *bp, u8 enable)
-{
-	u32 reg_val;
-
-	reg_val = macb_readl(bp, NCR);
-
-	if (enable)
-		macb_writel(bp, NCR, reg_val | MACB_BIT(OSSMODE));
-	else
-		macb_writel(bp, NCR, reg_val & ~MACB_BIT(OSSMODE));
-}
-
 int gem_set_hwtst(struct net_device *netdev,
 		  struct kernel_hwtstamp_config *tstamp_config,
 		  struct netlink_ext_ack *extack)
 {
 	enum macb_bd_control tx_bd_control = TSTAMP_DISABLED;
 	enum macb_bd_control rx_bd_control = TSTAMP_DISABLED;
+	int rx_filter = tstamp_config->rx_filter;
 	struct macb *bp = netdev_priv(netdev);
+	unsigned long flags;
+	u32 ncr_mask = 0;
+	u32 ncr_bits = 0;
 	u32 regval;
 
 	if (!macb_dma_ptp(bp))
@@ -424,18 +406,19 @@ int gem_set_hwtst(struct net_device *netdev,
 	case HWTSTAMP_TX_OFF:
 		break;
 	case HWTSTAMP_TX_ONESTEP_SYNC:
-		gem_ptp_set_one_step_sync(bp, 1);
+		ncr_bits |= MACB_BIT(OSSMODE);
+		ncr_mask |= MACB_BIT(OSSMODE);
 		tx_bd_control = TSTAMP_ALL_FRAMES;
 		break;
 	case HWTSTAMP_TX_ON:
-		gem_ptp_set_one_step_sync(bp, 0);
+		ncr_mask |= MACB_BIT(OSSMODE);
 		tx_bd_control = TSTAMP_ALL_FRAMES;
 		break;
 	default:
 		return -ERANGE;
 	}
 
-	switch (tstamp_config->rx_filter) {
+	switch (rx_filter) {
 	case HWTSTAMP_FILTER_NONE:
 		break;
 	case HWTSTAMP_FILTER_PTP_V2_EVENT:
@@ -447,27 +430,35 @@ int gem_set_hwtst(struct net_device *netdev,
 	case HWTSTAMP_FILTER_PTP_V2_DELAY_REQ:
 	case HWTSTAMP_FILTER_PTP_V2_L2_DELAY_REQ:
 	case HWTSTAMP_FILTER_PTP_V2_L4_DELAY_REQ:
-		rx_bd_control =  TSTAMP_ALL_PTP_FRAMES;
-		tstamp_config->rx_filter = HWTSTAMP_FILTER_PTP_V2_EVENT;
-		regval = macb_readl(bp, NCR);
-		macb_writel(bp, NCR, (regval | MACB_BIT(SRTSM)));
+		rx_bd_control = TSTAMP_ALL_PTP_FRAMES;
+		rx_filter = HWTSTAMP_FILTER_PTP_V2_EVENT;
+		ncr_mask |= MACB_BIT(SRTSM);
+		ncr_bits |= MACB_BIT(SRTSM);
 		break;
 	case HWTSTAMP_FILTER_PTP_V1_L4_SYNC:
 	case HWTSTAMP_FILTER_PTP_V1_L4_DELAY_REQ:
 	case HWTSTAMP_FILTER_PTP_V1_L4_EVENT:
 	case HWTSTAMP_FILTER_ALL:
 		rx_bd_control = TSTAMP_ALL_FRAMES;
-		tstamp_config->rx_filter = HWTSTAMP_FILTER_ALL;
+		rx_filter = HWTSTAMP_FILTER_ALL;
 		break;
 	default:
-		tstamp_config->rx_filter = HWTSTAMP_FILTER_NONE;
 		return -ERANGE;
 	}
 
-	bp->tstamp_config = *tstamp_config;
+	spin_lock_irqsave(&bp->lock, flags);
+	if (ncr_mask) {
+		regval = macb_readl(bp, NCR);
+		regval = (regval & ~ncr_mask) | ncr_bits;
+		macb_writel(bp, NCR, regval);
+	}
 
-	if (gem_ptp_set_ts_mode(bp, tx_bd_control, rx_bd_control) != 0)
-		return -ERANGE;
+	gem_writel(bp, TXBDCTRL, GEM_BF(TXTSMODE, tx_bd_control));
+	gem_writel(bp, RXBDCTRL, GEM_BF(RXTSMODE, rx_bd_control));
+
+	tstamp_config->rx_filter = rx_filter;
+	bp->tstamp_config = *tstamp_config;
+	spin_unlock_irqrestore(&bp->lock, flags);
 
 	return 0;
 }
-- 
2.53.0

