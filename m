Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797874838;
	b=NfxSlBlVQtuIxUx37NGWOnsyFFRP0JwQWExxPk0Vc7zkOReGanuqYCeg6PL8P4nCVm1P
	 JXR5kEJb9lQzMjv04tG5IsTTY5CW3yWdzOa6WWeIG/iemGjiQ4Rq3BnuJlqDPNNUG1twr
	 aZEsFJpIHJh9ggf9b7bqBTeuWhhb6ynGvcqXn/aahkSfr1o4/OQLSowDqYuzaGAarxMmk
	 zqMBZwfofvsViW8L48xbWtVxsCD2zSA4f3mMqZojkKa5IJyDYACnuHwGDDqrJ3rs2/MOS
	 2/Ut6fuJMcoPmbLCt5XCH38GwzvGkCg9RPbK7a9aJ0bEztIUbM1DrOtFHFja0gGQlUQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797874838;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=ziPsza25+W3RinDWEkO4/Z/tJciNotXJNKXfOuwrbZE=;
	b=flauMa11XJ7coO1SKX+TghHlozF5pNGRiOIY8HWUmy3dbtTPokvQOH1ArpKhKkNg5k20
	 hu+aTu1h42c0TfHbnjZPvVu4rrwPe34j7BLvD+sD3aJ154c/aHqUcfbYRByNjUZvNuVmt
	 TX2n7EHfVLSqM90H2qxgDjUBwgN0wY5zSTp51nTjrpXEj01AL6+sAg6+C5NiuHIDdc9hE
	 rh3JYlQHD3ZsfQkPySdWOJ1jH7HnShlpmYO324EXAmcUF/1wbOmino8NQilK8TaU7g//E
	 9hClRw0460HyVW8nk2rAxa5aaNdipvWXha25EO5CRLCyW32DcI7S0lLT2bXAxitPpdw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SCkWiuSu;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F1F9560BD4D7;
	Mon, 21 Dec 2026 17:40:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SCkWiuSu
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2EF241F000DB;
	Mon, 21 Dec 2026 17:40:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797874837;
	bh=ziPsza25+W3RinDWEkO4/Z/tJciNotXJNKXfOuwrbZE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=SCkWiuSugtBvSVDsLfiIKxg63KFRGzOSr0EFBvvzHS2L3oj+QuOCXp5mcyznhdtV4
	 TujZ1SXrDXboyYB0HT7AiXhJ2QrJlpucsAgSThnGRE9G5eMkh82jcHo6v9hQB90gVF
	 jYsoakkXfFoXgPzXSSrpX4Ucgzqg0wSSpcWZs58fE2ywNIVsDEv3byOxPmfo5FQIKd
	 Vp70R5s6SgpGT0z5E4vV9I73arK55iptvaxZjMW9Q8TXsww2flm92vSpxRkUQZcuRw
	 mt4LinclonE5qnuqek3LqcdLNUF0DnSqplla7Kj53W811FdPX1oSJwsIqDGogf6JSr
	 JVtpq4BeVLlLQ==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Hui Peng <benquike@gmail.com>,
	Dominique Martinet <asmadeus@codewreck.org>,
	Sasha Levin <sashal@kernel.org>,
	ericvh@gmail.com,
	lucho@ionkov.net,
	davem@davemloft.net,
	edumazet@google.com,
	kuba@kernel.org,
	pabeni@redhat.com,
	v9fs-developer@lists.sourceforge.net,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.1] 9p: reject RERROR/RLERROR with zero errcode
Date: Mon, 21 Dec 2026 12:03:24 -0500
Message-ID: <20261221171316.1184659-889-sashal@kernel.org>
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

From: Hui Peng <benquike@gmail.com>

[ Upstream commit 241d4690122658a3cdb434de4d996ef269d6244d ]

In p9_check_errors() (net/9p/client.c), a malicious or buggy 9p server
returning P9_RERROR or P9_RLERROR with ecode == 0 causes
p9_check_errors() to return 0 (success) while leaving the unparsed
response payload as if the expected reply message type succeeded.

Map ecode == 0 on RERROR / RLERROR to -EPROTO.

Link: https://lore.kernel.org/all/20260919221734.3708000-1-benquike@gmail.com/
Signed-off-by: Hui Peng <benquike@gmail.com>
Message-ID: <20261029055801.3-1-asmadeus@codewreck.org>
Signed-off-by: Dominique Martinet <asmadeus@codewreck.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

