Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797875099;
	b=dt3s32I0fRD719WU8X0d0ZUB49YwzbrGNXn/4JCQk/TbqPUOEJG9jsW9hKD4GgbcMIvx
	 UreZZe/ctxoEHA+83fNJ/L/04qYhZIhLTgDrsIZmhc1kkIUNTsHnRr6Rs3At3mSJc5had
	 TEtskxzRXclvM8eV59RzE4JIOYPoLz3mI9wY4gtqHuv6mFEDE1thvYO/0LaDF4v8/W0ak
	 xJJ5fBprMSkoqwCa9qVYzvpuEV2MFFgMaqBf2KUkQIsHvrf/G46z1i/zxddtn8b92KwG4
	 ntkyzvOH7sic5bwQrLNlrWX5g6Z4BAte8Lcc0fjOuYMJVG48ILeuv6xHguITsHBx5RA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797875099;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=DIe2xBwVw7qjTdLc7zOoPG5ve1JWMYKPwBHgo9fNkEs=;
	b=Lyzwa1NczexZi7G4AGrxtBJU9O6v97yATeL4R5BjpkcBst+0jb1V8PCe24sVDBJFgxs0
	 b2IzZHOWKobMpDQc1x6LwyK6+ofaAg+goO3drQiZTbdgNL4W4DyUdQvghEeStwNBc6BXx
	 5kZ1vOBqx+R0x9GcipvpwiY38WNMW/wP67yTd9wa3lvyTrP/cbMMiZ+bW+fzQ2cEuSGKr
	 PwsPqXqqVA1CbwTDbcannfVibrYMZG/XXcQIJyx4XpG8BCp5CgpxCZqFjLyB5HZEWRPFt
	 vcloFPPfNO231kEWMfCq96vYnjasB+pLD29iIN8E4naTdq3VIrAcDk/l9iLp6nRpygg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Nf73CQG6;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 368AC608902A;
	Mon, 21 Dec 2026 17:44:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Nf73CQG6
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7E7871F00AE9;
	Mon, 21 Dec 2026 17:44:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797875098;
	bh=DIe2xBwVw7qjTdLc7zOoPG5ve1JWMYKPwBHgo9fNkEs=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Nf73CQG6EtspzDFwzn5W1HQifZ7vpr8MpB1LCPrwSzgYQH9YZsPaaRrAN1lMe3tsH
	 Gc4yad7dpj6BL7ll85AYml+F2p9Y2WYuYX6OehVmxKADYC8MpjFIsgj4yaP3hzVWUu
	 NIP+HkWTV/TtjFNXFx9ADDQpsGogsww/nkPNBi1XkhDKkrJV626jcenlUsW6/NAe/l
	 QK1iML6oquFBln59k5guQxjer4Oom/lG5YOWNxoCUnqHaUumTk2Kc9WCIHXwv5wUca
	 NgbdjBEXOz1WEbjebNSXQpSu2Q202S4tGexmdhipQtyLJ6sKtby/wDwMlpuhrrrSCA
	 CB2qal35YSOUQ==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Manuel Ebner <manuelebnerli@mailbox.org>,
	Jan Kara <jack@suse.cz>,
	Randy Dunlap <rdunlap@infradead.org>,
	Theodore Ts'o <tytso@mit.edu>,
	Sasha Levin <sashal@kernel.org>,
	adilger.kernel@dilger.ca,
	corbet@lwn.net,
	linux-ext4@vger.kernel.org,
	linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.1] ext4, doc: remove unnecessary bracket
Date: Mon, 21 Dec 2026 12:05:55 -0500
Message-ID: <20261221171316.1184659-1040-sashal@kernel.org>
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

From: Manuel Ebner <manuelebnerli@mailbox.org>

[ Upstream commit addc6c34e5aec1ee279d820b3468718adda38040 ]

Fix sentence structure to improve readability

Signed-off-by: Manuel Ebner <manuelebnerli@mailbox.org>
Reviewed-by: Jan Kara <jack@suse.cz>
CC: Randy Dunlap <rdunlap@infradead.org>
Acked-by: Randy Dunlap <rdunlap@infradead.org>
Link: https://patch.msgid.link/20260916104251.296148-3-manuelebnerli@mailbox.org
Signed-off-by: Theodore Ts'o <tytso@mit.edu>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

Backport `addc6c34e5aec` to the checked-out **v7.3.6** tree under your
documentation-fix exception. Its ext4 guide contains an unmatched
opening parenthesis in the sentence about rebuilding a directory index
with `e2fsck -D`. The patch applies cleanly, and I verified that the
rendered page changes only at the corrected punctuation. The benefit is
clearer recovery guidance for readers. The edit has no kernel runtime
effect.

### Phase 1 — Commit message

