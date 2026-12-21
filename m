Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797874166;
	b=O6ha5PizPA6k4Q3BEVWewN2aOgz1JfxuAeD+av+qIEAuH7UkIjvK7ba7KFoTaW2VaqXY
	 2oKRbMBctgKgmcjpyT6ThBZgNBID+wFFcV2xscMGBj0bhYqv2t/OJWLT3ugr9LxzGdHks
	 N+/v/wWiVKzw4XBy/6MlhUjoVVlnqCeK7auSnBftlSatDJkGP3i1JRniJ+mrnpMW7JVs1
	 jI8ErNfuG1rvsRggCFjfaTTjoaHJypQF/dfBFkjyLAUqmxcfRtjgcemo6zAJPHnwigYUQ
	 SKO4UKBPjVagpNwFmNjt7GwJs+4WWZRY9KAEpGDLWFhs+gvYT/jsRT9xTKR05w5CnUg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797874166;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=jkE3FWo7FPcZ3hdnU7QtTRrC06c88+LEBPZqPxyc+BY=;
	b=2RfEzSwlF+OIoYotPqvG1g3EPNbfFb+SyKngy46xlbzAdyDKQVibbuhVNWLKWFbEN4Kx
	 e0eymHpgGSqaeBA3QbA0y5LKyq59OtecGWXo4IpVx1ONiqRH2BSsvbHY/wIrAmtqFXYsV
	 xG/1zOzAge39IjRnanRIcG/dHgEdG2jd1cWJ/CXvxPnYu17q8Elm0851S9Rmbu+KWC5lY
	 NODZJlEXg5w/YxgT1ftm+ZGd3F7oh+qF07B4Wu/BokPW/fSzwPwrQObT966c/hiZDt3Hp
	 KMbcnnAnG3w5Pqt7KeqrxvjYXTLvKdogK2ph1gHmHO+7vZ2e0Eo0oEZlSBQ1FbXBiZw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=THsP20pz;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2A29C60EE561;
	Mon, 21 Dec 2026 17:29:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=THsP20pz
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4D68C1F000DB;
	Mon, 21 Dec 2026 17:29:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797874165;
	bh=jkE3FWo7FPcZ3hdnU7QtTRrC06c88+LEBPZqPxyc+BY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=THsP20pzcxw2eh7IZMXuNaJdi74RRZS72jBFJ06E5ZQKIMtvUaFwl5OJyj205RHW3
	 D4jZg1/mYlXWbDXmVc7GBbRlexS/LKe9qNTmjBKsWAoKP8fIJe4Nn/22tJcfSrv+Hq
	 am88ZEAoGXrVSKd/92UeVVT1uxJlw9FesmxE3P3hwu6uFRq42bw0+YTWb11QpMV3eM
	 U+M6lJqX/FrexPAn662Q8XSscNpUe1EdAOemLsr26Cm0e3+G8EAIPPD6jq0iR/WsGB
	 6dg+eT6hsecbltIOWwqEyx9EYWNg68oy2H5ZO8p8GkWcmRchKmN+nIGJgyKija2s0c
	 QFwQbd9TJm/zg==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Eric Dumazet <edumazet@google.com>,
	Sean Tranchetti <sean.tranchetti@oss.qualcomm.com>,
	Subash Abhinov Kasiviswanathan <subash.a.kasiviswanathan@oss.qualcomm.com>,
	Jakub Kicinski <kuba@kernel.org>,
	Sasha Levin <sashal@kernel.org>,
	quic_subashab@quicinc.com,
	quic_stranche@quicinc.com,
	davem@davemloft.net,
	pabeni@redhat.com,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.1] net: rmnet: annotate data-races around port->data_format
Date: Mon, 21 Dec 2026 11:57:09 -0500
Message-ID: <20261221171316.1184659-514-sashal@kernel.org>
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

From: Eric Dumazet <edumazet@google.com>

[ Upstream commit c863bf6a7d7dab8cd9e36b1842c7e58b63bccfdb ]

port->data_format is written under RTNL from rmnet_newlink() and
rmnet_changelink(), but it is read from the data path without any
lock, both from RX (rmnet_rx_handler() context) and TX
(rmnet_egress_handler() context).

Note that rmnet_newlink() can be called for a real_dev which is
already hooked to rmnet: the rx_handler is live and traffic can
already be flowing when port->data_format is overwritten.

Add the missing READ_ONCE()/WRITE_ONCE() annotations.

While at it, sample port->data_format only once per packet and pass
the value down, so that all the decisions taken for a given packet
are based on a single consistent value.