Backport `241d469012265` to the checked-out **v7.3.6** tree. Its
9P2000.L client can report a successful `fsync()` after the server
explicitly returned an error. The patch makes that error visible as
`EPROTO`. It applies cleanly, the patched client object builds, and
eight isolated checks of the patched handler passed.

### Phase 1 — Commit message

| Step | Record: |
|---|---|
| 1.1 Subject | Subsystem `9p`, action `reject`. The stated intent is to
reject an error reply whose decoded error code is zero. |
| 1.2 Tags | `Link: https://lore.kernel.org/all/20260919221734.3708000-
1-benquike@gmail.com/` · `Signed-off-by: Hui Peng <benquike@gmail.com>`
· `Message-ID: <20261029055801.3-1-asmadeus@codewreck.org>` · `Signed-
off-by: Dominique Martinet <asmadeus@codewreck.org>`. The commit has no
`Fixes`, `Reported-by`, `Tested-by`, `Reviewed-by`, `Acked-by`, or
stable `Cc` trailer. |
| 1.3 Body | The author describes an error reply passing the RPC success
check. The code confirms this for the 9P2000.L numeric decoder. The
message gives no affected version, crash trace, or test result. |
| 1.4 Hidden fix | This is an explicit protocol-correctness fix. The
concrete user-visible consequence is that a filesystem operation can
return false success. |

### Phase 2 — Diff

| Step | Record: |
|---|---|
| 2.1 Inventory | One hunk in `p9_check_errors()` in `net/9p/client.c`,
**3 insertions, 0 deletions**, including one blank line. |
| 2.2 Code flow | Previously, the 9P2000.L decoder read `ecode`,
assigned `err = -ecode`, and returned it. Zero therefore meant success.
The new guard converts a final zero to `-EPROTO`. Ordinary replies
return earlier, and failures to decode the error already take a separate
exit. |
| 2.3 Mechanism | An error message and its numeric status contradicted
each other, and the client trusted the numeric status. The dialect
distinction matters. For legacy `RERROR`, including a 9P2000.u error
whose numeric code is zero, the client consults the error string. That
lookup already substitutes `ESERVERFAULT` if the mapping yields zero.
The demonstrated behavior change is in the numeric 9P2000.L path. [Reply
decoder](/home/sasha/linux-cve/net/9p/client.c:419) · [String error
lookup](/home/sasha/linux-cve/net/9p/error.c:201) |
| 2.4 Quality | The guard sits after error decoding and preserves
existing nonzero errors. It adds no allocation, locking, API, or wire-
format change. The regression risk is very low. |

### Phase 3 — Git history

| Step | Record: |
|---|---|
| 3.1 Blame and origin | Blame attributes the current `err = -ecode`
line to `ca41bb3e21d7b`, a reorganization that retained the behavior.
The earlier `4f7ebe8072428` introduced the numeric `RLERROR` decoder
with the same zero-to-success result. Ancestry places its first release
at **v2.6.37** and confirms it is in local `HEAD`. |
| 3.2 `Fixes` target | The candidate has no `Fixes` trailer. The
original combined mailing-list submission cited `bd238fb431f3`, a 2007
filesystem reorganization. The history of the numeric decoder identifies
`4f7ebe8072428` as the relevant introduction. |
| 3.3 Related changes | `27eb4c3144f7a` fixed failure to check whether
the numeric field was successfully read. `ce07087964208` fixed cleanup
on a failed string-error parse. Neither handles a successfully decoded
zero. |
| 3.4 Author | The path-limited author search found this commit as Hui
Peng’s only match under `net/9p` and `fs/9p` in the upstream history
searched. Dominique Martinet, the committer and resender, is a listed 9p
maintainer. [MAINTAINERS](/home/sasha/linux-cve/MAINTAINERS:152) |
| 3.5 Prerequisites | The candidate is standalone. The entire local
`client.c` matches the candidate’s parent blob, and the patch uses only
the existing `err` variable and `EPROTO`. |

### Phase 4 — Mailing-list investigation

