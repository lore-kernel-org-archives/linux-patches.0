Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797873931;
	b=uHpTxoVmF/PHidqHCS0dsSJBJMiyZjFgV/SespxYjT/OKvQkeyHceiRSRGMgDMaG8e9N
	 pQ7ewsxWWCKxIBu0KMG71JIqHm8VUA/4l7dH1ftPxWEk9n77Q0HXRXblD87N7fvxJj9kn
	 GEAsyrUfPdSZHsiQUJaBCptEUddbiaBAgygG5YylScX1MYwAf3msDJO8rZ1dUfuB2qWjm
	 Pp1ha3UdekeCF2NnlXBMtYW+62klxpcNVkRSD27LovHUF0eeccGWCdhiGOtpPpkUy7rjg
	 27er1+5fFodTnC1M27aQUlYRw7TvkZX5DZmY761vd9CjYTL9LlZAa2nd8gxYRyFMRVA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797873931;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=fczHjONlKNsHczIB2PlKx33K1AOMWTRwdz44YS0abgU=;
	b=iZT+G8/xsyPUjO/c+Pk3RA9aOWkFUDW6bDwLaRVvGIPR/Ipaq2yP3l70HIhCBXGmAtHC
	 TOZU7rLnpL4WA/yl8tyKPDfk//sfAtvijGI9fUNWSjhmbZ1MtSqL7qMTViahffiZx1gAo
	 LPPpFScI0gef1Zu6F5eqWUQm7LRQDQat+pHMQxhqsrntk/GFrt47FGeq8tl4kRybG2wqs
	 6wkvufbpdO9pJjazG4gZDj8vxgnc73d7EE22SfrSU67PBJmI1/uWKYeQrCQqz5EXNwESf
	 DJQ3JapDFHMpQ/dUB6kDT+oaOp9phY7yKZ2/3/oUBkuIsJCe+OXgoQQZ2pGXdB+n3HQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=E0ZVB+ht;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D0F68606AB06;
	Mon, 21 Dec 2026 17:25:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=E0ZVB+ht
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 788A41F000DB;
	Mon, 21 Dec 2026 17:25:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797873931;
	bh=fczHjONlKNsHczIB2PlKx33K1AOMWTRwdz44YS0abgU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=E0ZVB+htsyejryeBEgLi+L4oDneovk5T5vvNxUcD6kHlKPvmSUr/tPS0PTsEDzEiB
	 pRlUlkde/LAQb6HLKcAbFrG2uwuiz6th0UE/IqnX+4OcdzVR1rRL9D8pWS4THThYVb
	 Vl0kho0hK0h+CAWDxWBi4fkzWcBPSKmsTpbBs5Xdab+ivpBziOjdgygMsW6F4OwLd7
	 cXCz0fES2AFKxcyBTIu0xXtsQuyoOtK2eeVFWU0wwug6Nxs4aWmJovsMrzXdSiuBBo
	 AqLjqxYAxEsf9KT61TDIh5eoScfEYkDfjYh2gn4dleXWJkJ0/xALNqXrRY+b46kZWf
	 G9yxe4BVQOGdg==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Martin George <martinus.gpy@gmail.com>,
	Martin George <marting@netapp.com>,
	Laurence Oberman <loberman@redhat.com>,
	Christoph Hellwig <hch@lst.de>,
	Keith Busch <kbusch@kernel.org>,
	Sasha Levin <sashal@kernel.org>,
	axboe@fb.com,
	sagi@grimberg.me,
	linux-nvme@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.1] nvme-fabrics: bound keep_alive_tmo to avoid overflow
Date: Mon, 21 Dec 2026 11:55:10 -0500
Message-ID: <20261221171316.1184659-395-sashal@kernel.org>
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

From: Martin George <martinus.gpy@gmail.com>

[ Upstream commit 95312acf502748e63623069380c39fe5f055d245 ]

keep_alive_tmo (kato) is only checked for being negative, yet it is sent
to the controller as "kato * 1000" ms and used as "kato * HZ" jiffies for
the keep-alive timer; a large value overflows both.

Reject values above INT_MAX / 1000 so the millisecond form "kato * 1000"
stays within 32 bits. kato is unsigned, so the "kato * HZ" jiffies form
cannot wrap even on architectures where HZ exceeds 1000 (e.g. alpha).
This mirrors the target, which caps kato via NVMET_MAX_KATO.

Signed-off-by: Martin George <marting@netapp.com>
Reviewed-by: Laurence Oberman <loberman@redhat.com>
Reviewed-by: Christoph Hellwig <hch@lst.de>
Signed-off-by: Keith Busch <kbusch@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

