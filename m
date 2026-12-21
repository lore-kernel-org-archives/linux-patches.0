Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797874872;
	b=mFcu/q5koV7REJ0mmHvvD//Pen1Kh39Pu+JCzeMAtWrlbEBSUxo56XGfgu+YQMKcrQiZ
	 lOsVunxhtknsJ6tEJKReWjV775kSSyhsln3Ijfsrxshzq3Jly/JHXyL8n6ptkhj6SIdol
	 Zx4Alb60yui6ApC7p5TVdyNqnX9hxNMHz580AjW5PI0sbFSgd/u6HAFYcbrgr3bfY/5RZ
	 p9T83oideM+8qEQ58hwKzkfI6eGhnW+l2EwPxvVicY+weLuPMcA+8+3oSQjGAqNqNj1DM
	 fWjFZYo6wkLKmac+B0+IMD3mFguskrR6jW5QjAAMVzy3wJ+uM/VDTO0o7uxfMFl0duQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797874872;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=C08HUZWnTxqYyirDp4d3W3sLehPVL9r5GmWBnjAns+U=;
	b=wRhzz0bO0g+2h/IvfOJZBdHxLSK1Ykep704Mm80jpNwSlj/kZ/OKUsCuAl+RIkCid1hk
	 SMMpeqpOymH+Qv0Gktx8znMD/wccp/bgYP+geXKk2t5WOb0ZggpBl933k2OAbI0mhoea8
	 jPZKtM0bu4YxL+aqlZUpEi9D7TMyiVW6ipLC8x6hcOT6y9FjagxD8ZESHx+3jVBfBIsCi
	 PubhDOnq3W6UEwOAsu0kG/Y6xBQVkpZVOyTwrZYCNM73SzHlQtyqAQHGRErwAFWPX3IDX
	 VtCb8/kdYXAW/QYm7zUVnmgXtK/3K7zvHvov+m4OBttcuJHVTjUO5+gv8bWcgf8NG/w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TdWhbhkh;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C46266084EBE;
	Mon, 21 Dec 2026 17:41:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TdWhbhkh
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1AF831F008B3;
	Mon, 21 Dec 2026 17:41:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797874872;
	bh=C08HUZWnTxqYyirDp4d3W3sLehPVL9r5GmWBnjAns+U=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=TdWhbhkhG/U4bR2YM78YXsyqVyQk+Uc7ZQ8mah6ExdIbLL4H6Ath5GI5nTzb8LzPY
	 kZXZXD2nZsoxAigt3+iUvgwvW6xBD0GkfeZm3oeHofn1SdFZF7YDDxImm9urU+S5e4
	 ZwxfuWxp+2BYXinj29ZJPBR/ie18uCA9QyO+JwtJcZEqAc66VLWMLvSUY3wryKSfil
	 DgfL6V48/SkVgDy22iqh8vxMkwLXtektQYkUsDNh2BCQlHIAiHclJRXGyzaqHQBFsn
	 nmtPf6VuLrYuEQcoYT5Bba45bnS3jBZ7j1veh1gQbIbD1hRLX74Ct4v8R7yrycCWno
	 1um5I7/9o77ww==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Jeff Layton <jlayton@kernel.org>,
	Chuck Lever <cel@kernel.org>,
	Sasha Levin <sashal@kernel.org>,
	chuck.lever@oracle.com,
	trond.myklebust@hammerspace.com,
	anna@kernel.org,
	davem@davemloft.net,
	edumazet@google.com,
	kuba@kernel.org,
	pabeni@redhat.com,
	linux-nfs@vger.kernel.org,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.1] SUNRPC: bound the local rpcbind client timeout to 1s
Date: Mon, 21 Dec 2026 12:03:45 -0500
Message-ID: <20261221171316.1184659-910-sashal@kernel.org>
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

From: Jeff Layton <jlayton@kernel.org>

[ Upstream commit 17ceb2fecc7c0910b36548413ff14da5dc8cc72e ]

The kernel's local rpcbind client uses the transport defaults: a 10s major
timeout for AF_LOCAL, and 60s for the loopback TCP fallback.
xprt_calc_majortimeo() returns to_initval when to_increment is 0.

