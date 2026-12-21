Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797874940;
	b=gf1oUq1RLle0oo8o3oVsILaWVZtk+0JjMsLqzSvLCgTycD3gH4v9ryzCvYKxBY7Px0c5
	 xBv9T6mkft3AnYWZTv8xOYLh7F0P+4x/Tq928TMHytVTMyIJuR4AjpqDI5lVu5n6FSUQX
	 RlUC5mUcKNRp+/vsYvvYVlzcPaHrBkVdxqXnM6prbSCIqQyfIDV0jpWZqQgPD8UYIEvHf
	 6A09X480JmkLJQ+JB0fHZAwt5qTH8d9xs/gKpvQM7wXz0TB6AriW1bObsnlXRBKfE2Dn2
	 ePG5cDpSHCt2ODHb1qkzBS/EE/OBHiUguroq7J9+yassliftmNcb+pmsfWAlwV9635A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797874940;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=OjVGHDsgr5TSvtVYZLOuMUs0SsOykBVns3pN/c53Ih8=;
	b=2exzuceXn8pBS/WNZ2bmNUVd7Fo7IkiHVXBTSwatCXMOtgm4dtz6/UnXOPhHThGt9vAZ
	 VDVAyJg0m934AIbZy9ENzBzwXJtC4LjW+lSVQkjiR/JbXOpz26nsGUgOcTjUwvLn30tjb
	 BhgGzKBJN10/oz77mhAe9IV8KD3uVmo+bLnpYSBJTveFl8mEP/Tw/YotzTOu2+LEzVJZd
	 OxzbozJXm2Axs2lAIzWCmU5VBwHnFRRrC0NakGVN5ELu5oV33t78/cfufmIpXeYZr7mLA
	 gyK/X4SOnRjYIx7yt/Ag+4LV68kCjOLIgHaraFiqjigc36wVe365ljY2RmDhXFPnVbA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JlJn+drs;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 56AF46164626;
	Mon, 21 Dec 2026 17:42:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JlJn+drs
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 09D751F000DA;
	Mon, 21 Dec 2026 17:42:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797874940;
	bh=OjVGHDsgr5TSvtVYZLOuMUs0SsOykBVns3pN/c53Ih8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=JlJn+drswxjzjrOMgYLEbSwCUfNQ53VfvwqPZCEIp+kZU06rANlwv0yQCRSKGsidX
	 JnVEoRP/N9qpzT9ZCeI9Kl/lEWJaMvkMGHa/0jwaa06ZtISIqLnN1lJznJnET9cyJf
	 ps3OhvOjnn0IYvo8LSV86M/oMeUjIxBxVFcfPK7AJQaj+n2p8w892XiptaftKnWAgc
	 3SRPzvZXFihFYlVgQjmbGyRapNmjLdSrriOtLv1d2/KhouYm8tJMGIE5B98SWgVYVH
	 CmMRQp1dOWZdoYie8pa8H33QSDRAZX2R+H9eClUOocmeLrJkFrL/TF7p+UEFQeU7TY
	 naRvfFkEJ3iyw==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Benjamin Coddington <ben.coddington@hammerspace.com>,
	Benjamin Coddington <bcodding@hammerspace.com>,
	Jeff Layton <jlayton@kernel.org>,
	Anna Schumaker <anna.schumaker@hammerspace.com>,
	Sasha Levin <sashal@kernel.org>,
	trond.myklebust@hammerspace.com,
	anna@kernel.org,
	linux-nfs@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.1] NFSv4.1/pnfs: derive loga_maxcount from the LAYOUTGET reply buffer
Date: Mon, 21 Dec 2026 12:04:24 -0500
Message-ID: <20261221171316.1184659-949-sashal@kernel.org>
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

From: Benjamin Coddington <ben.coddington@hammerspace.com>

[ Upstream commit fcfcf04e9fb9c93b13dc51932ea995ff279c705f ]

The client advertises a fixed PNFS_LAYOUT_MAXSIZE (4096) in
loga_maxcount no matter what reply buffer it actually allocated.  The
two only happen to agree for layout drivers that cap
max_layoutget_response at a single page.  Block and SCSI layouts
allocate a session-sized reply buffer, yet still tell the server it
must not send more than 4KB of layout: a server whose extent list
encodes larger than a page returns NFS4ERR_TOOSMALL even though the
client has ample room to receive it.

