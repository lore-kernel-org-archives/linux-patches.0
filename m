Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797873247;
	b=POj9LssR473sqwcb2ZjGbznqcVvYxKxOjt6mSSjGQcvze9VB1nzWc7kLPBd+tt+yDZH3
	 rhPpLuFnA1fxtmoMh5wjA+j7xKP/8AEN6AxMU98+GvTL5fQGB8D5oNoKvV3FjJoTtP5yX
	 FFJ9IWu+awTs6PyuFbjvddjVDhcZ76XjfMnsybbaQZ9iRU+Zu6nW9U1dE2KxA6Ik1p2eH
	 U+pGSOGnfaWGVHyr+WBslkaVe6vO1j0394pNmFM7vNo6UV7dR0bS3ghoQ12QG+iW8ROHS
	 yZvbT1aCuPi1zqOUJYBTMh7QSp1IxOX4TlXdnJeraPLJT4OoBJzDfsXmXNO+EfbggXQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797873247;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=OytuyvgZMTveiWNHPPBg29uvHhR8dI4K8RgkOSvgmzg=;
	b=CkgWw+VxoN9c9hVEQUZWQf4QpbHdgwkiaXeLd2OjnJHHTAUbD7N5USBKgK61a1Ctp98A
	 6WTNhBsWKXlliVryyUrCiP8TpqvLfr5BjXloLxHzCQjNNIga+26npN/Xd3fnSfGiabxxR
	 WdKP1grVWU/nuw5NOwYx2htmswRyb+9re/2b8T8YHLyFOtj2/aT7aArffVNPkizyN+Z5i
	 c21RQWTBy9a/VHLkp0Sv0WI83eGZZNfRGFLK6T45KF/+KmK0+qqvt7xnk9iSHqrxL2WzL
	 65We3KSm88mVLuqBB8EiWe6kZhNG/dWbh4osRsFi1aGedQtikCfI2LvZ06zdJMOwekw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="jZPFn/Yr";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D60D9606A6A9;
	Mon, 21 Dec 2026 17:14:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jZPFn/Yr
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 29F6C1F008B4;
	Mon, 21 Dec 2026 17:14:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797873247;
	bh=OytuyvgZMTveiWNHPPBg29uvHhR8dI4K8RgkOSvgmzg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=jZPFn/YrxZyRZRMWkpBz3NPLMTYSBiYa3rFm/En+LnfHXbLG1ESAJRS9n073sefC3
	 8QuK5peR+eBzPxsFOLj7402rEYMlqZUzTEKrHbnj8hK6VKakREezuyzpPxQ0yxacOB
	 hQR4hDxKlkqWSdU/pZ+E65MRl9EENrJuAsc3vn21CjbMOKlldq4nu0XdquqjQ7d5dF
	 AsG8lnTT4Rxxh+3CZP3DCS+sMBQGQ78lwEsNqU635TishL5zyHtkXqvY5rti1zZo0Z
	 vkn9x7aLLOxT2Esifp/AOJEgz48hgx5gLv6kgIUPlWYNK1/nxZhRWzQJOa73CYlip6
	 upKMocjdn6qJQ==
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
Subject: [PATCH AUTOSEL 7.3-6.1] docs: mctp: Fix the struct net_device name
Date: Mon, 21 Dec 2026 11:49:03 -0500
Message-ID: <20261221171316.1184659-28-sashal@kernel.org>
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

[ Upstream commit a07a9480298f666f92577fbe8c63d28bb9ed5e46 ]

struct netdevice does not exist; the type is struct net_device.

Use it.

Signed-off-by: Karl Mehltretter <kmehltretter@gmail.com>
Reviewed-by: Randy Dunlap <rdunlap@infradead.org>
Link: https://patch.msgid.link/20260905095116.42147-1-kmehltretter@gmail.com
Signed-off-by: Jakub Kicinski <kuba@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

**Backport `a07a9480298f` to the checked-out v7.3.6 tree.** Its MCTP
guide names the interface type `struct netdevice`. The local kernel
defines `struct net_device`, and MCTP stores a pointer to that exact
type. The patch corrects the identifier a reader needs to find in the
source. It applies cleanly and changes one line of documentation. [MCTP
guide](/home/sasha/linux-cve/Documentation/networking/mctp.rst:22) ·
[MCTP device member](/home/sasha/linux-cve/include/net/mctpdevice.h:20)
· [Type definition](/home/sasha/linux-
cve/include/linux/netdevice.h:2163)

### Phase 1 — Commit message

- **1.1 Record:** Subsystem `docs: mctp`. Action `Fix`. The subject
  identifies an incorrect structure name in the MCTP guide.
- **1.2 Record:** The complete commit trailers are `Signed-off-by: Karl
  Mehltretter <kmehltretter@gmail.com>`, `Reviewed-by: Randy Dunlap
  <rdunlap@infradead.org>`, `Link:` to the original submission, and
  `Signed-off-by: Jakub Kicinski <kuba@kernel.org>`. [Original submissio
  n](https://patch.msgid.link/20260905095116.42147-1-
  kmehltretter@gmail.com)