Those calls are synchronous, and they run under nfsd_mutex. One operation
makes several of them. rpcb_create_local() tries up to three client
creations, and svc_register() sends one call for each program and version.
A local rpcbind that accepts the connection but never replies stalls every
one of these calls. The accumulated hold is long enough to trip the
hung-task watchdog on other NFSD netlink operations. The holder itself
waits killably and escapes the watchdog:

  INFO: task hung in nfsd_nl_cache_flush_doit

The local rpcbind is on loopback or on an AF_LOCAL socket, and it answers
in microseconds. Bound its client to one attempt of 1s.

This shortens the stall. It does not remove the stall, and it is not free.
Registration stays synchronous and stays fatal. An rpcb_create_local()
failure aborts nfsd_create_serv() through svc_bind(), and an
svc_register() failure makes svc_setup_socket() fail. An rpcbind that is
merely slow to be scheduled can therefore now fail server startup, where
it succeeded before. The real fix is to make the registration
asynchronous.

Assisted-by: LLM
Link: https://syzkaller.appspot.com/bug?extid=c7eae0eb80858a2dba0f
Signed-off-by: Jeff Layton <jlayton@kernel.org>
Link: https://patch.msgid.link/20260901-nfsd-nl-hang-v5-4-a540d86668b0@kernel.org
Signed-off-by: Chuck Lever <cel@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

**Backport `17ceb2fecc7c` to the checked-out Linux v7.3.6 tree.** This
tree already skips later listener registrations after rpcbind fails to
answer. It still waits for the first registration and performs
synchronous calls to clear stale registrations while holding the global
`nfsd_mutex`. Those calls can each wait 10 seconds on AF_LOCAL or 60
seconds on loopback TCP. The author measured the proposed one-second
timeout on both transports, and the patch applies and compiles here. The
principal regression risk is that a slow local rpcbind can miss the
shorter deadline, leaving a listener unregistered or causing a startup
path to fail. [Author’s
measurements](https://lore.kernel.org/r/20260810-nfsd-nl-
hang-v1-0-2519fdd5bc1a@kernel.org) · [Local service
setup](/home/sasha/linux-cve/net/sunrpc/svc.c:301) · [Local listener
fallback](/home/sasha/linux-cve/fs/nfsd/nfsctl.c:2213)

### Phase 1 — Commit message