Set loga_maxcount from the size of the page array allocated for the
reply.  The client never advertises more than it can receive, and any
future change to the reply buffer sizing automatically carries its
wire advertisement with it.

Assisted-by: Claude:claude-opus-4-8
Signed-off-by: Benjamin Coddington <bcodding@hammerspace.com>
Reviewed-by: Jeff Layton <jlayton@kernel.org>
Signed-off-by: Anna Schumaker <anna.schumaker@hammerspace.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

**Backport `fcfcf04e9fb9` to the checked-out v7.3.6 tree.** Its pNFS
client can allocate enough space for a block or SCSI layout and still
tell the server that it can accept only 4096 bytes. A server that honors
that limit can reject the request, causing an unnecessary fallback to
I/O through the metadata server. The one-line fix advertises the
capacity already allocated. It applies cleanly, and I compiled the
patched `pnfs.o` against this checkout. [Local
allocator](/home/sasha/linux-cve/fs/nfs/pnfs.c:1166) · [RFC 8881
§18.43.3](https://www.rfc-editor.org/rfc/rfc8881.html#section-18.43.3)

### Phase 1 — Commit message

| Step | Record: |
|---|---|
| 1.1 | **NFSv4.1/pnfs · derive.** Set the LAYOUTGET request’s
`loga_maxcount` from the reply buffer allocated for that request. |
| 1.2 | All four trailers are `Assisted-by: Claude:claude-opus-4-8`,
`Signed-off-by: Benjamin Coddington <bcodding@hammerspace.com>`,
`Reviewed-by: Jeff Layton <jlayton@kernel.org>`, and `Signed-off-by:
Anna Schumaker <anna.schumaker@hammerspace.com>`. There is no `Fixes`,
`Reported-by`, `Tested-by`, `Acked-by`, `Link`, or stable `Cc` trailer.
|
| 1.3 | The author describes an extent list whose encoded layout exceeds
4096 bytes but fits the client’s allocated pages. The server returns
`NFS4ERR_TOOSMALL` because the request advertises 4096. The message
identifies block and SCSI layouts and gives no affected release, crash
trace, or individual incident report. |
| 1.4 | The neutral verb “derive” describes a protocol-correctness fix.
The body identifies both the incorrect request field and the server
error it causes. |

### Phase 2 — Diff

| Step | Record: |
|---|---|
| 2.1 | `fs/nfs/pnfs.c`, **+1/−1**, one hunk in
`pnfs_alloc_init_layoutget_args()`. |
| 2.2 | On successful request initialization, the old code assigns
`PNFS_LAYOUT_MAXSIZE` to `args.maxcount`. The patch assigns
`args.layout.pglen`, which the function has already set to `max_pages *
PAGE_SIZE` after allocating those pages. |
| 2.3 | **Logic and protocol sizing.** `encode_layoutget()` sends
`args.maxcount` as a 32-bit value. The RPC receive path independently
uses `layout.pglen` as its page-buffer length. The fix makes those two
values agree. |
| 2.4 | **Low regression risk.** Both fields are `__u32`. The decoder
checks the declared layout-body length against the bytes received, and
the block/SCSI decoder reads extents from the page array. The change
requires no new allocation, locking, or lifetime management. |

Sources for the sizing and decoding checks are the [argument
types](/home/sasha/linux-cve/include/linux/nfs_xdr.h:254), [wire
encoder](/home/sasha/linux-cve/fs/nfs/nfs4xdr.c:2058), [RPC receive
setup](/home/sasha/linux-cve/fs/nfs/nfs4xdr.c:3122), [reply
decoder](/home/sasha/linux-cve/fs/nfs/nfs4xdr.c:6140), and [block/SCSI
extent decoder](/home/sasha/linux-
cve/fs/nfs/blocklayout/blocklayout.c:663).

### Phase 3 — Git history

| Step | Record: |
|---|---|
| 3.1 | Blame attributes the current assignment to `83026d80a16e`, a
retry refactor. Earlier history shows `b1f69b754ee3` introduced the
4096-byte advertisement in v2.6.37. `35124a0994fc` then added session-
sized receive pages while retaining that assignment. The resulting
mismatch dates to **v2.6.39**. Both commits are ancestors of local
`HEAD`. |
| 3.2 | The candidate has no `Fixes:` target. The introduction above was
verified from the historical diffs and release-tag ancestry. |
| 3.3 | The immediately preceding upstream commit, `28c950413605`,
handles `NFS4ERR_TOOSMALL`. Its local counterpart is `db9ff4e24e34`.
That change suppresses repeated layout requests after failure. The
candidate prevents an avoidable failure on the first request. |
| 3.4 | Benjamin Coddington is a regular NFS client contributor. His
local history includes the companion error-handling fix and several
filelayout and flexfiles fixes. `MAINTAINERS` lists Anna Schumaker and
Trond Myklebust for the client, and Jeff Layton as a server co-
maintainer. |
| 3.5 | The candidate uses only fields and allocation logic already
present. Subsequent series commits add retry, oversized-reply handling,
and size learning. None is required to advertise the buffer that v7.3.6
already allocates. |

### Phase 4 — Mailing-list research

| Step | Record: |
|---|---|
| 4.1 | `b4 dig` identified patch 2/6 in v1 on August 13 and v2 on
September 4, 2026. Both submissions and the upstream commit have the
same patch ID. V2 was the latest revision found. Jeff Layton reviewed
the series. His comment concerned patch 1, as did Anna Schumaker’s later
question about errno translation. I found no objection to patch 2 in
either thread. [V1 review](https://lore.kernel.org/linux-
nfs/87bd83fcbd5622579460411db8862b7e5fcbc076.camel@kernel.org/) · [V2
patch](https://lore.kernel.org/linux-nfs/00b6104da8c79abb2213c3ef9deed7d
b63330a55.1788453839.git.bcodding@hammerspace.com/) |
| 4.2 | `b4 dig -w` identified Benjamin Coddington, Trond Myklebust,
Anna Schumaker, `linux-nfs`, Jonathan Curley, Mike Snitzer, and Jeff
Layton as original participants. Layton supplied the review trailer. |
| 4.3 | The author reports wire testing against `reffs` at **2 and 64
flexfiles stripes**, exercising both a server returning
`NFS4ERR_TOOSMALL` and one sending an oversized reply. This is series-
level testing. I found no separate block/SCSI runtime result or
affected-user count. [Test report in the cover
letter](https://lore.kernel.org/linux-
nfs/cover.1788453839.git.bcodding@hammerspace.com/) |
| 4.4 | Patch 1 handles fallback. Patch 2 corrects the advertisement.
Patches 3–5 grow the buffer on retry, handle oversized replies, and
remember a successful larger size. Patch 6 changes flexfiles stripe-
array allocation. Patch 2 independently benefits layouts for which the
initial allocation already exceeds 4096. |
| 4.5 | The cover letter explicitly nominates patch 1 for stable. The
stable-list search found the companion fallback fix. I found no separate
reviewer nomination or objection for patch 2. |

### Phase 5 — Call paths

| Step | Record: |
|---|---|
| 5.1 | `pnfs_alloc_init_layoutget_args()` is the only modified
function. |
| 5.2 | It has three direct callers: `pnfs_update_layout()` for ordinary
layout acquisition, and `_lgopen_prepare_attached()` and
`_lgopen_prepare_floating()` for OPEN compounds. The OPEN path requires
the driver’s `PNFS_LAYOUTGET_ON_OPEN` flag. The local block and SCSI
drivers use the ordinary I/O path. |
| 5.3 | `max_response_pages()` derives a page count from the session
forechannel response size. The allocator applies any driver cap, calls
`nfs4_alloc_pages()`, then records the allocated byte count in `pglen`.
|
| 5.4 | An ordinary file read can reach NFS page I/O, the block driver’s
`bl_pg_init_read()`, `pnfs_generic_pg_init_read()`,
`pnfs_update_layout()`, and the changed allocator. The write path has
corresponding callbacks. A user with file access on an established mount
can reach this path. |
| 5.5 | GETDEVICEINFO also derives its advertised limit from receive
sizing, with its own overhead adjustment. For LAYOUTGET, the remaining
`PNFS_LAYOUT_MAXSIZE` in `decode_layoutget_maxsz` contributes to XDR
reply-size accounting. The receive page vector takes its length from
`pglen`. |

The relevant call sites are in [NFS page I/O](/home/sasha/linux-
cve/fs/nfs/read.c:64), [block-layout dispatch](/home/sasha/linux-
cve/fs/nfs/blocklayout/blocklayout.c:943), [layout
acquisition](/home/sasha/linux-cve/fs/nfs/pnfs.c:2317), [OPEN
preparation](/home/sasha/linux-cve/fs/nfs/pnfs.c:2498), and
[GETDEVICEINFO sizing](/home/sasha/linux-cve/fs/nfs/pnfs_dev.c:107).

### Phase 6 — Local applicability

| Step | Record: |
|---|---|
| 6.1 | `git describe HEAD` returned **v7.3.6**, at `1a0388846138`. The
Makefile agrees. The checkout records the allocated capacity at
`pnfs.c:1194`, then assigns the fixed limit at `pnfs.c:1213`. |
| 6.2 | **Clean apply.** `git apply --check --index` accepted the
upstream diff. I applied it to a temporary copy of the local source and
compiled `pnfs.o` against the checkout’s x86-64 configuration with
`CONFIG_NFS_V4=y` and `CONFIG_PNFS_BLOCK=y`. |
| 6.3 | The existing fallback fix maps the error to `-EMSGSIZE`, sets
the failure bit for the layout I/O mode, and returns no segment. Generic
block-layout page I/O then uses the metadata server. The fixed 4096-byte
advertisement is still present. |

### Phase 7 — Subsystem context

| Step | Record: |
|---|---|
| 7.1 | **IMPORTANT, filesystem-specific.** The changed code belongs to
the maintained NFS client and serves pNFS layout acquisition. |
| 7.2 | The latest 20 local `fs/nfs/` commits include pNFS fallback,
filelayout, flexfiles, and local-I/O fixes. The subsystem is active. The
historical diffs establish the age of this particular bug. |

### Phase 8 — Impact and risk

| Step | Record: |
|---|---|
| 8.1 | The clearest beneficiaries are pNFS block and SCSI clients.
Their drivers leave `max_layoutget_response` unset and receive session-
sized page arrays. Filelayout and flexfiles specify 4096, which rounds
to one page. On a 4 KiB-page kernel they still advertise 4096 after this
patch. On a larger-page kernel even those drivers can advertise more. |
| 8.2 | The request must need a new layout, the server’s required
encoded layout must exceed 4096 bytes, and the larger reply must fit the
allocated pages and the session response limit. This is a size-dependent
condition during normal I/O. Its deployment frequency is unverified. |
| 8.3 | **MEDIUM.** The client can lose use of pNFS for an affected file
and I/O mode. In this tree, the fallback sets a failure bit with a
120-second retry interval, and reads or writes can proceed through the
metadata server. The demonstrated consequence is loss of the intended
data path. |
| 8.4 | **Favorable.** The fix restores layout acquisition for the
affected requests at the cost of changing one wire value. The practical
limits are the existing fallback and servers that return only small
layouts. For example, the local Linux NFS server caps block extent-list
sizing at its own `PAGE_SIZE`. [Client retry logic](/home/sasha/linux-
cve/fs/nfs/pnfs.c:536) · [I/O fallback](/home/sasha/linux-
cve/fs/nfs/pnfs.c:2924) · [Server extent sizing](/home/sasha/linux-
cve/fs/nfsd/blocklayout.c:118) |

### Phase 9 — Stable decision

**9.1 Record:** The case for backporting is the verified wire mismatch,
the avoidable fallback during ordinary file I/O, the existing multipage
decoder, maintainer review, clean application, and successful local
compilation. The limits are the narrower affected population,
functioning metadata-server fallback, and series-level scope of the
reported runtime tests. A dedicated block/SCSI interoperability run and
deployment prevalence remain unverified.

**9.2 Record:** Assessment against the [local stable
rules](/home/sasha/linux-cve/Documentation/process/stable-kernel-
rules.rst:8).

| Criterion | Result | Evidence |
|---|---|---|
| Obviously correct and tested | PASS | The advertised value matches the
receive-page length. The author wire-tested the series, and the patched
local source compiled. |
| Fixes a real bug | PASS | The client advertises a smaller maximum than
it allocated, giving a conforming server a reason to reject the request.
|
| Important user impact | PASS | An affected file loses use of the pNFS
data path. The existing fallback limits severity to medium. |
| Small and contained | PASS | One assignment, one function, one file. |
| No new feature or API | PASS | Uses existing request and reply fields
in the existing LAYOUTGET operation. |
| Applies to this tree | PASS | Exact upstream diff passed the
index/worktree applicability check and the patched object built. |

**9.3 Record:** No exception category is needed. This is a protocol-
correctness fix.

**9.4 Record:** Backport the single commit to v7.3.6. Its standalone
benefit is correcting the first request whenever the client already has
sufficient receive space.

### Verification

| Phase | Actions and results |
|---|---|
| 1 | Located the exact subject in path-limited upstream history. `git
show -s --format=fuller` confirmed the hash, author, body, and four
trailers. |
| 2 | `git show --numstat` and the full hunk confirmed +1/−1. Read the
local allocator, field declarations, XDR encoder and decoder, SunRPC
page setup, and block extent decoder. They establish allocation size,
wire value, receive length, and decode bounds. |
| 3 | Used line-limited blame, path-limited `git log -S` and `-G`,
historical diffs, and release-tag ancestry checks to distinguish the
original constant from the later multipage mismatch. Inspected the
candidate’s parent, subsequent series commits, local file history,
author history, and `MAINTAINERS`. |
| 4 | Ran `b4 dig` in default, `-a`, `-w`, and `-m` modes. Read both
threads and compared patch IDs. Both revisions and the commit yielded
`f31226b343e6`. Direct lore web requests were denied and some individual
thread fetches returned 503. The recovered mailboxes supplied the
reviews, cover letter, and test report. An exact stable-list search
returned no match, while a broader search found the companion fix.
Verified the error semantics against [RFC 8881
§18.43.3](https://www.rfc-editor.org/rfc/rfc8881.html#section-18.43.3).
|
| 5 | Semcode was unavailable. `git grep` found all three direct
callers. Read file-operation dispatch, page-I/O setup, driver callbacks,
OPEN guards, RPC construction, and GETDEVICEINFO sizing to verify
reachability and the comparison. |
| 6 | `git describe`, the Makefile, and `git rev-parse` identified
v7.3.6. Read the unchanged local assignment and the companion fallback
code. The apply check passed, the temporary patched object compiled, and
the reviewed source files had no working-tree changes. |
| 7 | Checked the NFS client entry in `MAINTAINERS` and the 20 most
recent path-limited `fs/nfs/` commits for ownership and activity. |
| 8 | Checked driver initializers, Kconfig, page rounding, error
translation, failure-bit timeout, metadata-server fallback, and the
Linux server’s extent cap. These establish the affected configurations
and failure mode. **Unverified:** deployment frequency, number of
affected users, and an end-to-end block/SCSI run on v7.3.6. |
| 9 | Compared the verified behavior, size, testing, and applicability
with the checkout’s stable rules. The recommendation rests on the client
correctness defect and its local I/O consequence. |

**YES**

 fs/nfs/pnfs.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/fs/nfs/pnfs.c b/fs/nfs/pnfs.c
index 0af3a02cea6fb..90ca629aedc09 100644
--- a/fs/nfs/pnfs.c
+++ b/fs/nfs/pnfs.c
@@ -1211,7 +1211,7 @@ pnfs_alloc_init_layoutget_args(struct inode *ino,
 				lgp->args.minlength = i_size - range->offset;
 		}
 	}
-	lgp->args.maxcount = PNFS_LAYOUT_MAXSIZE;
+	lgp->args.maxcount = lgp->args.layout.pglen;
 	pnfs_copy_range(&lgp->args.range, range);
 	lgp->args.type = server->pnfs_curr_ld->id;
 	lgp->args.inode = ino;
-- 
2.53.0

