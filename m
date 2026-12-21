Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797873270;
	b=2pekz2DKIPod7Xleh7sLKLDC3QJY2YiPGU2fmx2SZZpYUL7aZnlyZ9BwMU29ivCJMFbz
	 nSL7ME/V+sqtMWUVuS9wviynOSE1fxOBJZyRxQRvPSI/a8EVxl8WrYAaCLY9j1OmIM/tN
	 x8k9JTTV0XOVen3jLKyAJtqqXtha2cW7TOSAAyF0d0Zu2wGEpJeV7ctUTOuHHTk+V0WBq
	 idxTxfiIVV+hZ23CmUzdZVhcwG28QD3DcF5Rlv05cM44Zin33mxFvkwk5v+Rj/3eFPd6C
	 87m8tXf/bb1YNbViENbiGwKxNSl/cyaWBJ662M3MUuhYK7MUKmSyYydVWa5HfSj1IuA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797873270;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=1NGbqRUGPLs13YmozzQggZOwV+Ucj1kbYBdYD4Ubk7E=;
	b=bddPhP1E38Q4Ko6nm5mNleQDwU1bHduXECJOO7SBu7usUYE3e4cQtBSDGoPvs+8eJric
	 Ecft0lGjoZiGpw9BJ8onvpXuCWWsgk2drrlX4n/Iy6vJVFPXDdkn7GPgqVKyBv6SeiZBJ
	 ZtoRrtKEg/+7zcCoD0avzAzTISAYHMDh9FXTBpNsdZeg9ViglfApWEcOGI5vu3fKU20Cn
	 HUahb194uOieIZslOKokpnA/XeQJwHleJ94NLxlfaeIofvdRxaRUzvlYUHe4s9Dyfw8OT
	 J2IJMnp9gt3BB9ANUFCDLuc4lTW1ZyVdEIWzjYjz6t52B3EabZWn2bS3sGi6o2XXhnw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fM6jv1h2;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6DFEA60A3803;
	Mon, 21 Dec 2026 17:14:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fM6jv1h2
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 308DD1F00AC4;
	Mon, 21 Dec 2026 17:14:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797873270;
	bh=1NGbqRUGPLs13YmozzQggZOwV+Ucj1kbYBdYD4Ubk7E=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=fM6jv1h2204qmZ9vyDZ8Jd4JsedDr/V1aQsBWkHp38dJM5zla+x2zVU7qw0eBghVJ
	 2M+/NzcuJFs9DC4PZeEN7y5Rs52h7+l/B+Q+5Ui0KUaFF/K95+EyiksXwC//NgL4Ck
	 QGG+f3VktNLDrV5WZEzypdKhoFhUXcb7t10hig/5TVWDXiq7pCX6X/G2CJOD5w3dsF
	 DQC5ZV3Meu+yUrhTBZLNPnylhLZoSkm0Z+mchTsikBV3UINIg6UBWoLdfDHb15JvU1
	 iUo8EyJhrSDtJ1SzuiyBHikVE5oip8YrwfMN5bjqetgC4cueKk09JGTrW22hdd3SGS
	 x6/slXZRQtmEQ==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Michael Bommarito <michael.bommarito@gmail.com>,
	Richard Weinberger <richard@nod.at>,
	Johannes Berg <johannes.berg@intel.com>,
	Sasha Levin <sashal@kernel.org>,
	anton.ivanov@cambridgegreys.com,
	johannes@sipsolutions.net,
	linux-um@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.1] um: virtio_uml: fix heap overflow in vhost_user_get_config()
Date: Mon, 21 Dec 2026 11:49:14 -0500
Message-ID: <20261221171316.1184659-39-sashal@kernel.org>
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

From: Michael Bommarito <michael.bommarito@gmail.com>

[ Upstream commit e6d11b42861a469a66b1576f7dade053343cfd03 ]

vhost_user_get_config() sizes its reply buffer from header + payload:

	size_t payload_size = sizeof(msg->payload.config) + cfg_size;
	size_t msg_size = sizeof(msg->header) + payload_size;
	...
	msg = kzalloc(msg_size, GFP_KERNEL);

but then receives the response with msg_size as the payload cap:

	rc = vhost_user_recv_resp(vu_dev, msg, msg_size);

vhost_user_recv() reads the header, then full_read()s header.size bytes
into &msg->payload after checking only "size > max_payload_size". The
payload area is msg_size - sizeof(msg->header) == payload_size bytes, so
passing msg_size as the cap lets a peer set header.size up to msg_size
and write sizeof(struct vhost_user_msg_header) (12) bytes past the end
of the kzalloc(msg_size) buffer -- a slab out-of-bounds write of
peer-controlled content.