| Step | Record: |
|---|---|
| 1.1 Subject | `ext4, doc` is the subsystem prefix. The verb is
`remove`. The stated intent is to improve sentence structure. |
| 1.2 Tags | `Signed-off-by: Manuel Ebner <manuelebnerli@mailbox.org>` ·
`Reviewed-by: Jan Kara <jack@suse.cz>` · `CC: Randy Dunlap
<rdunlap@infradead.org>` · `Acked-by: Randy Dunlap
<rdunlap@infradead.org>` · `Signed-off-by: Theodore Ts'o
<tytso@mit.edu>`. The `Link:` trailer identifies the [v2 submission](htt
ps://patch.msgid.link/20260916104251.296148-3-
manuelebnerli@mailbox.org). There are no `Fixes:`, `Reported-by:`,
`Tested-by:`, or stable `Cc:` trailers. |
| 1.3 Body | The author identifies readability as the problem. The diff
shows the cause: an opening parenthesis that never closes. The message
gives no affected version, runtime symptom, or bug report. |
| 1.4 Hidden fix | The stated intent accounts for the entire diff. There
is no hidden change to checksum handling or recovery. |

### Phase 2 — Diff

| Step | Record: |
|---|---|
| 2.1 Inventory | One file, one hunk, one insertion and one deletion. No
function is modified. [Changed sentence](/home/sasha/linux-
cve/Documentation/filesystems/ext4/directory.rst:432) |
| 2.2 Before and after | `directory index (which` becomes `directory
index, which`. The sentence still gives the same command, condition, and
reason for rebuilding the index. |
| 2.3 Mechanism | An editorial correction replaces an unmatched opening
parenthesis with a comma before the explanatory clause. |
| 2.4 Quality | The edit is minimal. Both versions of the complete page
rendered without warnings, and their HTML bodies differed only at the
intended punctuation. |

### Phase 3 — Git history

| Step | Record: |
|---|---|
| 3.1 Blame | `60edae3a0424f` introduced the wording when Darrick J.
Wong imported the directory-layout chapter in 2018. The commit is absent
from v4.18 and present in v4.19-rc1 and v4.19, making v4.19 the first
final release containing it. It is an ancestor of local `HEAD`. |
| 3.2 Introducing commit | There is no `Fixes:` target. The introducing
commit was verified independently from blame and its added text. |
| 3.3 File history | `3103084afcf23` removed escaping in nearby lines.
`4b471b736ea1c` revised the hash-tree description. The unmatched
parenthesis survived both edits. |
| 3.4 Author | The author-scoped history of `fs/ext4` and its
documentation returned this candidate as Manuel Ebner’s only match on
`origin/master`, and none on local `HEAD`. The local maintainer entry
names Theodore Ts’o as maintainer and Jan Kara as reviewer.
[MAINTAINERS](/home/sasha/linux-cve/MAINTAINERS:9852) |
| 3.5 Dependencies | The commit references no prerequisite. Its parent’s
complete file blob matches the local `HEAD` blob, and the patch applies
independently. |

### Phase 4 — Mailing lists

| Step | Record: |
|---|---|
| 4.1 Discussion | `b4 dig` matched v2 by patch ID. In v1, Ebner deleted
the parenthesis. Dunlap suggested closing it or using a comma. V2
adopted the comma, Dunlap acknowledged it, and Kara confirmed his review
still applied. V2 was the latest revision found. Neither thread
contained a NAK or stable nomination. [v1 discussion](https://lore.kerne
l.org/all/20260902143254.702971-2-manuelebnerli@mailbox.org/) · [v2 disc
ussion](https://lore.kernel.org/all/20260916104251.296148-3-
manuelebnerli@mailbox.org/) |
| 4.2 Recipients | `b4 dig -w` confirmed that Ts’o, Kara, Dunlap,
Jonathan Corbet, the other listed ext4 reviewers, and the `linux-ext4`,
`linux-doc`, and `linux-kernel` lists received the submission. |
| 4.3 Bug report | The commit link leads to the patch. The retrieved
threads document the punctuation problem. They give no report of a
failed recovery or a count of affected users. |
| 4.4 Series | V1 and v2 were revisions of one patch. The maintainer’s
reply identifies it as `[1/1]`. |
| 4.5 Stable discussion | Stable-archive searches by subject, message
ID, and date-bounded topic terms returned no matches. An unrestricted
body search timed out, so the archive-wide absence of discussion is
unverified. |

### Phase 5 — Code semantics

| Step | Record: |
|---|---|
| 5.1 Functions | The sole hunk changes an ordinary reStructuredText
paragraph. There are no modified or added functions. |
| 5.2 Callers | No function has a changed call site. |
| 5.3 Callees | `e2fsck -D` appears as reader-facing text. The document
does not invoke it. |
| 5.4 Reachability | Readers encounter the defect when reading the
directory-index checksum section. There is no syscall, mount, or
recovery execution path through the edit. |
| 5.5 Similar patterns | A search of the local ext4 documentation found
the exact malformed phrase once. |

### Phase 6 — Local applicability

