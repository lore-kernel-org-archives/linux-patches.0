Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797874712;
	b=Xxq+xdccsMHtvbnJbxkl9ZNC6Jg0+3pwtK4bvmtbgBa3qsARs7WyrGN+vCWpQ+sQqjy2
	 feALtVGenuKWKebW2gyzTAeNdShs5F2//QoeJpgt5+tHCCIaLkDGbgQz4oT/5k4+GbW6P
	 QCUdP1IQtdLSHkV+QE9b/oftpeFyildLTDnhnXHdLEoY2WMVtr08krzUbA6gCbAYYtRrT
	 yrB1DPe5zzyU1wlzuGEN0aKWXGGvjObqvrpBwdCsYB5BEINSKXorwRcSgXzzowuvMlBTt
	 QdcGRj7nHISny3rDIBceObSn/anj5+nDT9H0kK6uw1IBrVrCtKsgVY3mX40W+A9pbLA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797874712;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=yY38O2Ay9oKA9swbjhFsQFopW0rI8nTy9a3KcfTV+lo=;
	b=cKS7O0wh/+kS1yjKUzn/UE2qXOjHniluM64NP8K2zHDuvUSXdplNiOmeROVic96MceqF
	 t8WmIycwXRfHRQ5fL/AK8pl5kYzVPUwZSGs9dRKpRJgANKjjxsX4tuXo/XB4w4Rseju82
	 A5krCoWEmw6YSrivdrAbvkPj2D9C555LvPbaChC8jvKNeDCy393uSr3rsZm+RU8/iVhUa
	 if/Fs5Ewb3kLkCpCaQ9Z8xsfPrAgE0KaT1cb5y4S7ekb2eR8/jVI0pC86MUFir5JIT5SH
	 iCLJvTHXOhkqBgqW5XrMgT0mKvJVsJhOUl77hVUrGPGF+LEJTFvy4RfI1ZtgTNfZC7g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CzQ3zV0c;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CCF08613F71D;
	Mon, 21 Dec 2026 17:38:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CzQ3zV0c
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2DD8D1F008B3;
	Mon, 21 Dec 2026 17:38:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797874712;
	bh=yY38O2Ay9oKA9swbjhFsQFopW0rI8nTy9a3KcfTV+lo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=CzQ3zV0com7nCW1ESGhuvUf68r8/QgQ0dlsDk6WW72NH1O9PuAUAdU7OlcV6VG2ex
	 hF5aMqP0cm63P2gCeAXxFHETsmRkI5HanLkAGBwuClCH5+/5ha+MA+BnwZErHZGK88
	 TKNkpUiRC/1XMFehNwP/GuZPTnKu5gmaEHQPHsr1u6Ifoz7mAgdiuUGkPOtHe1Pts1
	 ruEFyZz4UfJEzGBd0vEUczBncsPhzJ3PA1sPUnQSQo9B7mVFpijqgK6PGrRGJGzLwj
	 ip4Tn0lFcY9J3LYEynbz5VhVRHa+QENr5+eBCXklz4jlC50RQcUx7+jUQNrT/NFQm+
	 oL+FkypTO/v/w==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Karl Mehltretter <kmehltretter@gmail.com>,
	Randy Dunlap <rdunlap@infradead.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Sasha Levin <sashal@kernel.org>,
	jk@codeconstruct.com.au,
	matt@codeconstruct.com.au,
	davem@davemloft.net,
	edumazet@google.com,
	pabeni@redhat.com,
	corbet@lwn.net,
	netdev@vger.kernel.org,
	linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.1] docs: mctp: Fix the struct mctp_sk_key name
Date: Mon, 21 Dec 2026 12:02:14 -0500
Message-ID: <20261221171316.1184659-819-sashal@kernel.org>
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

[ Upstream commit 0b799884350f722208206bdecb3f405138e54d92 ]

struct sk_key does not exist; the type is struct mctp_sk_key.

Use it.

Signed-off-by: Karl Mehltretter <kmehltretter@gmail.com>
Reviewed-by: Randy Dunlap <rdunlap@infradead.org>
Link: https://patch.msgid.link/20260905095150.42180-1-kmehltretter@gmail.com
Signed-off-by: Jakub Kicinski <kuba@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

