Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797873451;
	b=my6VABtzrQpbXxpFGx89An6+Nn144UaEjMf7zj0hJN7DTo6bxzIbMy98J84TzZc6qpMJ
	 ZjoeLGt66vsj+2w0UZ8NsE0WTFe0qqtO714m97dn9WlBVHvxNsxlbqLHR+AcA4ojCxkvT
	 lvgWwdkVqMTGLm0a4TTqgvuDKoxd8IOg6DAIlVa95pigJTxma+mB/6b7MjXbLNP9y9zDv
	 srGckibFOF8ZLtKv4+nKfWhlm5n6Bu4zDaH7GrzMlw4knI0Ek0xICtfus6m9gr0wXl8C7
	 PxjodL/Bk5LrUVJ9HjgfFz3WaEw02AZDFAlfttmSZQDTr7Nn4VX5uqpBcSepIQtBYCA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797873451;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=NnNhTBiGxGLMouFjQmyn7/uSta6JMjq+xA1x2uMWFsY=;
	b=qwKIuB001VOpZjDo8dbAlyhnsYN4oMcsjiuxKThlIsppM+gceVltM2Z8pKVoTFr3xUG2
	 2SJ/oPTkf1jmEpli5GhhYRtq+IwhNhA0rf2V21bPotj1kURMA0MAS7l4ainvOByluYBn/
	 /4OD/SJtSqMnBAOmUArHIaEY2/mYYiOyz37CqoceT3Z7/sNH2kOm4ZzUtHAm0HNVuHFcQ
	 xhjXgfssY95wwQz32xhtcSw9muUoi81WFagSBmalinqRanbuD9o8MBgnvXoq1f9ZHTQYm
	 SehZbvRWUUYOWtSxKqnDB3Tjte7eitKU0xBz3aSmKp31XWKzhW4eDwitfoj76cwwOqw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UZq5n5XD;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F0158606B85B;
	Mon, 21 Dec 2026 17:17:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UZq5n5XD
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A8F221F00AEA;
	Mon, 21 Dec 2026 17:17:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797873450;
	bh=NnNhTBiGxGLMouFjQmyn7/uSta6JMjq+xA1x2uMWFsY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=UZq5n5XDN3jFyvL5ObZjaFEsAe9wClVbKD74j31QZuNgmh844NAzUZBhDNmpxucZz
	 GO4vwFOtpXC4Bwhf1E6Xl5jPJ7OjoaPRGEIrS0S3B8ijRt39nk7pbZo1Yd+Hh5Ly9+
	 4AcdaHkVKMDOpUUqBsAD0o2NjjO8WL5rZ22GVFgGb1tkykUJQXd320z50HpRuQo8Sg
	 dFBekG/v+aY/iouAOkrcCg1FEqRkYCEknbW/BRWawAMQPJ3n1qUlS38t0XTMk7fW3y
	 pUeL41ClJUpF9NGrupWZ9bKGt2RHng5nWvZU0EuhFO+xtBThDWdLYy6mqkBHRctgnp
	 UH5azN8nuPG8A==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Karl Mehltretter <kmehltretter@gmail.com>,
	Antonio Quartulli <antonio@openvpn.net>,
	Sasha Levin <sashal@kernel.org>,
	davem@davemloft.net,
	edumazet@google.com,
	kuba@kernel.org,
	pabeni@redhat.com,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.18] ovpn: Fix the return value in ovpn_bind_from_sockaddr() kernel-doc
Date: Mon, 21 Dec 2026 11:50:50 -0500
Message-ID: <20261221171316.1184659-135-sashal@kernel.org>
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

From: Karl Mehltretter <kmehltretter@gmail.com>

[ Upstream commit c73695b5c2973839ffa5a8f0ad994b6131700fbd ]

ovpn_bind_from_sockaddr() returns an ERR_PTR() on failure, never NULL,
but its kernel-doc says "NULL otherwise". Say ERR_PTR().