The keep-alive option overflow is present in this 7.3.6 tree and the
one-line bound fixes it. A too-large `keep_alive_tmo` is multiplied in
32-bit arithmetic, so the controller and the host timer can disagree and
the NVMe-oF connection is dropped.

## Phase 1: Commit message forensics

**1.1 Subject.** Subsystem `nvme-fabrics`. Action: bound. Intent: reject
`keep_alive_tmo` values that overflow when converted to milliseconds and
jiffies.

**1.2 Tags.**
- Signed-off-by: Martin George `<marting@netapp.com>` (author)
- Reviewed-by: Laurence Oberman `<loberman@redhat.com>`
- Reviewed-by: Christoph Hellwig `<hch@lst.de>` (NVMe maintainer)
- Signed-off-by: Keith Busch `<kbusch@kernel.org>` (applied the patch)
- No `Fixes:`, no `Cc: stable`, no `Reported-by`, no syzbot. That
  absence is expected for this review.
- The `[ Upstream commit 95312acf5027... ]` marker and Sasha Levin's
  sign-off are pipeline preparation and are ignored.

**1.3 Body.** `keep_alive_tmo` (kato), in seconds, is only rejected when
negative. It is then sent as `kato * 1000` milliseconds and used as
`kato * HZ` jiffies. A large value wraps both. The patch rejects values
above `INT_MAX / 1000`. It states that kato is unsigned, so `kato * HZ`
still fits on architectures where `HZ` exceeds 1000 (alpha), and that
this matches the target cap `NVMET_MAX_KATO`.

**1.4 Hidden fix?** No disguise. The subject and body describe an
integer overflow.

## Phase 2: Diff analysis

**2.1 Inventory.** One file, `drivers/nvme/host/fabrics.c`, in
`nvmf_parse_options()`, `NVMF_OPT_KATO`. One condition changes. Scope:
single-file surgical fix.

**2.2 Behavior.** Before: `token < 0` returns `-EINVAL`; any other `int`
from `match_int` is stored in `opts->kato`. After: `token > INT_MAX /
1000` (2,147,483 seconds, about 24.8 days) also returns `-EINVAL`. The
normal connect path and the zero-timeout debug warning are unchanged.

**2.3 Mechanism.** Logic / integer-overflow validation.
- `token` is an `int`. `match_int()` accepts only `[INT_MIN, INT_MAX]`.
- `opts->kato` and `ctrl->kato` are `unsigned int`.
- `cmd->connect.kato = cpu_to_le32(ctrl->kato * 1000)` is a 32-bit
  unsigned multiply into a `__le32`. It wraps when `kato > UINT_MAX /
  1000` (4,294,967). Example: `keep_alive_tmo=4294968` sends **704 ms**
  instead of about 49.7 days.
- `unsigned long delay = ctrl->kato * HZ / 2` and `rq->timeout =
  ctrl->kato * HZ` also multiply in 32 bits before the result widens.
  With the default `HZ` of 250, that wrap starts at `kato > 17,179,869`.
- On that default, values from 4,294,968 through 17,179,869 wrap the
  value sent to the controller and do not wrap the host timer. The
  controller waits 704 ms (or another wrapped interval); the host waits
  on the order of days. The controller then drops the connection.
- `INT_MAX / 1000` is tighter than the unsigned overflow point. `2147483
  * 1000 = 2,147,483,000`, which fits in a signed 32-bit and an unsigned
  32-bit. `2147483 * 1200` (largest `HZ` in this tree, alpha) is
  2,576,979,600, which still fits in `unsigned int`. The commit's
  arithmetic claim holds on this tree.

**2.4 Quality.** The change is obviously correct and limited to the
parse of one option. Regression risk is limited to connect strings that
already asked for a keep-alive longer than about 24.8 days; those values
are either already wrapping or far outside normal use. Default kato
remains `NVME_DEFAULT_KATO` (5). No API or structure change.

## Phase 3: Git history