**Backport `0b799884350f` to the checked-out v7.3.6 tree under the
documentation-fix exception.** Its MCTP guide tells readers that
`reasm_head` belongs to `struct sk_key`. The local header declares it in
`struct mctp_sk_key`, and the receive code uses that type. The one-line
patch applies without adjustment. I rendered the guide before and after
applying it and verified that the type name was the only change in the
HTML body. [Guide](/home/sasha/linux-
cve/Documentation/networking/mctp.rst:299) · [Type
declaration](/home/sasha/linux-cve/include/net/mctp.h:141) · [Reassembly
code](/home/sasha/linux-cve/net/mctp/route.c:385)

### Phase 1 — Commit message

- **1.1 Record:** The prefix is `docs: mctp:` and the verb is `Fix`. The
  subject identifies the incorrect structure name in the MCTP
  documentation.
- **1.2 Record:** The committed trailers, in order, are `Signed-off-by:
  Karl Mehltretter <kmehltretter@gmail.com>`, `Reviewed-by: Randy Dunlap
  <rdunlap@infradead.org>`, `Link:` to the original submission below,
  and `Signed-off-by: Jakub Kicinski <kuba@kernel.org>`. The commit has
  no `Fixes:`, `Reported-by:`, `Tested-by:`, `Acked-by:`, or stable
  `Cc:` trailer. [Original submission](https://patch.msgid.link/20260905
  095150.42180-1-kmehltretter@gmail.com)
- **1.3 Record:** The author identifies the incorrect name and supplies
  the actual type. The message describes no packet-processing failure,
  reproducer, or affected version.
- **1.4 Record:** This is an explicit documentation correction. The diff
  contains no hidden executable change.

### Phase 2 — Diff

- **2.1 Record:** `Documentation/networking/mctp.rst` is the only
  changed file, with one insertion and one deletion in one hunk. No
  functions change.
- **2.2 Record:** In the diagram for a multi-packet message arriving at
  a local endpoint, `struct sk_key->reasm_head` becomes `struct
  mctp_sk_key->reasm_head`. The edit concerns the description of first-
  fragment storage.
- **2.3 Record:** The defect is an incorrect C type name in prose. The
  local declaration contains `struct sk_buff *reasm_head`, and
  `mctp_frag_queue()` takes a `struct mctp_sk_key *key` and assigns the
  first fragment through `key->reasm_head`. [Member
  declaration](/home/sasha/linux-cve/include/net/mctp.h:165) ·
  [Assignment](/home/sasha/linux-cve/net/mctp/route.c:399)
- **2.4 Record:** The replacement matches both declaration and use. It
  changes no markup delimiters, kernel code, or public interface. The
  rendered comparison confirmed the scope.

### Phase 3 — Git history

- **3.1 Record:** `git blame` attributes line 299 to Jeremy Kerr’s
  `f4d41c59135d`, *doc/mctp: Add a little detail about kernel
  internals*, dated September 29, 2021. Its diff introduced the
  erroneous line. Ancestry checks and direct inspection place its first
  mainline release cycle at v5.16, with the line present in v5.16-rc1.
- **3.2 Record:** The committed message has no `Fixes:` trailer. The
  original submission does name `f4d41c59135d`, and that commit is an
  ancestor of local `HEAD`. Subsequent local document history covers
  socket address types and tag-control ioctls. The typo survives at
  `HEAD`.
- **3.3 Record:** The adjacent upstream commit `a07a9480298f` corrects
  `struct net_device` near line 22 of the same guide. It touches a
  different paragraph and has a separate submission.
- **3.4 Record:** Karl Mehltretter also authored that `net_device`
  correction and a Phonet documentation correction, `413999d2e588`, on
  September 5, 2026. The local MCTP maintainer entry names Jeremy Kerr
  and Matt Johnston. [MCTP maintainers](/home/sasha/linux-
  cve/MAINTAINERS:15712)
- **3.5 Record:** The candidate introduces no symbol or prerequisite.
  The local document lacks the adjacent `net_device` correction, and the
  candidate still passes the apply check on its own.

### Phase 4 — Mailing-list evidence

- **4.1 Record:** `b4 dig` matched the exact patch ID. It found one
  revision, an unnumbered `[PATCH net-next]` posted September 5. The
  three-message thread contains the submission, Randy Dunlap’s review,
  and a netdev patchwork notification. The posted patch also carries
  `Fixes: f4d41c59135d` and `Assisted-by: LLM`. The thread contains no
  requested changes, objection, or stable nomination. [Original thread](
  https://lore.kernel.org/netdev/20260905095150.42180-1-
  kmehltretter@gmail.com/T/)