| Step | Record: |
|---|---|
| 4.1 Discussion and revisions | `b4 dig` found the September 19
combined submission and the October 29 standalone resend, both labeled
v1. Martinet requested the split and accepted the error-handling change
in discussion. His race concern referred to the inode change. The
October resend retained Hui Peng’s code. Sashiko subsequently reported
no issues. The retrieved threads contained no later revision, objection
to this guard, or stable nomination. [Maintainer
review](https://lore.kernel.org/all/arJAqVPrm1XfL1w-@codewreck.org/) ·
[Standalone resend](https://lore.kernel.org/all/20261029055801.3-1-
asmadeus@codewreck.org/) |
| 4.2 Recipients | `b4 dig -w` identified the three listed maintainers,
Eric Van Hensbergen, Latchesar Ionkov and Dominique Martinet, plus
listed reviewer Christian Schoenebeck, `v9fs@lists.linux.dev`, and LKML.
Martinet replied. [Original submission](https://lore.kernel.org/all/2026
0919221734.3708000-1-benquike@gmail.com/) |
| 4.3 Bug report | The linked message is the patch submission. The
archive searches found no independent incident report, affected-user
count, sanitizer finding, or observed data loss for this defect. |
| 4.4 Series | The companion change concerned `drop_nlink()` in
`fs/9p/vfs_inode.c`. It has its own local commit, `8d247ae04b114`. The
RPC fix has no dependency on it. |
| 4.5 Stable discussion | The stable-list subject search found no match.
A broader search found separate zero-copy reply patches. Neither
identified a stable-specific objection or prerequisite for this guard. |

### Phase 5 — Code semantics

| Step | Record: |
|---|---|
| 5.1 Function | `p9_check_errors()` is the only modified function. |
| 5.2 Callers | Its two direct callers are `p9_client_rpc()` and
`p9_client_zc_rpc()`. Both return the request to the operation as soon
as the checker returns zero. A nonzero result takes the request-release
and error-return path. [Ordinary RPC](/home/sasha/linux-
cve/net/9p/client.c:635) · [Zero-copy RPC](/home/sasha/linux-
cve/net/9p/client.c:720) |
| 5.3 Callees | `p9_parse_header()` identifies the reply,
`p9pdu_readf()` decodes its error fields, and the legacy branch can call
`p9_errstr2errno()`. On 9P2000.L the numeric error field has already
been consumed when the false success escapes. |
| 5.4 Reachability | An application’s `fsync()` reaches the 9P2000.L
file operation and then `p9_client_fsync()`. After local writeback
succeeds, that function issues the RPC and returns zero for a request
accepted by the RPC layer, with no further response-body check. This
establishes the false success from the local code. [VFS
dispatch](/home/sasha/linux-cve/fs/sync.c:178) · [9p file
operation](/home/sasha/linux-cve/fs/9p/vfs_file.c:439) · [Client
fsync](/home/sasha/linux-cve/net/9p/client.c:1294) |
| 5.5 Similar safeguards | Both RPC helpers use `safe_errno()` on their
error exits. Their zero-result success branch bypasses it. Nearby
read/write reply checks also leave the `fsync()` path uncovered. [Errno
validation](/home/sasha/linux-cve/net/9p/client.c:75) |

### Phase 6 — Local applicability

| Step | Record: |
|---|---|
| 6.1 Bug present | `git describe HEAD` returned `v7.3.6` at
`1a0388846138`. The unchecked numeric return is present in this
checkout. [Local return path](/home/sasha/linux-cve/net/9p/client.c:443)
|
| 6.2 Backport difficulty | **Clean apply.** Local `client.c` and the
upstream parent both have blob ID `ef64546c6d52a`. `git apply --check`
passed. Applying the patch to a temporary copy produced the exact
upstream postimage, which compiled against the local configured kernel.
|
| 6.3 Equivalent fix | The local source, path-limited history search,
and inspection of both callers found no equivalent guard. The candidate
is an ancestor of `origin/master` and is absent from local `HEAD`
ancestry. |

### Phase 7 — Subsystem context

| Step | Record: |
|---|---|
| 7.1 Criticality | **IMPORTANT** for users of the 9p filesystem. The
change affects shared 9p client reply handling, including the
filesystem’s durability operation. |
| 7.2 Activity | The latest 20 local commits under `net/9p` and `fs/9p`
include Xen, USB transport, and filesystem fixes. Blame and the
introduction diff establish that this particular decoder behavior is
longstanding. |

### Phase 8 — Impact and risk

| Step | Record: |
|---|---|
| 8.1 Population | Users of a 9P2000.L filesystem connected to an
affected server. The checkout’s configuration enables both
`CONFIG_NET_9P` and `CONFIG_9P_FS`. |
| 8.2 Trigger | The server must return an error reply that decodes to
numeric zero. An unprivileged application with a suitable open file can
reach the `fsync()` path. The malformed server response is a separate
condition. Its field frequency is unknown. |
| 8.3 Severity | **HIGH** for correctness. An application can receive a
successful durability acknowledgement after the server reported failure.
Actual data loss, a crash, or memory corruption was not established. |
| 8.4 Trade-off | **High benefit for affected clients, very low
regression risk.** Rejecting the contradictory response preserves the
application’s ability to detect failure. Valid success replies and valid
errno values retain their existing behavior. |

### Phase 9 — Stable rules and decision

| Step | Record: |
|---|---|
| 9.1 Evidence | **For:** verified false `fsync()` success, longstanding
local defect, maintainer acceptance, exact source match, successful
build, and focused tests. **Limitations:** server behavior determines
exposure, field incidence is unknown, and testing did not include a live
mount. |
| 9.2.1 Obviously correct and tested | **PASS.** The control flow is
direct. The patched object compiled, and eight isolated tests of the
patched function passed with decoding and string lookup stubbed. |
| 9.2.2 Real user-visible bug | **PASS.** The VFS-to-RPC return path
establishes that an application can receive success for a failed
operation. |
| 9.2.3 Important issue | **PASS.** Silently acknowledging a failed
filesystem sync is a substantive correctness issue. |
| 9.2.4 Small and contained | **PASS.** Three added lines in one
function and one file. |
| 9.2.5 No new feature or API | **PASS.** The change uses the existing
protocol-error return path. |
| 9.2.6 Applies to this tree | **PASS.** Identical preimage, clean
application, exact postimage, and successful object build. |
| 9.3 Exception | None needed. The change qualifies as an ordinary bug
fix under the [local stable rules](/home/sasha/linux-
cve/Documentation/process/stable-kernel-rules.rst:9). |
| 9.4 Decision | Backport the standalone commit to v7.3.6 without
adjustment. |

### Verification

- **Phases 1–2:** Matched the subject to `241d469012265`, read the full
  commit and trailers, checked `git show --numstat`, and compared the
  hunk with the local decoder, protocol definitions, and string mapper.
  These checks established the scope and the distinction between the
  numeric and legacy paths.
- **Phase 3:** Ran line-limited `git blame`, inspected `ca41bb3e21d7b`
  and its parent, and read the introduction and later decoder fixes.
  `git merge-base --is-ancestor` excluded `4f7ebe8072428` from v2.6.36
  and confirmed it in v2.6.37-rc1, v2.6.37, and local `HEAD`. Path-
  limited file, function, and author history plus `MAINTAINERS` supplied
  the contributor and prerequisite checks.
- **Phase 4:** Ran `b4 dig -c` and its `-a`, `-w`, and `-m` variants.
  Direct web opens failed. `b4` and `lei` retrieved both threads,
  including the maintainer’s reply. Searched the general and stable
  archives by subject, author, function, and reply type, and inspected
  the broader matches.
- **Phase 5:** Semcode was unavailable. Used `git grep`, `rg`, and
  direct source inspection to verify both RPC callers, their return
  ordering, the regular-file operation table, VFS dispatch, the client
  `fsync()` return, and nearby error handling.
- **Phases 6–7:** Checked the release tag, Makefile version, commit
  ancestry, blob IDs, clean patch application, file history, and recent
  subsystem history. Built the patched `client.o` in a temporary
  directory using the configured v7.3.6 tree. The reviewed source file
  remained unmodified.
- **Phase 8:** Checked Kconfig and `.config`, traced the user-visible
  result, and ran eight isolated checks covering a zero numeric error,
  valid numeric errors, ordinary success, header and field decode
  failures, and legacy fallback. An initial test-source extraction
  failed before compilation. The corrected extraction used the patched
  function body and all eight checks passed.
- **Phase 9:** Compared those findings with the local stable rules.
  **Unverified** items are live-server behavior in an end-to-end test,
  field incidence, independent runtime testing, and actual data loss.
  The decision rests on the verified incorrect return value.

**YES**

 net/9p/client.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/net/9p/client.c b/net/9p/client.c
index ef64546c6d52a..e63e8c2a853df 100644
--- a/net/9p/client.c
+++ b/net/9p/client.c
@@ -448,6 +448,9 @@ static int p9_check_errors(struct p9_client *c, struct p9_req_t *req)
 		p9_debug(P9_DEBUG_9P, "<<< RLERROR (%d)\n", -ecode);
 	}
 
+	if (!err)
+		err = -EPROTO;
+
 	return err;
 
 out_err:
-- 
2.53.0