- **1.3 Record:** The body identifies the missing underscore and gives
  the correct C name. It cites no affected version, runtime symptom, or
  user report.
- **1.4 Record:** The fix is explicit. The diff contains no hidden
  change to kernel behavior.

### Phase 2 — Diff

- **2.1 Record:** `Documentation/networking/mctp.rst` is the sole
  changed file, with one insertion and one deletion. No function
  changes.
- **2.2 Record:** The only hunk replaces `struct netdevice` with `struct
  net_device` in the paragraph defining an MCTP interface. Both versions
  render the name as an inline literal.
- **2.3 Record:** This is a documentation correctness bug. The old
  spelling fails to identify the C type used by `struct mctp_dev`.
- **2.4 Record:** The one-character change agrees with both the type
  definition and the MCTP member declaration. The rendered paragraph
  check passed, and the diff touches no executable code. [Type
  definition](/home/sasha/linux-cve/include/linux/netdevice.h:2163) ·
  [Member declaration](/home/sasha/linux-
  cve/include/net/mctpdevice.h:19)

### Phase 3 — Git history

- **3.1 Record:** Blame attributes line 22 to Jeremy Kerr’s
  `6a2d98b18900`, “mctp: Add MCTP overview document.” Ancestry checks
  place its first mainline release at v5.15 and confirm it is an
  ancestor of this checkout.
- **3.2 Record:** The committed message has no `Fixes:` trailer. The
  original submission did cite `6a2d98b18900`, and inspecting that
  commit confirmed it added the incorrect line. The intervening local
  file history leaves the line intact. [Original submission](https://pat
  ch.msgid.link/20260905095116.42147-1-kmehltretter@gmail.com)
- **3.3 Record:** Local guide changes covered kernel internals, socket
  address types, and tag-control ioctls. A neighboring upstream patch,
  `0b799884350f7`, corrects `struct mctp_sk_key` in a separate packet-
  flow example around line 299. The two edits are independent.
- **3.4 Record:** Karl Mehltretter authored both MCTP documentation
  corrections and a contemporaneous Phonet documentation fix,
  `413999d2e588a`. The local maintainers file lists Jeremy Kerr and Matt
  Johnston for MCTP. [MCTP maintainers](/home/sasha/linux-
  cve/MAINTAINERS:15712)
- **3.5 Record:** No prerequisite is needed. The local guide is byte-
  identical to the candidate’s parent version, and the corrected type
  already exists here.

### Phase 4 — Mailing list

- **4.1 Record:** `b4 dig` matched the submission by patch ID and found
  one revision, v1. The three-message thread contains the submission,
  Randy Dunlap’s review, and a Patchwork notification. It contains no
  objection, revision request, or stable nomination. The posted patch
  also carried `Assisted-by: LLM` and the `Fixes:` trailer noted above.
  [Patch thread](https://lore.kernel.org/netdev/20260905095116.42147-1-
  kmehltretter@gmail.com/T/)
- **4.2 Record:** The author addressed both MCTP maintainers and copied
  `netdev`, `linux-doc`, Jonathan Corbet, Shuah Khan, and Randy Dunlap.
  Dunlap, a listed documentation reviewer, supplied the review. Jakub
  Kicinski, a listed networking maintainer, signed off. [Review reply](h
  ttps://lore.kernel.org/netdev/f63c002a-39ce-490f-9a7b-
  4f6baa8147b6@infradead.org/) · [Documentation
  reviewers](/home/sasha/linux-cve/MAINTAINERS:7793) · [Networking
  maintainers](/home/sasha/linux-cve/MAINTAINERS:19014)
- **4.3 Record:** The commit link leads to the patch submission. The
  thread contains no separate incident report, reporter count, or
  observed runtime failure.
- **4.4 Record:** This was a standalone submission. The same author
  posted the `mctp_sk_key` correction under a separate message ID.
  [Sibling submission](https://lore.kernel.org/netdev/20260905095150.421
  80-1-kmehltretter@gmail.com/)
- **4.5 Record:** Stable-list searches by exact subject and by MCTP plus
  the erroneous spelling returned no matches. Discussion under unrelated
  wording remains unverified.

### Phase 5 — Code semantics

- **5.1 Record:** The diff modifies no function.
- **5.2 Record:** Caller analysis is inapplicable to the changed prose.
- **5.3 Record:** There are no changed callees. The implementation
  confirms the wording independently. `mctp_add_dev()` accepts `struct
  net_device *dev` and assigns it to `mdev->dev`. [Function and
  assignment](/home/sasha/linux-cve/net/mctp/device.c:333)
- **5.4 Record:** There is no syscall, interrupt, or device-operation
  trigger. The networking documentation index includes the affected
  guide. [Documentation index](/home/sasha/linux-
  cve/Documentation/networking/index.rst:73)
- **5.5 Record:** A scoped search found the erroneous spelling only in
  the guide among the MCTP core, MCTP device header, and main netdevice
  header examined. The MCTP registration declarations use `struct
  net_device`. [Registration declarations](/home/sasha/linux-
  cve/include/net/mctpdevice.h:47)

### Phase 6 — Local applicability