- **4.2 Record:** Both MCTP maintainers were direct recipients. The
  author copied `netdev`, `linux-doc`, Jonathan Corbet, Shuah Khan, and
  Randy Dunlap. Dunlap, listed locally as a documentation reviewer,
  supplied the review. Kicinski, listed as a networking maintainer,
  signed the commit. [Review reply](https://lore.kernel.org/netdev/0955b
  c99-242c-4e6f-9791-3a8dd8c1eaa3@infradead.org/) · [Documentation
  reviewers](/home/sasha/linux-cve/MAINTAINERS:7793) · [Networking
  maintainers](/home/sasha/linux-cve/MAINTAINERS:19014)
- **4.3 Record:** The `Link:` resolves to the patch submission. The
  thread and targeted archive search yielded no separate bug report,
  crash report, or affected-user count.
- **4.4 Record:** The author posted the `net_device` correction as a
  separate, unnumbered patch with its own message ID. No companion patch
  is needed here. [Related submission](https://lore.kernel.org/netdev/20
  260905095116.42147-1-kmehltretter@gmail.com/)
- **4.5 Record:** Targeted stable-list searches by subject terms and
  commit ID found no nomination, objection, or technical reason to
  exclude this correction through November 27, 2026.

### Phase 5 — Code semantics

- **5.1 Record:** The candidate modifies no function.
  `mctp_frag_queue()` verifies the meaning of the edited line.
- **5.2 Record:** Local `mctp_dst_input()` calls `mctp_frag_queue()`
  during receive-side reassembly. This also identifies a separate dated
  label in the diagram, which calls the handler `mctp_route_input()`.
  [Local input handler](/home/sasha/linux-cve/net/mctp/route.c:434) ·
  [Diagram](/home/sasha/linux-cve/Documentation/networking/mctp.rst:297)
- **5.3 Record:** On the first fragment, `mctp_frag_queue()` stores the
  result of `skb_unshare()` in `key->reasm_head`. On successful
  completion, the input handler passes that head to
  `sock_queue_rcv_skb()`. [First fragment](/home/sasha/linux-
  cve/net/mctp/route.c:393) · [Completed message](/home/sasha/linux-
  cve/net/mctp/route.c:605)
- **5.4 Record:** The documented path runs from `mctp_pkttype_receive()`
  through destination lookup and the local input callback to fragment
  queuing. The typo itself is encountered by reading the guide. It has
  no syscall or packet trigger. [Receive dispatch](/home/sasha/linux-
  cve/net/mctp/route.c:1388) · [Local callback
  selection](/home/sasha/linux-cve/net/mctp/route.c:1232)
- **5.5 Record:** The guide also uses bare `sk_key` as shorthand in
  lookup and continuation steps. Line 299 is the sole explicit `struct
  sk_key` occurrence in the searched MCTP guide, core, and header.
  [Continuation diagram](/home/sasha/linux-
  cve/Documentation/networking/mctp.rst:305)

### Phase 6 — Local applicability

- **6.1 Record:** `HEAD` is `1a0388846138`, tagged exactly `v7.3.6`. The
  incorrect line, correct type, and `reasm_head` member are all present
  in this checkout.
- **6.2 Record:** The only difference between the candidate’s parent
  document and the local document is the separate `net_device` spelling
  near line 22. `git apply --check` passed, and the unmodified candidate
  applied successfully to an isolated copy of the `HEAD` document.
- **6.3 Record:** Direct inspection and path-limited history confirm
  that the local guide still needs the correction. No equivalent local
  documentation fix was found.

### Phase 7 — Subsystem context

- **7.1 Record:** **IMPORTANT** at the subsystem level. MCTP is a
  maintained networking protocol with a socket interface. This patch’s
  audience is narrower: readers of its kernel-internals guide. [MCTP
  overview](/home/sasha/linux-cve/Documentation/networking/mctp.rst:7)
- **7.2 Record:** The local `net/mctp/` history shows active
  maintenance, including October 2026 reassembly work in
  `dcc521f4255a3`. Blame shows the documentation error predates that
  work by five years.

### Phase 8 — Impact and risk