The wrong text came in with commit 80747caef33d ("ovpn: introduce the
ovpn_peer object").

Assisted-by: LLM
Signed-off-by: Karl Mehltretter <kmehltretter@gmail.com>
Signed-off-by: Antonio Quartulli <antonio@openvpn.net>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

**Backport `c73695b5c297` to the checked-out v7.3.6 tree.** Its kernel-
doc tells developers to expect `NULL` from `ovpn_bind_from_sockaddr()`.
The function actually returns a newly allocated binding on success and
an error pointer on every failure. The sole caller already handles that
contract correctly. The patch corrects one line of documentation,
applies cleanly, and passes a kernel-doc rendering check. It qualifies
under the requested documentation-fix exception. [Local
implementation](/home/sasha/linux-cve/drivers/net/ovpn/bind.c:21) ·
[Caller](/home/sasha/linux-cve/drivers/net/ovpn/peer.c:154)

### Phase 1 — Commit message

| Step | Record: |
|---|---|
| 1.1 Subject | Subsystem `ovpn`. Action `Fix`. The subject identifies
the return-value documentation for `ovpn_bind_from_sockaddr()` as the
target. |
| 1.2 Tags | `Assisted-by: LLM` · `Signed-off-by: Karl Mehltretter
<kmehltretter@gmail.com>` · `Signed-off-by: Antonio Quartulli
<antonio@openvpn.net>`. These are the complete trailers. |
| 1.3 Body | The author identifies the incorrect `NULL` promise and
attributes it to `80747caef33d` (“ovpn: introduce the ovpn_peer
object”). The message gives no affected version, crash, reproducer, or
runtime symptom. |
| 1.4 Hidden fix | The documentation defect is explicit. The diff
contains no executable change, and the existing caller already checks
for error pointers. |

### Phase 2 — Diff

| Step | Record: |
|---|---|
| 2.1 Inventory | One file, `drivers/net/ovpn/bind.c`, with one line
added and one removed. Only the `Return:` field above
`ovpn_bind_from_sockaddr()` changes. |
| 2.2 Before and after | The old text describes finding a matching bind
and returning `NULL` on a miss. The replacement describes allocating a
new bind and returning `ERR_PTR()` on failure. It corrects both halves
of the contract. |
| 2.3 Mechanism | The function returns `ERR_PTR(-EAFNOSUPPORT)` for an
unsupported address family and `ERR_PTR(-ENOMEM)` if allocation fails.
Otherwise it copies the remote address into the allocation and returns
it. |
| 2.4 Quality | The replacement agrees with every return path. Both
versions rendered successfully with warnings treated as errors. One
wording issue remains outside the changed line: the opening summary
still says “retrieve binding matching sockaddr.” |

### Phase 3 — Git history

| Step | Record: |
|---|---|
| 3.1 Blame | `git blame` attributes the incorrect line to
`80747caef33d`. Ancestry checks place its first mainline release at
v6.16 and confirm it is in local `HEAD`. |
| 3.2 Origin | The body names the introducing commit directly. Its
original diff created the comment and both `ERR_PTR()` exits together.
The documentation was inaccurate from introduction. |
| 3.3 File history | Local history shows `8534731dbf2d5` for packet
processing and `69050f8d6d075` for the allocation-helper conversion
after introduction. Neither corrected the return text. |
| 3.4 Author | The path-limited author search found only this candidate
in Karl Mehltretter’s OVPN history through the candidate commit. The
listed OVPN maintainer is Antonio Quartulli, who signed off.
[MAINTAINERS](/home/sasha/linux-cve/MAINTAINERS:20522) |
| 3.5 Dependencies | The patch introduces no symbol and needs no
companion change. The local `bind.c` is byte-for-byte identical to the
candidate’s parent version. |

### Phase 4 — Mailing list

| Step | Record: |
|---|---|
| 4.1 Discussion and revisions | `b4 dig` matched the exact patch ID. It
found one revision, v1. The retrieved thread contained the submission
and Quartulli’s acceptance reply, with no objection, requested change,
or stable nomination. [Original thread](https://lore.kernel.org/netdev/2
0260911231352.12706-1-kmehltretter@gmail.com/) |
| 4.2 Review | Original recipients included Quartulli, listed OVPN
reviewer Sabrina Dubroca, networking maintainers, `netdev`, and `linux-
kernel`. The thread establishes Quartulli’s acceptance. It contains no
independent review or test attestation. [Maintainer reply](https://lore.
kernel.org/netdev/178937657696.1981013.15922073260198899920.b4-ty@b4/) |
| 4.3 Bug report | The commit has no `Reported-by:` or `Link:` trailer.
The retrieved discussion describes the documentation mismatch without
reporting a runtime incident or affected-user count. |
| 4.4 Series | The submission was a standalone `[PATCH net-next]`,
identified as `[1/1]` in the reply. |
| 4.5 Stable discussion | Two direct stable-archive searches, by subject
and by function plus `kernel-doc`, returned “No results found.” This
establishes the result of those searches only. |

### Phase 5 — Code semantics

| Step | Record: |
|---|---|
| 5.1 Function | `ovpn_bind_from_sockaddr()` is the only function
documented by the hunk. Its implementation and declaration are
untouched. |
| 5.2 Caller | A checkout-wide C-source search found one direct call, in
`ovpn_peer_reset_sockaddr()`. It immediately tests `IS_ERR(bind)` and
returns `PTR_ERR(bind)` before using the binding.
[Caller](/home/sasha/linux-cve/drivers/net/ovpn/peer.c:154) |
| 5.3 Callees | `kzalloc_obj(*bind, GFP_ATOMIC)` allocates the object.
`memcpy()` fills its remote address. There is no lookup that could
produce a “no match” result. [Implementation](/home/sasha/linux-
cve/drivers/net/ovpn/bind.c:23) |
| 5.4 Reachability | Generic Netlink peer creation and modification
reach the helper through `ovpn_nl_peer_modify()` and
`ovpn_peer_reset_sockaddr()`. Endpoint updates and IPv4/IPv6 UDP output
also reach the reset helper. All use the same direct caller and its
error-pointer check. [Netlink path](/home/sasha/linux-
cve/drivers/net/ovpn/netlink.c:337) · [Endpoint
update](/home/sasha/linux-cve/drivers/net/ovpn/peer.c:297) · [IPv4
output](/home/sasha/linux-cve/drivers/net/ovpn/udp.c:286) · [IPv6
output](/home/sasha/linux-cve/drivers/net/ovpn/udp.c:376) |
| 5.5 Similar patterns | The driver’s `ovpn_peer_new()` also returns an
error pointer on allocation failure. A genuine lookup,
`ovpn_peer_get_by_id()`, can return `NULL` on a miss. The original bind
comment described the lookup convention. [Peer
allocation](/home/sasha/linux-cve/drivers/net/ovpn/peer.c:93) · [Peer
lookup](/home/sasha/linux-cve/drivers/net/ovpn/peer.c:720) |

### Phase 6 — Local applicability

| Step | Record: |
|---|---|
| 6.1 Target | `git describe HEAD` returned `v7.3.6` at `1a0388846138`;
the Makefile independently reports 7.3.6. The inaccurate text is present
at line 21. [Makefile](/home/sasha/linux-cve/Makefile:2) · [Local
comment](/home/sasha/linux-cve/drivers/net/ovpn/bind.c:21) |
| 6.2 Application | `git apply --check --verbose` accepted the exact
candidate diff against the checkout. No backport adjustment is needed. |
| 6.3 Equivalent fix | The local file retains the old text and matches
the upstream preimage, blob `e42b60cd04a9`. A path-limited history
search found no intervening return-documentation fix. |

### Phase 7 — Subsystem

| Step | Record: |
|---|---|
| 7.1 Criticality | **IMPORTANT, driver-specific.** This is the OpenVPN
data-channel offload driver, built under `CONFIG_OVPN`. The change
concerns its internal developer documentation.
[Kconfig](/home/sasha/linux-cve/drivers/net/Kconfig:103) |
| 7.2 Activity | The last 20 local OVPN commits include peer-address
validation, UDP route-cache changes, and endpoint handling. The narrower
history of `bind.c` has only three commits, and blame shows the disputed
line survived all three. |

### Phase 8 — Impact and risk

| Step | Record: |
|---|---|
| 8.1 Population | The direct beneficiaries are developers and
maintainers consulting the stable tree’s source or rendered kernel-doc.
|
| 8.2 Trigger | Reading the return documentation exposes the error.
Userspace can reach the helper through peer configuration, but executing
it does not trigger a failure attributable to the comment. |
| 8.3 Severity | **LOW.** The verified impact is misleading guidance
about allocation and error handling. The sole in-tree caller handles
both error exits correctly. |
| 8.4 Trade-off | **Modest benefit, negligible regression risk.**
Stable-tree readers get the correct error-checking contract from a one-
line edit. The patch changes no compiled statement, and the corrected
documentation renders successfully. |

### Phase 9 — Synthesis

| Step | Record: |
|---|---|
| 9.1 Evidence | **For:** verified mismatch, accurate replacement,
maintainer acceptance, clean application, successful rendering.
**Against:** low urgency and no demonstrated runtime consequence.
**Unverified:** independent testing and downstream incidents. Neither is
assumed in the decision. |
| 9.2 Stable criteria | See the six checks below. The local rules
require a real benefit and exclude trivial edits without user benefit.
Correcting the documented failure sentinel gives readers a concrete
benefit. [Local stable rules](/home/sasha/linux-
cve/Documentation/process/stable-kernel-rules.rst:15) |
| 9.3 Exception | **Documentation correction.** The proposed wording
changes how a reader should interpret a returned pointer. This qualifies
under the review’s explicit documentation exception. |
| 9.4 Decision basis | Backport the one-line correction to v7.3.6 on its
documentation merits. |

| Stable criterion | Assessment |
|---|---|
| 1. Obviously correct and tested | **PASS** — checked every return path
and rendered the changed documentation with `-Werror`. |
| 2. Fixes a real bug affecting users | **PASS** — readers of the local
kernel-doc are given the wrong failure sentinel. |
| 3. Fixes an important runtime issue | **FAIL** — low severity, with no
demonstrated crash, corruption, hang, or security impact. |
| 4. Small and contained | **PASS** — one comment line replaced in one
file. |
| 5. No new features or APIs | **PASS** — declarations and executable
code are unchanged. |
| 6. Applies to this tree | **PASS** — exact preimage match and
successful `git apply --check`. |

### Verification

| Phase | Actions and results |
|---|---|
| 1 | Located `c73695b5c297` by a path-limited subject search. Read the
full Git message and checked the subject, body, and three trailers
against the supplied candidate. |
| 2 | Inspected `git show --numstat -p`, the complete local helper, and
every return. Rendered the original and corrected blobs with
`scripts/kernel-doc -Werror -rst -function ovpn_bind_from_sockaddr`.
Both exited 0 and emitted their respective return text. |
| 3 | Ran line-limited blame, inspected `80747caef33d`, and checked
ancestry against v6.15, v6.16-rc1, v6.16, and `HEAD`. Read path-limited
file, author, and function history and the OVPN `MAINTAINERS` entry. |
| 4 | Ran `b4 dig -c` with the default, `-a`, `-w`, and `-m` forms. Read
both messages in the matched mailbox. Browser and direct HTTP GET
attempts could not retrieve the thread; `b4` succeeded. The stable-index
GET and initial library attempts also failed; direct public-inbox POST
searches returned explicit empty results for both queries. A separate
web search returned no matches. |
| 5 | Searched checkout-wide C sources for the helper and inspected the
caller, its Netlink and packet paths, and sibling allocation and lookup
functions. The only direct call tests `IS_ERR()`. |
| 6 | Checked `HEAD`, `git describe`, Makefile version fields, file
status, preimage blob IDs, path history, and `git apply --check`. They
establish the target and clean applicability. Initial sandbox mount
failures were recovered by retrying the read-only checks. |
| 7 | Checked the driver Makefile, `drivers/net/Kconfig`, `MAINTAINERS`,
and the last 20 OVPN commits. The attempted driver-local `Kconfig` path
does not exist; its definition is in the parent file. |
| 8 | Compared the old and corrected rendered documentation with the
implementation and caller. This verifies the documentation impact and
supports the low severity assessment. No runtime test was performed. |
| 9 | Read the checkout’s stable rules and applied all six requested
criteria and the documentation exception. The recommendation depends on
the verified return contract and local applicability. |

**YES**

 drivers/net/ovpn/bind.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/net/ovpn/bind.c b/drivers/net/ovpn/bind.c
index e42b60cd04a98..62a5ccfd3502a 100644
--- a/drivers/net/ovpn/bind.c
+++ b/drivers/net/ovpn/bind.c
@@ -18,7 +18,7 @@
  * ovpn_bind_from_sockaddr - retrieve binding matching sockaddr
  * @ss: the sockaddr to match
  *
- * Return: the bind matching the passed sockaddr if found, NULL otherwise
+ * Return: the new bind for the passed sockaddr, an ERR_PTR() on failure
  */
 struct ovpn_bind *ovpn_bind_from_sockaddr(const struct sockaddr_storage *ss)
 {
-- 
2.53.0