| Step | Record: |
|---|---|
| 6.1 Presence | `git describe HEAD` returned `v7.3.6`, consistent with
the Makefile. The typo is present at [directory.rst line
432](/home/sasha/linux-
cve/Documentation/filesystems/ext4/directory.rst:432). |
| 6.2 Backport difficulty | Clean apply. `git apply --check` passed.
Applying the patch to a temporary copy of the local file produced a
byte-for-byte match with the candidate’s resulting file. |
| 6.3 Equivalent fix | The old wording is still present, and the local
file is identical to the candidate’s preimage. No equivalent correction
is in this checkout. |

### Phase 7 — Subsystem

| Step | Record: |
|---|---|
| 7.1 Criticality | **IMPORTANT** subsystem, ext4. The affected material
is its on-disk directory-format documentation. |
| 7.2 Activity | The latest 20 subsystem entries include active fixes to
mapping, encryption, and directory handling. The local history of this
documentation file shows five entries since its move to the current
path. |

### Phase 8 — Impact and risk

| Step | Record: |
|---|---|
| 8.1 Population | Readers consulting the ext4 directory-index
documentation. |
| 8.2 Trigger | Reading the paragraph exposes the typo. No privilege,
kernel configuration, or timing condition is required. The frequency of
readership is unverified. |
| 8.3 Severity | **LOW.** The sentence has malformed punctuation. The
prescribed recovery command and its meaning are intact. |
| 8.4 Trade-off | The readability benefit is small and verified by
review. Regression risk is negligible given the identical preimage,
clean application, and rendered-output comparison. |

### Phase 9 — Stable criteria and decision

| Step | Record: |
|---|---|
| 9.1 Evidence | The defect exists locally, the reviewer-requested
wording resolves it, and the patch applies and renders correctly. The
case against backporting is its low severity. The in-tree rules exclude
trivial edits without user benefit. Here the demonstrated benefit is
readability, and your rubric expressly includes documentation fixes.
[Local stable rules](/home/sasha/linux-cve/Documentation/process/stable-
kernel-rules.rst:30) |
| 9.2 Criteria | **1 PASS** — reviewed and render-tested. **2 PASS** —
corrects a visible defect for documentation readers. **3 FAIL** —
cosmetic severity, with no operational failure established. **4 PASS** —
one changed line in one file. **5 PASS** — no feature or API change. **6
PASS** — applies exactly to v7.3.6. |
| 9.3 Exception | Documentation fix. |
| 9.4 Decision | Include the one-line correction in this tree under the
stated exception. |

### Verification

- **Phase 1.** A path-limited exact-subject search located
  `addc6c34e5aec` on `origin/master`. I checked its subject, body, and
  trailers against the supplied message.
- **Phase 2.** `git show --numstat`, the full diff, and `git diff
  --check` confirmed the single punctuation edit and clean whitespace.
- **Phase 3.** Blame at local `HEAD` and at the candidate’s parent
  identified the same origin. I inspected the introducing diff, checked
  release and `HEAD` ancestry, and searched path-limited file, author,
  and topic histories.
- **Phase 4.** `b4 dig -c`, `-a`, `-w`, and `-m` verified the patch ID
  match, revisions, recipients, and v2 thread. `lei` retrieved the v1
  discussion and queried the stable archive. Direct web fetches failed,
  and the unrestricted body search timed out. The thread findings come
  from the retrieved mail.
- **Phase 5.** Manual hunk inspection and `git grep` verified the prose-
  only scope and the single occurrence of the malformed phrase in the
  ext4 documentation.
- **Phase 6.** `git describe`, the Makefile, blob comparison, `git apply
  --check`, and an application to a temporary copy verified the target
  and exact backport. Full-page Docutils HTML comparison verified the
  rendered result.
- **Phase 7.** The local `MAINTAINERS` entry and path-limited subsystem
  history verified ownership and activity.
- **Phases 8–9.** I checked the impact assessment against the original
  and rendered paragraphs, the review discussion, the in-tree stable
  rules, and your documentation exception.

**YES**

 Documentation/filesystems/ext4/directory.rst | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/Documentation/filesystems/ext4/directory.rst b/Documentation/filesystems/ext4/directory.rst
index 9b003a4d453fe..6d8021309ca45 100644
--- a/Documentation/filesystems/ext4/directory.rst
+++ b/Documentation/filesystems/ext4/directory.rst
@@ -429,7 +429,7 @@ block (precisely the length of one dx_entry) are used to store a
 ``count`` entries in the dx_root/dx_node structures are adjusted as
 necessary to fit the dx_tail into the block. If there is no space for
 the dx_tail, the user is notified to run e2fsck -D to rebuild the
-directory index (which will ensure that there's space for the checksum.
+directory index, which will ensure that there's space for the checksum.
 The dx_tail structure is 8 bytes long and looks like this:
 
 .. list-table::
-- 
2.53.0