- **8.1 Record:** The affected population is developers and maintainers
  using the guide to locate the structure that owns fragment reassembly
  state.
- **8.2 Record:** Any reader can encounter the error without privileges,
  hardware, or a particular kernel configuration. Reader frequency and
  the number affected are unverified.
- **8.3 Record:** **LOW severity.** Following the explicit type name in
  the guide leads to no matching declaration in the MCTP implementation.
  The defect has no kernel runtime effect.
- **8.4 Record:** The benefit is modest and concrete: the corrected
  identifier leads directly to the owning structure. Regression risk is
  negligible given the single literal-text change, clean application,
  and verified rendering.

### Phase 9 — Stable decision

- **9.1 Record:** Evidence for backporting is the demonstrated local
  error, exact match to the implementation, independent review, clean
  application, and successful render comparison. The limiting factor is
  low severity. No user incident or impact count was verified, and
  neither is assumed.
- **9.2 Record:** The six requested criteria evaluate as follows.

| Criterion | Result | Evidence |
|---|---|---|
| Obviously correct and tested | PASS | Header and assignment confirm
the name. Both document versions rendered successfully. |
| Fixes a real error affecting users | PASS | The published guide
directs its readers to an incorrect type. |
| Fixes an important runtime issue | FAIL | The effect is limited to
documentation accuracy. |
| Small and contained | PASS | One line replaced in one RST file. |
| No new features or APIs | PASS | Only the displayed type name changes.
|
| Applies to this checkout | PASS | Dry-run and isolated application
both succeeded. |

- **9.3 Record:** The requested **documentation-fix exception** applies.
  The local stable rules exclude trivial edits without user benefit.
  Here, correcting the identifier lets readers find the actual
  declaration and its member. [Local stable rules](/home/sasha/linux-
  cve/Documentation/process/stable-kernel-rules.rst:15)
- **9.4 Record:** The correction merits inclusion in v7.3.6 on
  documentation accuracy grounds. It needs no prerequisite or backport
  adjustment.

### Verification

| Phase | Verification actions and results |
|---|---|
| 1 | Read the Git commit object and matched its author, subject, body,
and four trailers to the supplied candidate. |
| 2 | Inspected the complete patch and `--numstat`, confirming one RST
hunk and `+1/−1`. Checked the declaration and member in
`include/net/mctp.h`. |
| 3 | Ran line-range blame, inspected the introducing diff, checked
release and `HEAD` ancestry, and read path-limited file and author
histories. Inspected the sibling commit to establish its separate scope.
|
| 4 | Ran `b4 dig -c`, `-a`, `-w`, and `-m`. Read the headers and bodies
of all three messages. Direct web opens were unavailable, but `b4`
retrieved the thread and `lei` searched the original and stable
archives. Targeted searches found no separate incident or stable-
specific discussion. |
| 5 | Semantic-index tools were unavailable. Used `git grep` and read
the local receive dispatch, callback selection, fragment helper, and
socket delivery. Checked explicit and shorthand uses of `sk_key` in the
guide. |
| 6 | Checked the exact Git tag, commit ID, Makefile version, working-
file agreement with `HEAD`, candidate-parent difference, and local fix
history. The dry-run and isolated application both passed. |
| 7 | Read the MCTP, documentation, and networking entries in
`MAINTAINERS`, the guide’s overview, and the latest 20 local commits
under `net/mctp/`. |
| 8 | Rendered the original and patched RST with Docutils and compared
the HTML bodies. Only the intended identifier differed. The thread
supplied no affected-reader count. |
| 9 | Checked the local stable rules against the diff, source, review,
and render results. Applied the requested documentation exception while
recording the failed runtime-severity criterion. |

**YES**

 Documentation/networking/mctp.rst | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/Documentation/networking/mctp.rst b/Documentation/networking/mctp.rst
index 3bff00c11702e..1b4bffa1ed74d 100644
--- a/Documentation/networking/mctp.rst
+++ b/Documentation/networking/mctp.rst
@@ -296,7 +296,7 @@ There are a few possible packet flows in the MCTP stack:
 	: route lookup
 	-> rt->output() (== mctp_route_input)
 	   : sk_key lookup
-	   : stores skb in struct sk_key->reasm_head
+	   : stores skb in struct mctp_sk_key->reasm_head
 
 	mctp_pkttype_receive()
 	: route lookup
-- 
2.53.0