Pass payload_size, which is the size the payload area was allocated for.

A malicious or compromised vhost-user backend triggers this during
device probe (vu_get -> vhost_user_get_config) with no guest action,
which matters in the confidential-computing model where the guest does
not trust the device backend.

Assisted-by: Claude:claude-opus-4-8
Signed-off-by: Michael Bommarito <michael.bommarito@gmail.com>
Reviewed-by: Richard Weinberger <richard@nod.at>
Link: https://patch.msgid.link/20260622124750.1694957-1-michael.bommarito@gmail.com
Signed-off-by: Johannes Berg <johannes.berg@intel.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

**Backport `e6d11b42861a` to the checked-out Linux v7.3.6 tree.** Its
UML virtio driver allows a backend reply to write up to 12 bytes past
the requested heap allocation. The patch corrects one receive limit,
applies cleanly, and preserves valid configuration reads. I tested the
fixed functions with mocked transport I/O. [Local receive
check](/home/sasha/linux-cve/arch/um/drivers/virtio_uml.c:156) ·
[Affected call](/home/sasha/linux-cve/arch/um/drivers/virtio_uml.c:571)

## Verification

### Phase 1 — Commit message

| Step | Record: |
|---|---|
| 1.1 Subject | `git log` on the named upstream ref identified
`e6d11b42861a`. Subsystem `um: virtio_uml`, verb `fix`, intent to
correct a heap overflow in `vhost_user_get_config()`. |
| 1.2 Tags | The Git message contains `Assisted-by: Claude:claude-
opus-4-8`, `Signed-off-by: Michael Bommarito
<michael.bommarito@gmail.com>`, `Reviewed-by: Richard Weinberger
<richard@nod.at>`, the `Link` below, and `Signed-off-by: Johannes Berg
<johannes.berg@intel.com>`. It contains no `Fixes`, `Reported-by`,
`Tested-by`, `Acked-by`, or stable `Cc` trailer. [Submission linked by
the commit](https://patch.msgid.link/20260622124750.1694957-1-
michael.bommarito@gmail.com) |
| 1.3 Body | The author describes a backend-controlled out-of-bounds
write during a configuration read and identifies device probe as a
reachable path. The body gives the size arithmetic. It names no affected
release and includes no crash trace or observed deployment incident. |
| 1.4 Hidden fix | The subject explicitly identifies the bug. The
implementation confirms a memory-safety correction. |

### Phase 2 — Diff and correctness

| Step | Record: |
|---|---|
| 2.1 Inventory | `git show --numstat` and the full diff show one file,
`arch/um/drivers/virtio_uml.c`, one function, one hunk, **+1/−1**. |
| 2.2 Before and after | On the normal `GET_CONFIG` reply path, the
caller changes the receive cap from `msg_size` to `payload_size`. The
allocation includes the header and payload. The receiver consumes the
header separately, checks the advertised length, then reads into
`&msg->payload`. [Allocation and call](/home/sasha/linux-
cve/arch/um/drivers/virtio_uml.c:548) · [Receiver](/home/sasha/linux-
cve/arch/um/drivers/virtio_uml.c:151) |
| 2.3 Mechanism | The packed header has three `u32` fields and occupies
12 bytes. The old limit therefore exceeds the destination capacity by 12
bytes. The caller’s subsequent exact-size check runs **after** the
payload read, too late to protect the allocation. [Wire
layout](/home/sasha/linux-cve/arch/um/drivers/vhost_user.h:71) · [Post-
read check](/home/sasha/linux-cve/arch/um/drivers/virtio_uml.c:579) |
| 2.4 Fix quality | The new cap equals the allocated space starting at
the payload. I compiled the candidate’s getter and receive functions
against the local wire header with mock I/O. Across three offsets and
four widths, all **12 exact-size replies** returned the expected data.
All **12 oversized header-only cases** took the `-EPROTO` path before a
body read and left the caller’s output untouched. |

### Phase 3 — Git history