Otherwise the two ends of a packet transformation could disagree.
On TX, rmnet_map_egress_handler() sized the headroom from one read
while rmnet_map_add_map_header() decided on MAP_NEXT_HEADER_FLAG
from another one, so a concurrent rmnet_changelink() could produce
a MAP header announcing a v5 csum header that was neither reserved
nor written. On RX, rmnet_map_validate_packet_len() and
__rmnet_map_ingress_handler() could likewise disagree on the
expected layout, and rmnet_map_send_ack() could trim a dl csum
trailer that the ingress path never accounted for.

rmnet_map_add_map_header(), rmnet_map_command(),
rmnet_map_deaggregate(), rmnet_map_send_ack(),
rmnet_map_validate_packet_len() and __rmnet_map_ingress_handler()
therefore get the value from their caller instead of re-reading it.

rmnet_changelink() now computes the new value in a local variable
and publishes it with a single store, instead of letting the data
path observe the intermediate (old_data_format & ~flags->mask)
value.

rmnet_vnd_headroom() is left alone, all its callers hold RTNL.

Signed-off-by: Eric Dumazet <edumazet@google.com>
Cc: Sean Tranchetti <sean.tranchetti@oss.qualcomm.com>
Reviewed-by: Subash Abhinov Kasiviswanathan <subash.a.kasiviswanathan@oss.qualcomm.com>
Link: https://patch.msgid.link/20260916132231.1780091-2-edumazet@google.com
Signed-off-by: Jakub Kicinski <kuba@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

**Backport `c863bf6a7d7d` to the checked-out v7.3.6 tree.** Its rmnet
transmit path can advertise a MAPv5 checksum header that it never wrote.
The receive path can validate a frame using one layout and process it
using another. Both errors follow from code present at local `HEAD`. The
upstream patch applies without edits and the patched driver builds. The
main qualification is that the diff exceeds the stable guide’s literal
size limit when context is counted.

## Phase 1 — Commit message forensics

| Step | Record: |
|---|---|
| 1.1 Subject | Subsystem `net: rmnet`. The verb is `annotate`. The
stated intent is to correct concurrent accesses to `port->data_format`.
|
| 1.2 Tags | `Signed-off-by: Eric Dumazet <edumazet@google.com>` · `Cc:
Sean Tranchetti <sean.tranchetti@oss.qualcomm.com>` · `Reviewed-by:
Subash Abhinov Kasiviswanathan
<subash.a.kasiviswanathan@oss.qualcomm.com>` · `Link:` to the [original
submission](https://patch.msgid.link/20260916132231.1780091-2-
edumazet@google.com) · `Signed-off-by: Jakub Kicinski
<kuba@kernel.org>`. No `Fixes`, `Reported-by`, `Tested-by`, `Acked-by`,
or stable Cc appears in the commit. |
| 1.3 Body | RTNL serializes configuration writers, while RX and TX read
the field independently of RTNL. The author identifies three
consequences of mixing values within a packet: an incorrect TX next-
header flag, disagreement between RX validation and parsing, and
erroneous trimming of a command ACK. The message gives no affected
version, observed crash, or reproduction result. |
| 1.4 Hidden fix | The subject understates the change. Annotating every
read separately would still let two stages see different values. Passing
one sampled value through both stages fixes a packet-format error. |

## Phase 2 — Diff analysis

**2.1 Record:** Five files change under
`drivers/net/ethernet/qualcomm/rmnet`, totaling **42 insertions and 32
deletions**. Ten function bodies and four private declarations change.

| File | Added / removed | 2.2 Record: behavior before and after |
|---|---:|---|
| `rmnet_config.c` | +6 / −4 | `rmnet_newlink()` publishes the format
with `WRITE_ONCE()`. `rmnet_changelink()` computes the masked update
locally and publishes the complete word in one store. MTU failure
restores the old word with a separate `WRITE_ONCE()`. |
| `rmnet_handlers.c` | +19 / −13 | `rmnet_map_ingress_handler()` samples
once per input skb. The same value governs deaggregation, validation,
and `__rmnet_map_ingress_handler()` for every constituent frame.
`rmnet_map_egress_handler()` uses one sample for headroom, checksum
type, and MAP header construction. |
| `rmnet_map.h` | +5 / −4 | Private declarations for deaggregation, MAP
header construction, command processing, and length validation carry the
sampled format. |
| `rmnet_map_command.c` | +5 / −4 | `rmnet_map_command()` passes the
ingress sample to `rmnet_map_send_ack()`. The ACK trailer decision now
uses the format under which the frame was accepted. |
| `rmnet_map_data.c` | +7 / −7 | `rmnet_map_add_map_header()` sets the
next-header bit from the TX sample. `rmnet_map_validate_packet_len()`
checks checksum layout from the RX sample. `rmnet_map_deaggregate()`
forwards that sample to the validator. |