| Step | Record: |
|---|---|
| 1.1 | **SUNRPC**, verb **bound**. Set a one-second reply timeout for
the kernel’s local rpcbind client. |
| 1.2 | All trailers, in order: `Assisted-by: LLM`, `Link:` to the
syzbot report, `Signed-off-by: Jeff Layton <jlayton@kernel.org>`,
`Link:` to the v5 submission, `Signed-off-by: Chuck Lever
<cel@kernel.org>`. There are no `Fixes`, `Reported-by`, `Tested-by`,
`Reviewed-by`, `Acked-by`, or `Cc` trailers. The syzbot attribution
comes from the linked report. [Bug
report](https://syzkaller.appspot.com/bug?extid=c7eae0eb80858a2dba0f) ·
[Original submission](https://patch.msgid.link/20260901-nfsd-nl-
hang-v5-4-a540d86668b0@kernel.org) |
| 1.3 | The body describes sequential RPC waits under `nfsd_mutex`.
Another task waiting for that mutex is reported hung in
`nfsd_nl_cache_flush_doit()`. The author identifies both the remaining
synchronous wait and the risk to startup. The body gives no affected
kernel version. |
| 1.4 | This is an explicit mitigation for a reported stall. It changes
how long an unanswered RPC occupies an NFSD administrative operation. |

### Phase 2 — Diff and correctness

| Step | Record: |
|---|---|
| 2.1 | One file, `net/sunrpc/rpcb_clnt.c`, **12 additions, zero
deletions**. The patch adds one private constant and changes two
existing functions, `rpcb_create_af_local()` and
`rpcb_create_local_net()`. |
| 2.2 | The first hunk defines `rpcb_local_timeout` with initial and
maximum values of `HZ` and zero retries. The second passes it to the
AF_LOCAL constructor. The third passes it to the loopback TCP
constructor. Both previously omitted `.timeout`. |
| 2.3 | The mechanism is excessive synchronous waiting under a shared
mutex. The RPC layer uses the transport default when the caller omits a
timeout and copies an explicit timeout into the client otherwise. With
the existing zero increment, the initial major deadline is 10 or 60
seconds despite the defaults’ retry count of two. The candidate changes
that deadline to one second per unanswered RPC. [Client timeout
selection](/home/sasha/linux-cve/net/sunrpc/clnt.c:414) · [Major timeout
calculation](/home/sasha/linux-cve/net/sunrpc/xprt.c:654) |
| 2.4 | The implementation is surgical and uses an existing interface.
The policy change is consequential: a mandatory registration whose reply
arrives after one second could previously succeed. The full operation
can still take longer than one second because it can issue multiple
calls. [Socket error path](/home/sasha/linux-
cve/net/sunrpc/svcsock.c:1543) |

### Phase 3 — Git history

| Step | Record: |
|---|---|
| 3.1 | Blame and release-tag ancestry show that `2a76b3bfa229`
introduced TCP local upcalls in v2.6.33, `7402ab19cdd5` added AF_LOCAL
upcalls in v3.0, and `626590ea4c93` added the abstract-socket attempt in
v6.5. The listener-set interface arrived with `16a471177496` in v6.10.
The specific cache-flush waiter arrived with `70b7e3526c53` in v7.2. The
reported symptom combines code introduced at different times. |
| 3.2 | No `Fixes` target to follow. The introducing commits for the
local transports and the two netlink operations were checked
independently. |
| 3.3 | Relevant local history includes `9abeb05bce3f` preserving the
first registration error, `71e4208acad0` identifying unanswered calls,
and `76ca00a4eca5` skipping later listener registrations after such a
failure. The candidate was patch 4 of 15 upstream. |
| 3.4 | `MAINTAINERS` lists both author Jeff Layton and committer Chuck
Lever as NFSD, SUNRPC, and lockd server maintainers. Layton also
authored the related registration-error and listener changes.
[Maintainer entry](/home/sasha/linux-cve/MAINTAINERS:14178) |
| 3.5 | No prerequisite is missing. The timeout field, client-copy
logic, v4 clone inheritance, and both constructors exist locally. The
other series patches change how many operations are attempted. This
patch independently changes the cost of each unanswered operation. |

### Phase 4 — Mailing list and bug report

| Step | Record: |
|---|---|
| 4.1 | `b4 dig` matched the commit by patch ID to v5 04/15. I retrieved
v1 through v5 and compared the timeout fields and both assignments. They
are identical across the five revisions. In v2 review, Lever said the
timeout patch, then numbered 5, needed no change. His request to drop v2
patch 4 concerned registration rollback. V5 was the latest matching
revision found. [V2 review](https://lore.kernel.org/r/a33c928b-d579-
47c5-8a54-714277398f05@app.fastmail.com) · [V5
submission](https://patch.msgid.link/20260901-nfsd-nl-
hang-v5-4-a540d86668b0@kernel.org) |
| 4.2 | `b4 dig -w` confirmed recipients including Lever, NeilBrown,
Olga Kornievskaia, Trond Myklebust, Anna Schumaker, and the linux-nfs,
netdev, linux-kernel, and linux-kselftest lists. NeilBrown specifically
favored making the local ping fail sooner in the original bug
discussion. Lever acknowledged upstream application of the series.
[NeilBrown’s reply](https://lore.kernel.org/r/178467050196.3371781.37581
58560019971518@noble.neil.brown.name) |
| 4.3 | The July 16 syzbot report recorded a task blocked for **more
than 143 seconds** at commit `44696aa3a489`. The dashboard shows the
cache-flush waiter and a listener-set task holding `nfsd_mutex`. The
original report had no reproducer, and the displayed dashboard rows had
empty C and syz reproducer fields. The trace identifies the mutex holder
but does not establish which RPC, if any, was outstanding in that
sample. The number of affected production users is unknown. [Syzbot
report and lock
trace](https://syzkaller.appspot.com/bug?extid=c7eae0eb80858a2dba0f) |
| 4.4 | Layton reported measuring **10 to 1 seconds on AF_LOCAL and 60
to 1 seconds on TCP** per unanswered call. The series also addressed
repeated registrations and unregistrations and added listener selftests.
His later report that a reproducer appeared fixed concerned the combined
series. [Timing measurements](https://lore.kernel.org/r/20260810-nfsd-
nl-hang-v1-0-2519fdd5bc1a@kernel.org) · [V3 cover
letter](https://lore.kernel.org/r/20260828-nfsd-nl-
hang-v3-0-55026685c75d@kernel.org) · [V5 series
contents](https://lkml.iu.edu/2609.0/01587.html) |
| 4.5 | The stable archive contains discussion of the same bug ID in
connection with listener validation and skipping subsequent
registrations. I found no timeout-specific stable nomination, objection,
or reason for exclusion in the searches performed. [Related v7.3 stable-
list posting](https://lore.kernel.org/stable/20261113153753.916913288@li
nuxfoundation.org/) |

### Phase 5 — Code semantics and reachability

| Step | Record: |
|---|---|
| 5.1 | The modified functions are `rpcb_create_af_local()` and
`rpcb_create_local_net()`. The nearby `rpcb_set_local()` appears as diff
context only. |
| 5.2 | The abstract-socket and pathname helpers both call
`rpcb_create_af_local()`. `rpcb_create_local()` tries those helpers in
sequence and calls `rpcb_create_local_net()` if both fail. It first
checks for a cached per-network-namespace client. [Local client
selection](/home/sasha/linux-cve/net/sunrpc/rpcb_clnt.c:345) |
| 5.3 | Both constructors call `rpc_create()`, try
`rpc_bind_new_program()` for rpcbind v4, and publish the client through
`rpcb_set_local()`. The AF_LOCAL base client pings at creation. TCP sets
`NOPING` for the base client, but its v4 clone pings and inherits the
timeout. A failed v4 probe can leave the v2 client usable. [TCP
constructor](/home/sasha/linux-cve/net/sunrpc/rpcb_clnt.c:298) · [Clone
and ping](/home/sasha/linux-cve/net/sunrpc/clnt.c:1082) |
| 5.4 | The administrative path is `nfsd_nl_listener_set_doit()` →
`nfsd_create_serv()` → `svc_bind()` → `svc_rpcb_setup()` →
`rpcb_create_local()`. Setup also clears stale registrations. Socket
listener creation reaches `svc_register()` and then
`rpcb_register_call()`, which calls `rpc_call_sync()`. Cache flush takes
the same mutex. Synchronous RPC waits can sleep killably, a state the
hung-task detector skips. [Listener path](/home/sasha/linux-
cve/fs/nfsd/nfsctl.c:2111) · [Synchronous call](/home/sasha/linux-
cve/net/sunrpc/rpcb_clnt.c:403) · [Watchdog state
check](/home/sasha/linux-cve/kernel/hung_task.c:106) |
| 5.5 | Remote rpcbind lookup has a separate constructor that already
passes the requesting client’s timeout. The one-second setting is
confined to the two local constructors. Lockd also uses the shared local
service-binding path. [Remote lookup](/home/sasha/linux-
cve/net/sunrpc/rpcb_clnt.c:749) · [Lockd setup](/home/sasha/linux-
cve/fs/lockd/svc.c:222) |

### Phase 6 — Applicability to this checkout

| Step | Record: |
|---|---|
| 6.1 | `git describe HEAD` returned **v7.3.6**, commit `1a0388846138`;
the Makefile agrees. Both constructors still omit `.timeout`, and the
10- and 60-second transport defaults are present. [AF_LOCAL
default](/home/sasha/linux-cve/net/sunrpc/xprtsock.c:3272) · [TCP
default](/home/sasha/linux-cve/net/sunrpc/xprtsock.c:3417) |
| 6.2 | **Clean application.** `git apply --check` passed with the exact
upstream diff. I applied it to a temporary copy of the local source and
compiled `rpcb_clnt.o` successfully using the checkout’s prepared x86-64
headers and configuration. No source adjustment was necessary. |
| 6.3 | The local listener loop retries a failed listener anonymously
after a detected no-answer error and skips registration for remaining
entries in that request. However, `svc_register()` can still advance to
another program, and `svc_unregister()` still walks every non-hidden
program/version without stopping on silence. The latter runs during both
setup and cleanup. The existing mitigation therefore leaves substantial
waits that this patch shortens. [Listener retry](/home/sasha/linux-
cve/fs/nfsd/nfsctl.c:2217) · [Registration loop](/home/sasha/linux-
cve/net/sunrpc/svc.c:1238) · [Unregistration loop](/home/sasha/linux-
cve/net/sunrpc/svc.c:1301) |

### Phase 7 — Subsystem context

| Step | Record: |
|---|---|
| 7.1 | **IMPORTANT.** This is the SUNRPC local service-registration
path used by NFSD and lockd. The observed impact is on NFS server
administration. |
| 7.2 | The last 20 path-limited SUNRPC commits show active maintenance,
including November changes to rpcbind error reporting, sockets, TLS, and
RPC-over-RDMA. The timeout defaults themselves are longstanding, as
established by blame. |

### Phase 8 — Impact and risk

| Step | Record: |
|---|---|
| 8.1 | Affected systems run a kernel RPC service that uses local
rpcbind. The reported waiter requires NFSD. The workspace’s existing
`.config` enables SUNRPC but disables NFSD and hung-task detection,
which limits what the local object build verifies. |
| 8.2 | The relevant condition is a local daemon that accepts a
connection but does not answer promptly while an administrative
operation holds the mutex. Both listener-set and cache-flush require
`CAP_NET_ADMIN` in the initial user namespace. Production frequency is
unverified. [NFSD operation permissions](/home/sasha/linux-
cve/fs/nfsd/netlink.c:153) · [Generic netlink check](/home/sasha/linux-
cve/net/netlink/genetlink.c:1182) · [Capability
namespace](/home/sasha/linux-cve/net/netlink/af_netlink.c:883) |
| 8.3 | **HIGH for NFSD administrative availability.** A cache flush
waited over 143 seconds, and the source permits several timeout
intervals under the same global lock. The evidence establishes a
prolonged control-plane stall. It establishes neither permanent deadlock
nor data corruption. |
| 8.4 | **High benefit when rpcbind is unresponsive, moderate behavioral
risk.** A mandatory registration can fail sooner if the daemon is merely
delayed. On this tree, netlink can recover the socket anonymously and
warn that registration was skipped. Other paths propagate the error,
including socket setup for an existing file descriptor and service
creation if binding fails. The verified reduction across setup and
cleanup favors backporting. [Service-creation error](/home/sasha/linux-
cve/fs/nfsd/nfssvc.c:630) · [File-descriptor listener
path](/home/sasha/linux-cve/fs/nfsd/nfsctl.c:748) · [Netlink
warning](/home/sasha/linux-cve/fs/nfsd/nfsctl.c:2256) |

### Phase 9 — Stable decision

**9.1 Record:** Evidence for inclusion is the observed mutex stall,
measured reduction on both transports, residual sequential waits in
v7.3.6, maintainer review, and successful local application and
compilation. The argument against is the shorter grace period for a
functioning but delayed daemon, especially on mandatory registrations.
Production scheduling latency, the production incidence of either
failure, and the effect of this patch alone on the exact syzbot case
remain unverified.

**9.2 Record:**

| Stable criterion | Result | Evidence |
|---|---|---|
| Obviously correct and tested | **PASS** | The timeout calculation
agrees with the author’s measured result on both transports. The patched
translation unit compiled locally. |
| Fixes a real user-visible bug | **PASS** | Synchronous local RPC can
hold up unrelated NFSD administration. The reported cache-flush wait
exceeded 143 seconds. |
| Fixes an important issue | **PASS** | Prolonged loss of administrative
responsiveness while a global mutex is held. |
| Small and contained | **PASS** | Twelve added lines in one file. |
| No new feature or API | **PASS** | Two existing constructors use an
existing private timeout mechanism. |
| Applies to the local tree | **PASS** | Exact diff passed `git apply
--check` and compiled without adjustment. |

**9.3 Record:** No device-ID, quirk, device-tree, build, or
documentation exception applies. This qualifies under the ordinary hang-
fix rule. [Local stable rules](/home/sasha/linux-
cve/Documentation/process/stable-kernel-rules.rst:9)

**9.4 Record:** Include the commit for v7.3.6. The decisive evidence is
that even one listener operation can still incur several long waits
under `nfsd_mutex`, including during stale-registration cleanup before
the local listener fallback takes effect.

### Verification

| Phase | Actions and results |
|---|---|
| 1 | Identified the repository, HEAD, and version with `git rev-parse`,
`git describe HEAD`, and the Makefile. Located the upstream commit by
subject in path-limited history and read its full message. The subject
lookup on the local `master` ref had no match. The `v7.4-rc1` lookup
found `17ceb2fecc7c`, and ancestry against `origin/master` confirmed
upstream inclusion. |
| 2 | Compared the two supplied Git blobs, the upstream diff, and its
`--numstat`. All agree on the 12 additions. Read the client allocation,
clone, soft-timeout, and transport deadline code to verify what the
fields do. |
| 3 | Ran line-limited blame on the constructors, defaults, and cache-
flush waiter. Checked commit subjects and release boundaries with `git
show` and `git merge-base --is-ancestor`. Reviewed file history, author
history, and function- and subject-filtered history restricted to the
affected paths. Checked `MAINTAINERS`. |
| 4 | The first bounded `b4 dig -c` timed out. A retry matched v5 by
patch ID, and `b4 dig -w` returned the recipients. `b4 dig -a` timed
out, so I retrieved and compared all five archived revisions using
`lei`. Direct lore web access also failed, including an HTTP 403 on the
raw message. `lei` supplied the original bug thread, series threads, and
stable-list results. Checked the syzbot dashboard, displayed reproducer
columns, cover-letter measurements, review replies, and series selftest
descriptions. |
| 5 | No semcode tools were available. Used `git grep`, `rg`, and source
reads to trace constructors, callers, socket creation, registration,
error returns, killable waits, and watchdog filtering. Checked the
separate remote constructor and lockd caller. |
| 6 | Compared the upstream parent’s file with local `HEAD`. Its
divergence is in registration error handling, outside the candidate
hunks. Verified the relevant working sources match `HEAD`, checked
application, built the temporary patched object, and confirmed it is an
x86-64 relocatable object. |
| 7 | Checked the subsystem’s maintainer entry and its last 20 commits
using a path-limited log. |
| 8 | Checked the NFSD netlink operation flags, capability
implementation, local build configuration, mandatory and optional
registration errors, anonymous retry, and setup/cleanup loops. An
initial lookup used the wrong generated filename. The operation
definitions were verified in `fs/nfsd/netlink.c`. |
| 9 | Compared those findings with the checkout’s stable rules.
**Unverified:** no patched v7.3.6 runtime test, production slow-daemon
latency distribution, or proof that the candidate alone clears the exact
syzbot report. The verdict relies on the measured per-RPC improvement
and the waits verified in this checkout. |

**YES**

 net/sunrpc/rpcb_clnt.c | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/net/sunrpc/rpcb_clnt.c b/net/sunrpc/rpcb_clnt.c
index 84c06f99e1c72..397919f2a38b7 100644
--- a/net/sunrpc/rpcb_clnt.c
+++ b/net/sunrpc/rpcb_clnt.c
@@ -221,6 +221,16 @@ static void rpcb_set_local(struct net *net, struct rpc_clnt *clnt,
 # define SUN_LEN(ptr) (offsetof(struct sockaddr_un, sun_path)		\
 		      + 1 + strlen((ptr)->sun_path + 1))
 
+/*
+ * The kernel's rpcbind client talks only to the local rpcbind, over loopback
+ * or a local AF_LOCAL socket, where a healthy rpcbind answers in microseconds.
+ */
+static const struct rpc_timeout rpcb_local_timeout = {
+	.to_initval	= 1 * HZ,
+	.to_maxval	= 1 * HZ,
+	.to_retries	= 0,
+};
+
 /*
  * Returns zero on success, otherwise a negative errno value
  * is returned.
@@ -238,6 +248,7 @@ static int rpcb_create_af_local(struct net *net,
 		.version	= RPCBVERS_2,
 		.authflavor	= RPC_AUTH_NULL,
 		.cred		= current_cred(),
+		.timeout	= &rpcb_local_timeout,
 		/*
 		 * We turn off the idle timeout to prevent the kernel
 		 * from automatically disconnecting the socket.
@@ -312,6 +323,7 @@ static int rpcb_create_local_net(struct net *net)
 		.version	= RPCBVERS_2,
 		.authflavor	= RPC_AUTH_UNIX,
 		.cred		= current_cred(),
+		.timeout	= &rpcb_local_timeout,
 		.flags		= RPC_CLNT_CREATE_NOPING,
 	};
 	struct rpc_clnt *clnt, *clnt4;
-- 
2.53.0