| Step | Record: |
|---|---|
| 3.1 Blame and introduction | `git blame` attributes the current call
spelling to `2cd097ba8c05`, which introduced the response wrapper.
Reading that diff and its predecessor shows that **`5d38f324993f`
introduced the bug** with the original driver: it passed `msg_size` to
the earlier receiver, which also read into the payload. Ancestry checks
place the introduction after v5.3 and in v5.4-rc1 and v5.4. Both commits
are ancestors of local `HEAD`. |
| 3.2 `Fixes` target | There is no `Fixes` trailer to follow. The
original driver diff independently establishes the introduction. |
| 3.3 File history | The latest 20 local file commits include mconsole
device addition, probe lifetime handling, locking changes, and a
`SET_MEM_TABLE` send-size fix. Inspection of the current getter confirms
the incorrect receive cap survived them. |
| 3.4 Author | The path-limited author log shows other UML contributions
by Michael Bommarito, including `af421e9aed392` and `91e901c65b4da`. The
local UML maintainer entry lists Richard Weinberger, Anton Ivanov, and
Johannes Berg. [MAINTAINERS](/home/sasha/linux-cve/MAINTAINERS:28498) |
| 3.5 Prerequisites | The patch references no prerequisite commit. The
local function already computes `payload_size` and the receiver already
accepts a payload cap. The candidate is an ancestor of the named
mainline ref `origin/master`. |

### Phase 4 — Mailing-list evidence

| Step | Record: |
|---|---|
| 4.1 Submission and review | `b4 dig -c e6d11b42861a` matched the
submission by patch ID. `-a` found one revision, v1, dated June 22,
2026. The `-m` thread contained the submission and Weinberger’s July 22
`Reviewed-by` reply. That reply raised no objection, requested no
change, and made no stable nomination. [Review thread](https://lore.kern
el.org/all/20260622124750.1694957-1-michael.bommarito@gmail.com/T/) |
| 4.2 Recipients | `b4 dig -w` listed all three UML maintainers, Kees
Cook, Tiwei Bie, Michael Bommarito, `linux-um`, and `linux-kernel`.
Weinberger is the reviewer evidenced by the thread. |
| 4.3 Bug report | The commit link resolves through `b4` to the patch
submission. The retrieved thread contains no separate user report,
sanitizer result, or affected-user count. |
| 4.4 Series | `b4 -a` and the author/subject archive searches found a
standalone `[PATCH]` and its review. No companion patch or later
revision surfaced. |
| 4.5 Stable discussion | **Unverified beyond the original thread.**
Direct lore requests returned HTTP 403, the web search returned no
result, and the stable-list-specific `b4` query returned a server error
after retrying with the client initialized. The broader subject query
returned the submission and review. The verdict does not rely on stable-
list history. |

### Phase 5 — Code semantics and reachability

| Step | Record: |
|---|---|
| 5.1 Modified function | The diff changes only
`vhost_user_get_config()`. Semcode was unavailable, so I traced
references with `git grep`, `rg`, and direct source inspection. |
| 5.2 Caller | `vu_get()` is the sole direct caller. It is registered as
the UML transport’s `virtio_config_ops.get` callback.
[Caller](/home/sasha/linux-cve/arch/um/drivers/virtio_uml.c:835) ·
[Callback table](/home/sasha/linux-
cve/arch/um/drivers/virtio_uml.c:1116) |
| 5.3 Callees | The getter allocates with `kzalloc()`, sends the
request, receives through `vhost_user_recv_resp()` and
`vhost_user_recv()`, then validates and copies the configuration.
Receive errors go to `kfree(msg)`. [Getter](/home/sasha/linux-
cve/arch/um/drivers/virtio_uml.c:543) |
| 5.4 Probe path | `virtio_uml_probe()` connects the backend socket and
registers the virtio device. One concrete consumer is virtio-blk:
`virtio_dev_probe()` dispatches to `virtblk_probe()`, which calls
`virtblk_update_capacity()`. Its `virtio_cread()` reaches the
transport’s `.get`. This configuration read can therefore occur during
probe without a guest application issuing I/O. [UML
registration](/home/sasha/linux-cve/arch/um/drivers/virtio_uml.c:1227) ·
[Virtio probe dispatch](/home/sasha/linux-
cve/drivers/virtio/virtio.c:349) · [Block probe](/home/sasha/linux-
cve/drivers/block/virtio_blk.c:1530) · [Capacity
read](/home/sasha/linux-cve/drivers/block/virtio_blk.c:925) ·
[Accessor](/home/sasha/linux-cve/include/linux/virtio_config.h:574) |
| 5.5 Sibling paths | The other direct response-helper caller,
`vhost_user_recv_u64()`, already passes the integer payload size. The
separate request receiver counts its payload storage plus its explicit
extension. Both corroborate the helper’s payload-only contract. [Integer
reply](/home/sasha/linux-cve/arch/um/drivers/virtio_uml.c:199) ·
[Request buffer](/home/sasha/linux-cve/arch/um/drivers/virtio_uml.c:386)
|

### Phase 6 — Applicability to this checkout