- **6.1 Record:** `git describe HEAD` returned `v7.3.6` at
  `1a0388846138`. The committed guide and working copy both contain the
  erroneous line.
- **6.2 Record:** The candidate’s actual diff passed `git apply --check`
  against the working tree and `git apply --check --index`. No backport
  adjustment is needed.
- **6.3 Record:** The local file history, content, and comparison with
  the candidate’s parent confirm that no equivalent correction is
  present.

### Phase 7 — Subsystem

- **7.1 Record:** **PERIPHERAL** for this change. Its scope is the MCTP
  networking guide.
- **7.2 Record:** MCTP itself is active. The local 20-commit subsystem
  history includes 2026 changes to reassembly, device initialization,
  and routing. The affected documentation line still dates to the
  original overview.

### Phase 8 — Impact and risk

- **8.1 Record:** The affected population is readers using the MCTP
  guide to identify the kernel interface type.
- **8.2 Record:** The error is visible whenever someone reads that
  paragraph. Privileges, configuration, hardware, and timing play no
  role. Actual readership is unverified.
- **8.3 Record:** **LOW** severity. The guide gives readers an incorrect
  source identifier. The patch changes no kernel execution path.
- **8.4 Record:** The benefit is modest and concrete. A reader can use
  the documented name to locate the declaration. Regression risk is very
  low given the single literal replacement and successful rendering
  check.

### Phase 9 — Decision

- **9.1 Record:** Evidence for backporting includes the demonstrably
  wrong local identifier, agreement between the correction and the
  implementation, independent documentation review, clean application,
  and verified rendering. The limiting factor is low severity. The
  number of readers affected and any stable discussion under different
  wording are unknown.
- **9.2 Record:** The six requested criteria evaluate as follows.

| Criterion | Result | Evidence |
|---|---|---|
| Obviously correct and tested | PASS | Local declaration, MCTP use, and
focused rendering check agree. |
| Fixes a real user-facing bug | PASS | The published guide gives the
wrong identifier for the type it describes. |
| Fixes an important runtime issue | FAIL | The consequence is confined
to documentation. |
| Small and contained | PASS | One character in one line of one file. |
| No new feature or API | PASS | Only an existing type’s spelling
changes. |
| Applies to this tree | PASS | Both patch application checks succeeded.
|

- **9.3 Record:** The requested documentation-fix exception applies. The
  local stable rules exclude trivial spelling changes *without user
  benefit*. Here the underscore determines whether the documented
  identifier matches the source declaration. [Local stable
  rules](/home/sasha/linux-cve/Documentation/process/stable-kernel-
  rules.rst:30)
- **9.4 Record:** The exact identifier is worth correcting in v7.3.6.
  The patch delivers that benefit directly and requires no dependency or
  adaptation.

### Verification

| Phase | Actions and results |
|---|---|
| 1 | Located the exact subject in path-limited `origin/master` history.
Read the commit body, author, committer, and all trailers with `git
show`. |
| 2 | Inspected `git show --numstat --patch`, the type definition, and
the MCTP member declaration. Compared the old and new guide text and
parsed both affected paragraphs with Docutils. All assertions passed. |
| 3 | Ran line-limited `git blame`, inspected the introducing commit,
and checked ancestry against v5.14, v5.15-rc1, v5.15, and `HEAD`.
Examined path-limited file and author histories, the sibling diff, and
`MAINTAINERS`. |
| 4 | Ran `b4 dig` in default, revision, recipient, and mbox modes. Read
all three messages. Direct web access failed, but b4 retrieved the
thread. After correcting a b4 library initialization error, archive
queries found the separate sibling submission. Stable-list queries
returned the archive’s no-match response. |
| 5 | Read the hunk, searched the relevant headers and MCTP
implementation, checked the pointer assignment, and located the guide in
the networking index. |
| 6 | Checked `git describe`, the Makefile version, HEAD, the file blob,
and local history. Compared the guide with the candidate’s parent and
ran both dry-run application checks. The guide’s final `git status
--short` was clean. |
| 7 | Read the MCTP maintainer entry and the latest 20 local commits
under `net/mctp/`. |
| 8 | Checked the scope of the entire diff and the rendered paragraph
against the local declaration. These establish the reader-facing error
and its limited severity. No reader count was available. |
| 9 | Compared the verified scope, application, and rendering results
with the six requested criteria and the checkout’s stable rules. A full
documentation build was not run. |

**YES**

 Documentation/networking/mctp.rst | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/Documentation/networking/mctp.rst b/Documentation/networking/mctp.rst
index c628cb5406d2d..3bff00c11702e 100644
--- a/Documentation/networking/mctp.rst
+++ b/Documentation/networking/mctp.rst
@@ -19,7 +19,7 @@ networks.
 
 An interface (or "link") is an instance of an MCTP physical transport binding
 (as defined by DSP0236, section 3.2.47), likely connected to a specific hardware
-device. This is represented as a ``struct netdevice``.
+device. This is represented as a ``struct net_device``.
 
 A network defines a unique address space for MCTP endpoints by endpoint-ID
 (described by DSP0236, section 3.2.31). A network has a user-visible identifier
-- 
2.53.0