**3.1 Origin.** The negative-only check is from `038bd4cb6766c` ("nvme:
add keep-alive support", 2016-07-05). That commit is an ancestor of
`v7.3.6`.

**3.2 Fixes tag.** None. The introducing commit is the 2016 keep-alive
support above.

**3.3 Related history.** This is patch 2/3 of "bound reconnect_delay,
kato and fast_io_fail_tmo". Each patch bounds a different option. This
hunk's context is the existing `if (token < 0)` block, which `v7.3.6`
still has, so it does not need the other two patches.

**3.4 Author.** Martin George (NetApp). Reviewed by Christoph Hellwig
and Laurence Oberman; applied by Keith Busch to `nvme-7.4` as
`95312acf5027`.

**3.5 Dependencies.** None for this hunk. `INT_MAX` is already visible
in this file through `nvme.h` → `blk-mq.h` → `blkdev.h` (that header
uses `INT_MAX`). The target cap `NVMET_MAX_KATO` is already in `v7.3.6`
via `884b47ced96c0`, which was itself marked for stable. The related
host fixes `4a5aeebf1a00` (admin/io timeout) and `f92fe8dea19c`
(reconnect_delay sysfs) are not in `v7.3.6` and are not required here.

## Phase 4: Mailing list

**4.1 Thread.**
https://patch.msgid.link/20261113165002.12536-3-marting@netapp.com —
`[PATCH v2 2/3]`. v1's changelog claimed `1000 >= HZ`; Laurence Oberman
flagged that, and v2 only reworded the message. The committed diff is
v2. Christoph replied "Looks good" with `Reviewed-by`. No NAKs. Nobody
added `Cc: stable` in review.

**4.2 Recipients.** `linux-nvme@lists.infradead.org`, Christoph Hellwig,
Keith Busch, Sagi Grimberg, Laurence Oberman.

**4.3 Bug report.** No separate bug tracker or syzbot report. The
failure mode is from code analysis, and the same class is already fixed
on the target in this tree.

**4.4 Series.** Patches 1/3 and 3/3 bound `reconnect_delay` and
`fast_io_fail_tmo`. They are independent. Keith applied all three to
`nvme-7.4`.

**4.5 Stable list.** No stable-list discussion of this patch turned up.
The target-side counterpart in this tree does carry `Cc:
stable@vger.kernel.org`.

## Phase 5: Call chain

**5.1 Functions.** `nvmf_parse_options()` only.

**5.2 Callers.** Static function, called only from `nvmf_create_ctrl()`,
called only from `nvmf_dev_write()` (`/dev/nvme-fabrics` write). The
stored value is copied into `ctrl->kato` by the tcp, rdma, and fc
connect paths.

**5.3 Callees.** `match_int()`; later `nvmf_connect_cmd_prep()` and
`nvme_keep_alive_work()` / `nvme_keep_alive_work_period()`.

**5.4 Reachability.** Root write of a connect string. `nvmf_misc` sets
no mode, and devtmpfs creates the node `0600` root:root. Not reachable
by an unprivileged user under the kernel default.

**5.5 Similar patterns.** The target already rejects an overflowing KATO
(`NVMET_MAX_KATO`). There is no kato sysfs store; `kato` is show-only. A
later Set Features passthrough can still assign `ctrl->kato` in
`nvme_update_keep_alive()` without this check. That is a separate entry
point and does not block this fix.

## Phase 6: This tree

**6.1 Bug present.** `git describe HEAD` is
`v7.3.6-9106-gd1461b6bd0c5b`; Makefile is 7.3.6. At tag `v7.3.6` the
check is still only `if (token < 0)`, and both multiply sites exist
(`fabrics.c` connect command, `core.c` keep-alive timer). Upstream
`95312acf5027` is not an ancestor of `v7.3.6`.

**6.2 Apply.** The `v7.3.6` context matches the patch. Clean apply, no
rework.

**6.3 Already fixed here?** Not in `v7.3.6`. No other host-side bound on
this option.

## Phase 7: Subsystem

NVMe over Fabrics host, `drivers/nvme/host/`. Important for systems that
use NVMe-oF for storage, not a universal core path. The fabrics parser
has been in the tree since 2016 and is still actively fixed.

## Phase 8: Impact and risk

**Who.** Operators of NVMe-oF (tcp, rdma, fc) who pass `keep_alive_tmo`.
Config is `CONFIG_NVME_FABRICS` and a fabrics transport.

**Trigger.** A connect string with `keep_alive_tmo` above 2,147,483
seconds. The kernel default when the option is omitted is 5 seconds.
Only root can write the device node.

**Failure.** Wrong keep-alive contract. On the common `HZ=250` build, a
value such as 4,294,968 seconds programs the controller for a sub-second
timeout while the host timer stays on a multi-day interval. The
controller drops the host. In-flight I/O on that controller fails. This
is not a memory-safety crash. Severity is high for that storage path,
and the trigger is an extreme timeout.

**Risk/benefit.** Benefit: stop a wrapped KATO from silently killing an
NVMe-oF session, consistent with the target fix already in this tree.
Risk: very low (one comparison; only timeouts past about 24.8 days start
failing connect with `-EINVAL`).

## Phase 9: Decision

**For backporting.** Real 32-bit overflow of a connect option; host and
controller timers diverge; NVMe-oF I/O dies; one-line check; maintainer
reviewed; bug present since 2016 and still in 7.3.6; applies as-is; same
class as the stable target fix already in this tree.

**Against.** No crash or CVE; only root, and only a timeout of many
days; no `Cc: stable` and no user report for this specific option. The
bound also rejects some values (about 25 to 49 days) whose unsigned
`kato * 1000` still fits in 32 bits. Those timeouts are not realistic
keep-alives, and the product still fits in signed 32-bit as the
changelog requires.

**Stable checklist.**
1. Obviously correct and tested? **PASS** — one comparison, reviewed by
   Hellwig and Oberman, applied by Busch. v2 changed only the changelog.
2. Fixes a real bug that affects users? **PASS** — wrapped KATO on the
   connect command and a wrapped host timer.
3. Important? **PASS** — wrong keep-alive causes the controller to drop
   the NVMe-oF connection and fail I/O. Trigger is uncommon; outcome is
   serious for storage.
4. Small and contained? **PASS** — one condition in one function.
5. No new features or APIs? **PASS** — rejects values the protocol and
   the timer math cannot represent.
6. Applies to this tree? **PASS** — `v7.3.6` has the old check and the
   multiply sites; no prerequisite missing.

Not a device-id, quirk, DT, build, or documentation exception. It
qualifies as an overflow fix.

## Verification

- [Phase 1] Commit message of upstream `95312acf5027` and the prepared
  commit match the overflow description; tags recorded; pipeline SOB and
  upstream marker ignored.
- [Phase 2] `v7.3.6` `fabrics.c` has `if (token < 0)` only; `token` is
  `int`; `opts->kato` and `ctrl->kato` are `unsigned int`; `match_int()`
  rejects values outside `int` via `simple_strtol`.
- [Phase 2] Multiply sites on `v7.3.6`: `fabrics.c`
  `cpu_to_le32(ctrl->kato * 1000)`; `core.c` `ctrl->kato * HZ / 2` and
  `rq->timeout = ctrl->kato * HZ`.
- [Phase 2] `4294968 * 1000` wraps to 704 in 32 bits; with `HZ=250` that
  product does not wrap. `INT_MAX/1000 * 1200` still fits in `unsigned
  int`.
- [Phase 2] `kernel/Kconfig.hz` defaults to 250; alpha `HZ` goes up to
  1200; generic max is 1000.
- [Phase 3] `038bd4cb6766c` is an ancestor of `v7.3.6`. `884b47ced96c0`
  (`NVMET_MAX_KATO`, `Cc: stable`) is an ancestor. `4a5aeebf1a00` and
  `f92fe8dea19c` are not.
- [Phase 4] `b4 dig -c 95312acf5027` found v2 2/3; `b4 dig -a` showed
  v1→v2 changelog-only change; `b4 dig -w` listed the NVMe maintainers;
  mbox shows Hellwig and Oberman `Reviewed-by` and Keith Busch applying
  it. No NAK.
- [Phase 4] Stable-list search did not find this patch. UNVERIFIED: no
  distro udev rule was checked; the kernel node itself is created
  `0600`.
- [Phase 5] `nvmf_parse_options` has one caller, `nvmf_create_ctrl`,
  reached from `nvmf_dev_write`. No kato sysfs store.
- [Phase 6] `git describe` → `v7.3.6-9106-gd1461b6bd0c5b`; Makefile
  `7.3.6`. Upstream commit is not an ancestor of `v7.3.6`. The pre-fix
  check is in the tag.
- [Phase 8] devtmpfs sets mode `0600` when `miscdevice.mode` is 0;
  `nvmf_misc` does not set `mode`.

**YES**

 drivers/nvme/host/fabrics.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/nvme/host/fabrics.c b/drivers/nvme/host/fabrics.c
index 9d611f922ecb0..c55a5933804b8 100644
--- a/drivers/nvme/host/fabrics.c
+++ b/drivers/nvme/host/fabrics.c
@@ -837,7 +837,7 @@ static int nvmf_parse_options(struct nvmf_ctrl_options *opts,
 				goto out;
 			}
 
-			if (token < 0) {
+			if (token < 0 || token > INT_MAX / 1000) {
 				pr_err("Invalid keep_alive_tmo %d\n", token);
 				ret = -EINVAL;
 				goto out;
-- 
2.53.0