| Step | Record: |
|---|---|
| 6.1 Local tree | `git describe HEAD` returned **v7.3.6**, at
`1a0388846138`. The Makefile reports `7.3.6`. The incorrect argument is
present at line 571. Initial sandbox startup failed because `/tmp` had
exhausted its inodes. The read-only checkout checks succeeded on retry.
The matching project directory had no `memory` subdirectory. [Local
call](/home/sasha/linux-cve/arch/um/drivers/virtio_uml.c:571) |
| 6.2 Clean application | `git apply --check --verbose` succeeded. Local
`HEAD`, the working file, and the candidate’s parent all have the same
driver blob, `7425a8548141a`. **No adjustment is needed.** |
| 6.3 Equivalent fix | The candidate is outside local `HEAD`’s ancestry.
A file-scoped history search found no matching corrective change. More
decisively, the local source still performs the payload read with the
excessive cap. |

### Phase 7 — Subsystem context

| Step | Record: |
|---|---|
| 7.1 Criticality | **PERIPHERAL by reach**: this is the architecture-
specific User-Mode Linux virtio transport. Its Kconfig entry identifies
it as the driver for virtio devices over vhost-user sockets.
[Kconfig](/home/sasha/linux-cve/arch/um/drivers/Kconfig:142) |
| 7.2 Activity | The 20-entry `arch/um` history shows active
maintenance, including time-travel scheduling and host compatibility
fixes. Driver-specific blame dates this particular defect to the
original implementation. |

### Phase 8 — Impact and risk

| Step | Record: |
|---|---|
| 8.1 Affected population | UML instances using `CONFIG_VIRTIO_UML`, a
configured vhost-user backend, and negotiated
`VHOST_USER_PROTOCOL_F_CONFIG`. The getter returns early when that
protocol feature is absent. [Feature negotiation](/home/sasha/linux-
cve/arch/um/drivers/virtio_uml.c:510) · [Getter
guard](/home/sasha/linux-cve/arch/um/drivers/virtio_uml.c:552) |
| 8.2 Trigger | A configuration read must receive a malformed backend
reply. Probe supplies an ordinary opportunity for the read. The failure
depends on reply length and requires no timing race. A standalone
trigger by an unprivileged guest process and real-world occurrence rates
are unverified. |
| 8.3 Severity | **HIGH** for the affected instance: backend-controlled
data can be written beyond a kernel heap allocation. The code
establishes the overwrite. A resulting panic, privilege escalation, or
deployment incident was not demonstrated. |
| 8.4 Risk–benefit | **High benefit for affected users, low regression
risk.** The one-argument change rejects oversized replies before
copying. Valid replies retain their expected size and passed the focused
test. Live UML/backend integration remains untested here. |

### Phase 9 — Stable decision

| Step | Record: |
|---|---|
| 9.1 Evidence balance | In favor: a demonstrable heap bound violation,
a verified probe caller, maintainer review, focused test coverage, and
an exact local preimage. The exposure is limited to the configured UML
transport. Remaining uncertainties are live integration, observed
incidents, and wider stable-list discussion. |
| 9.2 Stable rules | **1. Correct and tested — PASS**, from the size
invariant and 24 mock-I/O cases. **2. Real bug — PASS**, the local
receiver accepts more bytes than its destination holds. **3. Important —
PASS**, kernel heap overwrite. **4. Contained — PASS**, one argument in
one function. **5. No new feature or API — PASS**, the existing helper
receives its intended bound. **6. Applies locally — PASS**, verified by
blob identity and dry-run. [Local stable rules](/home/sasha/linux-
cve/Documentation/process/stable-kernel-rules.rst:8) |
| 9.3 Exception | None needed. The patch qualifies directly as a memory-
safety fix. |
| 9.4 Decision | Backport the upstream hunk unchanged to this checkout.
|

**YES**

 arch/um/drivers/virtio_uml.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/arch/um/drivers/virtio_uml.c b/arch/um/drivers/virtio_uml.c
index 7425a8548141a..38e960bec9e65 100644
--- a/arch/um/drivers/virtio_uml.c
+++ b/arch/um/drivers/virtio_uml.c
@@ -568,7 +568,7 @@ static void vhost_user_get_config(struct virtio_uml_device *vu_dev,
 		goto free;
 	}
 
-	rc = vhost_user_recv_resp(vu_dev, msg, msg_size);
+	rc = vhost_user_recv_resp(vu_dev, msg, payload_size);
 	if (rc) {
 		vu_err(vu_dev,
 		       "receiving VHOST_USER_GET_CONFIG response failed: %d\n",
-- 
2.53.0