**2.3 Record:** The bug is a configuration/data-path race with a
concrete wire-format consequence. On local TX, checksum selection
controls whether a header is pushed. A later, independent read controls
whether the MAP header says a v5 header follows. On RX, the validator
and ACK helper independently decide whether the skb includes a v4
trailer. [Local TX path](/home/sasha/linux-
cve/drivers/net/ethernet/qualcomm/rmnet/rmnet_handlers.c:146) · [MAP
header construction](/home/sasha/linux-
cve/drivers/net/ethernet/qualcomm/rmnet/rmnet_map_data.c:309) · [ACK
trimming](/home/sasha/linux-
cve/drivers/net/ethernet/qualcomm/rmnet/rmnet_map_command.c:57)

**2.4 Record:** The fix adds no data-path lock, allocation, or userspace
interface. One limitation matters: the driver accepts both v4 and v5
checksum bits together, and different stages give them different
precedence. That behavior exists before and after the patch. It limits
what the fix guarantees for that configuration, while leaving its
benefit for a change between individually valid formats intact.

## Phase 3 — Git history

| Step | Record: |
|---|---|
| 3.1 Blame and origin | There are distinct origins. `23790ef12082`
introduced live `changelink` flag updates in v4.16. `b6e5d27e32ef`
introduced the split MAPv5 TX decisions in v5.14. `d917c35a451e`
introduced the two-step masked update in v5.14. `f0f1887a9e30`
introduced the current shared RX validator in v7.2. All four are
ancestors of local `HEAD`. These versions identify code origins only. |
| 3.2 Fixes target | No `Fixes:` target to follow. I identified the
origins through line blame, original diffs, and release-tag ancestry. |
| 3.3 File history | `f0f1887a9e30` added frame-length validation.
`a66734a1c5e3` restored `skb->dev` during deaggregation. Neither makes
the format consistent across stages. The candidate is the first patch of
a three-patch series. |
| 3.4 Author | `MAINTAINERS` lists Eric Dumazet as a general networking
maintainer. His path-limited history also includes `1eb2cded45b3`,
annotating MTU writes. The candidate carries review from Subash Abhinov
Kasiviswanathan, a listed rmnet maintainer. |
| 3.5 Dependencies | The local tree has the validator, checksum helpers,
and format flags used by the patch. The other series members address mux
IDs and `rmnet_fill_info()`. Neither is required for this fix. The
standalone application and build confirm that conclusion. |

## Phase 4 — Mailing-list and external research

| Step | Record: |
|---|---|
| 4.1 Submission and review | `b4 dig` matched the exact patch ID to v1,
`[PATCH net-next 1/3]`, posted September 16, 2026. `b4 dig -a` found one
revision. Subash reviewed the series without objection. An automated
review raised the pre-existing checksum-bit precedence issue and
suggested a `Fixes:` tag. I found no NAK or explicit human stable
nomination in the thread. [Series review](https://lore.kernel.org/netdev
/000101dd471a$661ad820$32508860$@oss.qualcomm.com/) · [Automated review]
(https://lore.kernel.org/netdev/178965135273.22033.11370457643443204587@
kernel.org/) |
| 4.2 Recipients | `b4 dig -w` confirmed both listed rmnet maintainers,
Subash and Sean Tranchetti, plus `netdev@vger.kernel.org` and networking
maintainers including Jakub Kicinski. Sean was copied. Subash supplied
the review. |
| 4.3 Bug report and testing | The linked message is the patch
submission. The retrieved thread contains no field report, affected-user
count, or hardware test for this race. Patchwork records successful
32-bit, allmodconfig-warning, and Clang build checks, plus a successful
1,288-test networking CI run. Its failed check was the automated review.
Race-specific runtime coverage is unverified. [Patchwork
checks](https://patchwork.kernel.org/api/1.2/patches/14821868/checks/) ·
[Remaining check results](https://patchwork.kernel.org/api/1.2/patches/1
4821868/checks/?page=2) |
| 4.4 Series | Patch 2 addresses `mux_id`. Patch 3 uses the annotations
to convert `rmnet_fill_info()` to RCU. The cover letter independently
describes patch 1’s packet-format fix. [Series cover letter](https://lor
e.kernel.org/netdev/20260916132231.1780091-1-edumazet@google.com/) |
| 4.5 Stable discussion | A broader archive query found discussion of a
different deaggregation fix. Exact candidate searches against the stable
archive returned HTTP errors. A separate stable-list nomination or
objection remains **unverified**. |

## Phase 5 — Code semantics and reachability

| Step | Record: |
|---|---|
| 5.1 Functions | The ten modified definitions are `rmnet_newlink`,
`rmnet_changelink`, `rmnet_map_ingress_handler`,
`__rmnet_map_ingress_handler`, `rmnet_map_egress_handler`,
`rmnet_map_add_map_header`, `rmnet_map_validate_packet_len`,
`rmnet_map_deaggregate`, `rmnet_map_command`, and `rmnet_map_send_ack`.
|
| 5.2 Callers | Rtnetlink invokes the two configuration callbacks. The
registered `rmnet_rx_handler()` calls MAP ingress in VND mode. Ingress
calls the validator or deaggregator, then the inner handler. The
deaggregator also calls the validator. The inner handler dispatches
commands, which can call the ACK helper. On TX, `rmnet_vnd_start_xmit()`
calls `rmnet_egress_handler()`, which calls MAP egress and then the MAP
header builder. |
| 5.3 Callees | TX uses `skb_cow_head()` and the selected checksum
helper before adding the MAP header. RX uses the validated length to
split an aggregate and selects the checksum parser in the inner handler.
The ACK helper calls `skb_trim()` before transmitting the response.
These operations give the format decisions observable consequences. |
| 5.4 Reachability | `RTM_NEWLINK` reaches creation or change under
`rtnl_nets_lock()`. An existing VND-mode real device can be reused with
its RX handler registered. The packet callbacks do not acquire RTNL.
Local rtnetlink checks `CAP_NET_ADMIN` for the configuration operation.
Ordinary traffic can encounter the error during an authorized update.
[Rtnetlink locking](/home/sasha/linux-cve/net/core/rtnetlink.c:4223) ·
[Permission check](/home/sasha/linux-cve/net/core/rtnetlink.c:7068) ·
[Live-port reuse](/home/sasha/linux-
cve/drivers/net/ethernet/qualcomm/rmnet/rmnet_config.c:59) |
| 5.5 Similar patterns | The driver already pairs `READ_ONCE()` and
`WRITE_ONCE()` for the aggregation count. In the patched driver, a
field-reference search found exactly two packet-path reads of
`port->data_format`, one each on RX and TX. The remaining plain reads
are in configuration, link reporting, and MTU/headroom code. |

## Phase 6 — Local applicability

| Step | Record: |
|---|---|
| 6.1 Local code | `git describe HEAD` returned **v7.3.6**, at
`1a0388846138`. The Makefile and `make kernelversion` agree. The
checkout has the split TX reads, independent RX reads, and two-step
writer. Its current `.config` disables rmnet. The tree supports enabling
the driver. |
| 6.2 Application | `git apply --check --verbose` passed for all five
files. One `rmnet_config.c` hunk moved six lines. No edit was necessary.
I applied the patch to a temporary copy of the driver from `HEAD` and
built the linked x86-64 `rmnet.o` with `CONFIG_RMNET=m`. The checkout’s
driver sources were unchanged. |
| 6.3 Equivalent fix | The file history and present code show no
equivalent snapshot fix. The earlier RX validation fix checks bounds
using the format it reads, but the parser can still read a different
format afterward. |

## Phase 7 — Subsystem context

**7.1 Record:** **IMPORTANT**, driver-specific networking. Qualcomm
rmnet implements MAP for multiplexed mobile-data links. The affected
operations are normal transmit and receive on an rmnet virtual device.
[Local driver documentation](/home/sasha/linux-cve/Documentation/network
ing/device_drivers/cellular/qualcomm/rmnet.rst:10)

**7.2 Record:** The path-limited 20-commit history shows active
maintenance, including endpoint lifetime, ingress validation, and
deaggregation fixes in 2026. Blame dates the specific TX defect to the
original MAPv5 egress support.

## Phase 8 — Impact and risk

| Step | Record: |
|---|---|
| 8.1 Population | Systems using an enabled rmnet driver and an active
MAP data path. The checked-out `.config` itself would not execute this
code. |
| 8.2 Trigger | A format update overlaps traffic on the same port.
Adding a logical link can also rewrite the live port’s format. The
configuration side requires network-administration capability. Field
frequency is unknown. |
| 8.3 Severity | **MEDIUM** on verified evidence. The code can produce a
malformed wire frame, parse a frame under a different layout than the
validator used, or shorten a control ACK incorrectly. I found no
confirmed panic, privilege escalation, or field outage attributable to
this race. |
| 8.4 Trade-off | **Favorable.** The benefit is correct framing during
live reconfiguration. Regression risk is low because the patch keeps the
existing format logic, passes one `u32` through private helpers, and
adds no fast-path locking. The five-file footprint and absence of a
targeted hardware test weigh against it. |

## Phase 9 — Synthesis

**9.1 Record:** The strongest evidence for backporting is the
independently verifiable mismatch between the checksum header TX writes
and the header it advertises. RX has the same consistency requirement.
Maintainer review, build checks, and a clean local application support
the change. The qualifications are the context-inclusive size, the pre-
existing dual-bit ambiguity, and unverified field incidence and race-
specific testing.

**9.2 Record:**

| Stable criterion | Result |
|---|---|
| 1. Obviously correct and tested | **PASS** for the identified race.
The packet path uses one sample throughout. Local compilation and
upstream build and networking CI passed. Hardware validation remains
unverified. |
| 2. Fixes a real user-facing bug | **PASS.** The local TX code can emit
a MAP header that describes bytes it did not write. |
| 3. Important issue | **PASS.** Incorrect data and control framing
affects link correctness during supported reconfiguration. |
| 4. Small and contained | **FAIL** on the guide’s literal 100-lines-
with-context limit. The diff has 218 hunk lines with standard context.
Its semantic scope is nevertheless confined to one field in one driver,
with 74 added or removed lines. [Local stable rules](/home/sasha/linux-
cve/Documentation/process/stable-kernel-rules.rst:14) |
| 5. No new feature or API | **PASS.** Only driver-private signatures
and accesses change. |
| 6. Applies to this tree | **PASS.** Unmodified upstream diff,
successful dry run, and successful local driver-object build. |

**9.3 Record:** No device-ID, quirk, DT, build-fix, or documentation
exception applies.

**9.4 Record:** The concrete framing error and low regression risk
justify backporting this patch on its own despite the context-inclusive
size.

## Verification

- **Phase 1:** Matched the subject in path-limited upstream history,
  then read the full commit object and trailers with `git show`.
  Verified the commit is in mainline release ancestry.
- **Phase 2:** Inspected every diff hunk, the private prototypes,
  `--numstat`, and the context-inclusive count. `git diff --check`
  passed. Patchwork independently counted 218 lines.
- **Phase 3:** Ran range-limited `git blame` on all five files,
  inspected the original changes, checked adjacent release tags with
  `git merge-base --is-ancestor`, and searched file, function, and
  author history with path limits. Cross-checked maintainer roles in
  `MAINTAINERS`.
- **Phase 4:** Ran `b4 dig` by commit, revision, recipient list, and
  saved thread. Read the cover letter, patches, reviews, and maintainer
  response. Checked both pages of Patchwork results. Direct web fetches
  failed, but `b4` recovered the original discussion. Stable-specific
  searches through `lei` and HTTP were inconclusive.
- **Phase 5:** Semcode was unavailable. Used `git grep` and direct
  source inspection to trace rtnetlink dispatch, locking, RX
  registration, TX dispatch, helper calls, format validation, and ACK
  transmission. Compared field references before and after applying the
  patch.
- **Phase 6:** Checked `HEAD`, release description, Makefile version,
  `.config`, local history, and worktree differences. Dry-ran the exact
  patch, applied it to a temporary `git archive` copy, built `rmnet.o`,
  and confirmed the linked object contains the affected functions.
- **Phases 7–8:** Read rmnet Kconfig, driver and packet-format
  documentation, UAPI flag definitions, capability checks, and the last
  20 driver commits. The impact assessment uses the reachable framing
  error. Hardware behavior, frequency, affected-user count, and a crash
  from this race remain unverified.
- **Phase 9:** Compared the measured scope, verified failure mode, build
  results, and local applicability against
  `Documentation/process/stable-kernel-rules.rst`.

**YES**

 .../ethernet/qualcomm/rmnet/rmnet_config.c    | 10 +++---
 .../ethernet/qualcomm/rmnet/rmnet_handlers.c  | 32 +++++++++++--------
 .../net/ethernet/qualcomm/rmnet/rmnet_map.h   |  9 +++---
 .../qualcomm/rmnet/rmnet_map_command.c        |  9 +++---
 .../ethernet/qualcomm/rmnet/rmnet_map_data.c  | 14 ++++----
 5 files changed, 42 insertions(+), 32 deletions(-)

diff --git a/drivers/net/ethernet/qualcomm/rmnet/rmnet_config.c b/drivers/net/ethernet/qualcomm/rmnet/rmnet_config.c
index 8bf385ab44a90..0316888d964fb 100644
--- a/drivers/net/ethernet/qualcomm/rmnet/rmnet_config.c
+++ b/drivers/net/ethernet/qualcomm/rmnet/rmnet_config.c
@@ -176,7 +176,7 @@ static int rmnet_newlink(struct net_device *dev,
 	}
 
 	netdev_dbg(dev, "data format [0x%08X]\n", data_format);
-	port->data_format = data_format;
+	WRITE_ONCE(port->data_format, data_format);
 
 	return 0;
 
@@ -348,14 +348,16 @@ static int rmnet_changelink(struct net_device *dev, struct nlattr *tb[],
 	if (data[IFLA_RMNET_FLAGS]) {
 		struct ifla_rmnet_flags *flags;
 		u32 old_data_format;
+		u32 data_format;
 
 		old_data_format = port->data_format;
 		flags = nla_data(data[IFLA_RMNET_FLAGS]);
-		port->data_format &= ~flags->mask;
-		port->data_format |= flags->flags & flags->mask;
+		data_format = old_data_format & ~flags->mask;
+		data_format |= flags->flags & flags->mask;
+		WRITE_ONCE(port->data_format, data_format);
 
 		if (rmnet_vnd_update_dev_mtu(port, real_dev)) {
-			port->data_format = old_data_format;
+			WRITE_ONCE(port->data_format, old_data_format);
 			NL_SET_ERR_MSG_MOD(extack, "Invalid MTU on real dev");
 			return -EINVAL;
 		}
diff --git a/drivers/net/ethernet/qualcomm/rmnet/rmnet_handlers.c b/drivers/net/ethernet/qualcomm/rmnet/rmnet_handlers.c
index d055a2628d8c9..d4fec2fff227c 100644
--- a/drivers/net/ethernet/qualcomm/rmnet/rmnet_handlers.c
+++ b/drivers/net/ethernet/qualcomm/rmnet/rmnet_handlers.c
@@ -54,7 +54,8 @@ rmnet_deliver_skb(struct sk_buff *skb)
 
 static void
 __rmnet_map_ingress_handler(struct sk_buff *skb,
-			    struct rmnet_port *port)
+			    struct rmnet_port *port,
+			    u32 data_format)
 {
 	struct rmnet_map_header *map_header = (void *)skb->data;
 	struct rmnet_endpoint *ep;
@@ -63,8 +64,8 @@ __rmnet_map_ingress_handler(struct sk_buff *skb,
 
 	if (map_header->flags & MAP_CMD_FLAG) {
 		/* Packet contains a MAP command (not data) */
-		if (port->data_format & RMNET_FLAGS_INGRESS_MAP_COMMANDS)
-			return rmnet_map_command(skb, port);
+		if (data_format & RMNET_FLAGS_INGRESS_MAP_COMMANDS)
+			return rmnet_map_command(skb, port, data_format);
 
 		goto free_skb;
 	}
@@ -82,7 +83,7 @@ __rmnet_map_ingress_handler(struct sk_buff *skb,
 
 	skb->dev = ep->egress_dev;
 
-	if ((port->data_format & RMNET_FLAGS_INGRESS_MAP_CKSUMV5) &&
+	if ((data_format & RMNET_FLAGS_INGRESS_MAP_CKSUMV5) &&
 	    (map_header->flags & MAP_NEXT_HEADER_FLAG)) {
 		if (rmnet_map_process_next_hdr_packet(skb, len))
 			goto free_skb;
@@ -92,7 +93,7 @@ __rmnet_map_ingress_handler(struct sk_buff *skb,
 		/* Subtract MAP header */
 		skb_pull(skb, sizeof(*map_header));
 		rmnet_set_skb_proto(skb);
-		if (port->data_format & RMNET_FLAGS_INGRESS_MAP_CKSUMV4 &&
+		if (data_format & RMNET_FLAGS_INGRESS_MAP_CKSUMV4 &&
 		    !rmnet_map_checksum_downlink_packet(skb, len + pad))
 			skb->ip_summed = CHECKSUM_UNNECESSARY;
 	}
@@ -110,6 +111,7 @@ rmnet_map_ingress_handler(struct sk_buff *skb,
 			  struct rmnet_port *port)
 {
 	struct sk_buff *skbn;
+	u32 data_format;
 
 	if (skb->dev->type == ARPHRD_ETHER) {
 		if (pskb_expand_head(skb, ETH_HLEN, 0, GFP_ATOMIC)) {
@@ -120,14 +122,16 @@ rmnet_map_ingress_handler(struct sk_buff *skb,
 		skb_push(skb, ETH_HLEN);
 	}
 
-	if (port->data_format & RMNET_FLAGS_INGRESS_DEAGGREGATION) {
-		while ((skbn = rmnet_map_deaggregate(skb, port)) != NULL)
-			__rmnet_map_ingress_handler(skbn, port);
+	data_format = READ_ONCE(port->data_format);
+
+	if (data_format & RMNET_FLAGS_INGRESS_DEAGGREGATION) {
+		while ((skbn = rmnet_map_deaggregate(skb, data_format)) != NULL)
+			__rmnet_map_ingress_handler(skbn, port, data_format);
 
 		consume_skb(skb);
 	} else {
-		if (rmnet_map_validate_packet_len(skb, port))
-			__rmnet_map_ingress_handler(skb, port);
+		if (rmnet_map_validate_packet_len(skb, data_format))
+			__rmnet_map_ingress_handler(skb, port, data_format);
 		else
 			kfree_skb(skb);
 	}
@@ -139,14 +143,16 @@ static int rmnet_map_egress_handler(struct sk_buff *skb,
 {
 	int required_headroom, additional_header_len, csum_type = 0;
 	struct rmnet_map_header *map_header;
+	u32 data_format;
 
 	additional_header_len = 0;
 	required_headroom = sizeof(struct rmnet_map_header);
 
-	if (port->data_format & RMNET_FLAGS_EGRESS_MAP_CKSUMV4) {
+	data_format = READ_ONCE(port->data_format);
+	if (data_format & RMNET_FLAGS_EGRESS_MAP_CKSUMV4) {
 		additional_header_len = sizeof(struct rmnet_map_ul_csum_header);
 		csum_type = RMNET_FLAGS_EGRESS_MAP_CKSUMV4;
-	} else if (port->data_format & RMNET_FLAGS_EGRESS_MAP_CKSUMV5) {
+	} else if (data_format & RMNET_FLAGS_EGRESS_MAP_CKSUMV5) {
 		additional_header_len = sizeof(struct rmnet_map_v5_csum_header);
 		csum_type = RMNET_FLAGS_EGRESS_MAP_CKSUMV5;
 	}
@@ -161,7 +167,7 @@ static int rmnet_map_egress_handler(struct sk_buff *skb,
 						 csum_type);
 
 	map_header = rmnet_map_add_map_header(skb, additional_header_len,
-					      port, 0);
+					      data_format, 0);
 	if (!map_header)
 		return -ENOMEM;
 
diff --git a/drivers/net/ethernet/qualcomm/rmnet/rmnet_map.h b/drivers/net/ethernet/qualcomm/rmnet/rmnet_map.h
index 60ca8b780c88a..0977e495f5915 100644
--- a/drivers/net/ethernet/qualcomm/rmnet/rmnet_map.h
+++ b/drivers/net/ethernet/qualcomm/rmnet/rmnet_map.h
@@ -41,12 +41,13 @@ enum rmnet_map_commands {
 #define RMNET_MAP_ADD_PAD_BYTES       1
 
 struct sk_buff *rmnet_map_deaggregate(struct sk_buff *skb,
-				      struct rmnet_port *port);
+				      u32 data_format);
 struct rmnet_map_header *rmnet_map_add_map_header(struct sk_buff *skb,
 						  int hdrlen,
-						  struct rmnet_port *port,
+						  u32 data_format,
 						  int pad);
-void rmnet_map_command(struct sk_buff *skb, struct rmnet_port *port);
+void rmnet_map_command(struct sk_buff *skb, struct rmnet_port *port,
+		       u32 data_format);
 int rmnet_map_checksum_downlink_packet(struct sk_buff *skb, u16 len);
 void rmnet_map_checksum_uplink_packet(struct sk_buff *skb,
 				      struct rmnet_port *port,
@@ -59,6 +60,6 @@ void rmnet_map_tx_aggregate_init(struct rmnet_port *port);
 void rmnet_map_tx_aggregate_exit(struct rmnet_port *port);
 void rmnet_map_update_ul_agg_config(struct rmnet_port *port, u32 size,
 				    u32 count, u32 time);
-u32 rmnet_map_validate_packet_len(struct sk_buff *skb, struct rmnet_port *port);
+u32 rmnet_map_validate_packet_len(struct sk_buff *skb, u32 data_format);
 
 #endif /* _RMNET_MAP_H_ */
diff --git a/drivers/net/ethernet/qualcomm/rmnet/rmnet_map_command.c b/drivers/net/ethernet/qualcomm/rmnet/rmnet_map_command.c
index add0f5ade2e61..d334727e1f525 100644
--- a/drivers/net/ethernet/qualcomm/rmnet/rmnet_map_command.c
+++ b/drivers/net/ethernet/qualcomm/rmnet/rmnet_map_command.c
@@ -48,13 +48,13 @@ static u8 rmnet_map_do_flow_control(struct sk_buff *skb,
 
 static void rmnet_map_send_ack(struct sk_buff *skb,
 			       unsigned char type,
-			       struct rmnet_port *port)
+			       u32 data_format)
 {
 	struct rmnet_map_header *map_header = (void *)skb->data;
 	struct rmnet_map_control_command *cmd;
 	struct net_device *dev = skb->dev;
 
-	if (port->data_format & RMNET_FLAGS_INGRESS_MAP_CKSUMV4)
+	if (data_format & RMNET_FLAGS_INGRESS_MAP_CKSUMV4)
 		skb_trim(skb,
 			 skb->len - sizeof(struct rmnet_map_dl_csum_trailer));
 
@@ -72,7 +72,8 @@ static void rmnet_map_send_ack(struct sk_buff *skb,
 /* Process MAP command frame and send N/ACK message as appropriate. Message cmd
  * name is decoded here and appropriate handler is called.
  */
-void rmnet_map_command(struct sk_buff *skb, struct rmnet_port *port)
+void rmnet_map_command(struct sk_buff *skb, struct rmnet_port *port,
+		       u32 data_format)
 {
 	struct rmnet_map_header *map_header = (void *)skb->data;
 	struct rmnet_map_control_command *cmd;
@@ -98,5 +99,5 @@ void rmnet_map_command(struct sk_buff *skb, struct rmnet_port *port)
 		break;
 	}
 	if (rc == RMNET_MAP_COMMAND_ACK)
-		rmnet_map_send_ack(skb, rc, port);
+		rmnet_map_send_ack(skb, rc, data_format);
 }
diff --git a/drivers/net/ethernet/qualcomm/rmnet/rmnet_map_data.c b/drivers/net/ethernet/qualcomm/rmnet/rmnet_map_data.c
index e6f48dc9fe64d..39d6d084e73f0 100644
--- a/drivers/net/ethernet/qualcomm/rmnet/rmnet_map_data.c
+++ b/drivers/net/ethernet/qualcomm/rmnet/rmnet_map_data.c
@@ -294,7 +294,7 @@ static void rmnet_map_v5_checksum_uplink_packet(struct sk_buff *skb,
  */
 struct rmnet_map_header *rmnet_map_add_map_header(struct sk_buff *skb,
 						  int hdrlen,
-						  struct rmnet_port *port,
+						  u32 data_format,
 						  int pad)
 {
 	struct rmnet_map_header *map_header;
@@ -306,7 +306,7 @@ struct rmnet_map_header *rmnet_map_add_map_header(struct sk_buff *skb,
 	memset(map_header, 0, sizeof(struct rmnet_map_header));
 
 	/* Set next_hdr bit for csum offload packets */
-	if (port->data_format & RMNET_FLAGS_EGRESS_MAP_CKSUMV5)
+	if (data_format & RMNET_FLAGS_EGRESS_MAP_CKSUMV5)
 		map_header->flags |= MAP_NEXT_HEADER_FLAG;
 
 	if (pad == RMNET_MAP_NO_PAD_BYTES) {
@@ -333,7 +333,7 @@ struct rmnet_map_header *rmnet_map_add_map_header(struct sk_buff *skb,
 	return map_header;
 }
 
-u32 rmnet_map_validate_packet_len(struct sk_buff *skb, struct rmnet_port *port)
+u32 rmnet_map_validate_packet_len(struct sk_buff *skb, u32 data_format)
 {
 	struct rmnet_map_v5_csum_header *next_hdr = NULL;
 	struct rmnet_map_header *maph;
@@ -351,9 +351,9 @@ u32 rmnet_map_validate_packet_len(struct sk_buff *skb, struct rmnet_port *port)
 
 	packet_len = ntohs(maph->pkt_len) + sizeof(*maph);
 
-	if (port->data_format & RMNET_FLAGS_INGRESS_MAP_CKSUMV4) {
+	if (data_format & RMNET_FLAGS_INGRESS_MAP_CKSUMV4) {
 		packet_len += sizeof(struct rmnet_map_dl_csum_trailer);
-	} else if ((port->data_format & RMNET_FLAGS_INGRESS_MAP_CKSUMV5) &&
+	} else if ((data_format & RMNET_FLAGS_INGRESS_MAP_CKSUMV5) &&
 		   !(maph->flags & MAP_CMD_FLAG)) {
 		/* Mapv5 data pkt without csum hdr is invalid */
 		if (!(maph->flags & MAP_NEXT_HEADER_FLAG))
@@ -381,12 +381,12 @@ u32 rmnet_map_validate_packet_len(struct sk_buff *skb, struct rmnet_port *port)
  * is responsible for freeing the original skb.
  */
 struct sk_buff *rmnet_map_deaggregate(struct sk_buff *skb,
-				      struct rmnet_port *port)
+				      u32 data_format)
 {
 	struct sk_buff *skbn;
 	u32 packet_len;
 
-	packet_len = rmnet_map_validate_packet_len(skb, port);
+	packet_len = rmnet_map_validate_packet_len(skb, data_format);
 	if (!packet_len)
 		return NULL;
 
-- 
2.53.0

