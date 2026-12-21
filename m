Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797873814;
	b=w7ss71/TnI4eU0Kv1Sn4NqwcrLcKapVveu02hd8FPF1YCFHXlllvYG68gVNGhnhncaks
	 E9mNZhX2e9BZLo122fuB3JPEcBE12yTgmxaiRTJZ/gqZUa5q43z3Ub2ZAHwcxp2+mJzcq
	 ak7TdSGg0xGVY7H2lOfPwL5YnuJ2kVpvRybilMZUlH/vwOXL8PHkcujCe4Xe8CezNPnhZ
	 fqyN4um9ShOXxPss2PSlufECYS025nIr8agN12e4DojHNH4rXllTa9pfHFvX3IMzcXwjM
	 CEYvb3agJbX5zYbUtgdyPLxEO7Y7UeCL90SegrkhZ+lHucBpV2kfDbrQ388TFQ3VjVw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797873814;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Transfer-Encoding;
	bh=DVlaVmz4JyNkxbPlkr8f3t80/+u3l4xfj4q8vop4sR4=;
	b=ssfN2mcFwxgJl/3pu6hahsiIa4pa3n58mWJJEJqGRV+r3xWG7m9oJoJzXPQDPfZqPIlo
	 piyVaYK/i6N+MKBTBELnP+443cVS8zaSE9pSQEpKy/zjnwxIKqV/8H0H0zSEAbIhPIktH
	 HI2An00GJJ3lHJQFR6QIqnEhanhk/95ZOY9RGF9vsxg46jPBRQ7kwz1+7dQ4OCsRiAPWX
	 a5S/cnqZuSynF8tR22eyNu5KmbRT8uSSaHwMcODEGNSdi5tn2h+m63Vkjsgtnr73gkq9w
	 MBs+d3H+se9P2OAX/uO7uPyn2lH79L1HkxMwqAco2Mls8vM9bJedybJqSUQgdWzIlPQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=i2nt5qV5;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9A20060BAC3F;
	Mon, 21 Dec 2026 17:23:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=i2nt5qV5
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AB6711F000DC;
	Mon, 21 Dec 2026 17:23:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797873814;
	bh=DVlaVmz4JyNkxbPlkr8f3t80/+u3l4xfj4q8vop4sR4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=i2nt5qV5TGOdBGNl6pZJMY4EoOaJnirXQH07J6msZybvFmmfJQ2vkM388gy6IQgoa
	 iJ6IIoONqe1VTXl2ZxxG8HTRYVF34NcMunrT1C8XXxAQ/vGfm7ZorcjPPFjjVnYICE
	 aN5PjjSgUOExoQPBf6Q39jMWBSx8K3CNQodv/DqwS2awoLzOg1wE3tDD0B3iEKvAs6
	 IwAzCeLfX/fmmSL/2mzeDVZuaqKGG0hW5k8J0woyWh7tMBHkL4tcevDbPU3VEnFPAB
	 gDkP2i/MNy0nODqf1BICRoN7bXKzym8yvz7Ob/E7YAfOj1rOa0CVJEaeBShMiws8qr
	 9DZhYeTUihPOQ==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Namjae Jeon <linkinjeon@kernel.org>,
	Sasha Levin <sashal@kernel.org>,
	corbet@lwn.net,
	linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.1] ksmbd: doc: update SMB3 multichannel support status
Date: Mon, 21 Dec 2026 11:54:11 -0500
Message-ID: <20261221171316.1184659-336-sashal@kernel.org>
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
Content-Transfer-Encoding: 8bit

From: Namjae Jeon <linkinjeon@kernel.org>

[ Upstream commit 6d24754c9154a6ad82996c4af23c04394d4a2bea ]

SMB3 request replay support is now available. Update the ksmbd
documentation to reflect that SMB3 multichannel is supported.

Signed-off-by: Namjae Jeon <linkinjeon@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

## Should "ksmbd: doc: update SMB3 multichannel support status" go to
7.3.6?

Yes. It is a one-line documentation correction, and the replay feature
it documents is already in this tree, so the new text is accurate here.

**Phase 1: commit message**
- Record: subsystem is `ksmbd: doc:`; the verb is "update"; the intent
  is to mark SMB3 multichannel as fully supported.
- Record: the only tag is the author's Signed-off-by (Namjae Jeon, the
  ksmbd maintainer). There is no Fixes:, Reported-by: or Link:.
- Record: the body says SMB3 request replay is now available, so the
  "Partially Supported... planned to implement replay/retry" entry is
  out of date. There is no runtime symptom; the problem is that the
  documentation is wrong.
- Record: this is not a hidden code fix. It corrects documentation that
  is out of date.

**Phase 2: the diff**
- Record: one file, `Documentation/filesystems/smb/ksmbd.rst`, +1/-2. It
  replaces two lines of the feature-status table with "SMB3 Multi-
  channel  Supported."
- Record: the category is a documentation correction. It cannot affect
  the built kernel, so there is no regression risk.

**Phase 3: git history**
- Record: the stale text came in with fdfd6dde43286 ("ksmbd: update
  feature status in documentation"), and that line was never changed
  after.
- Record: the feature the doc describes, "ksmbd: add SMB3 request replay
  support" (bb8bf7eb13b51), came in with three related commits:
  fd8c97d7c1cce (command sequence window), 5ce5227cd60b7 (replayed lock
  sequences) and 5213c36863129 (AppInstanceVersion takeover). All four
  came through the `ksmbd-for-7.3-rc1` merge (61a09cfc12147). They are
  in v7.3 and in HEAD, but not in v7.2.
- Record: no prerequisites. The doc file's last change in this tree is
  23aa1873ce0a3, and the patch context matches it exactly.
- Record: the author is the ksmbd maintainer.

**Phase 4: mailing list**
- Record: `b4 dig` found the submission as patch 1 of 2:
  https://patch.msgid.link/20260824114405.8108-1-linkinjeon@kernel.org.
  Patch 2 was presumably the RDMA doc update (9d390dca544f0 in
  mainline). That is an independent change and not a dependency. I did
  not read the replies in the thread.

**Phase 5: code impact**
- Record: no functions are touched, so there are no callers to trace.
  The replay code the doc refers to is present in this tree:
  `smb3_hdr_replay()`, `SMB2_FLAGS_REPLAY_OPERATION` handling,
  `smb2_check_durable_replay()`, and the replay window check in
  `smb2misc.c`.

**Phase 6: this tree**
- Record: `git describe` gives v7.3.6. The tree carries both the stale
  doc line and the replay support, so the doc currently contradicts the
  code. `git apply --check` passes cleanly.
- Record: there is no competing doc fix already in the tree.

**Phase 7: subsystem**
- Record: this is the ksmbd documentation, a peripheral area. ksmbd
  itself is very active, with heavy fix traffic in 7.3.y.

**Phase 8: impact and risk**
- Record: the benefit is low but real. Admins reading the in-tree docs
  for 7.3.y are told multichannel replay is missing when it is in fact
  implemented. The risk is zero because no code is touched.

**Phase 9: synthesis**
- For backporting: it is an accurate documentation correction for this
  exact tree, because replay support is in v7.3. It is a one-line change
  from the maintainer, applies cleanly, and carries no risk.
- Against backporting: the value is low, since nothing at runtime
  changes.
- Stable rules checklist:
  1. Obviously correct: PASS. The doc now matches code that is in v7.3.
  2. Real bug: PASS, as a documentation error.
  3. Important issue: FAIL. It is a documentation correction only.
  4. Small: PASS, one line.
  5. No new features or APIs: PASS.
  6. Applies to this tree: PASS.
- Exception category: documentation fix. This is the only reason it
  qualifies.

**Verification**
- [Phase 3] `git merge-base --is-ancestor` shows bb8bf7eb13b51,
  fd8c97d7c1cce, 5ce5227cd60b7 and 5213c36863129 are all in HEAD. The
  merge 61a09cfc12147 is in v7.3, and bb8bf7eb13b51 is not in v7.2.
- [Phase 3] `git log` on the doc file in HEAD: the last change is
  23aa1873ce0a3, and the stale multichannel line is present (checked
  with `sed`).
- [Phase 4] `b4 dig -c 6d24754c9154a`: found patch 1/2 at the msgid
  above.
- [Phase 5] `grep` in `fs/smb/server`: the replay handling is present in
  `smb2pdu.c`, `smb2misc.c` and `oplock.c`.
- [Phase 6] `git describe HEAD` gives v7.3.6, and `git apply --check`
  succeeds.
- UNVERIFIED: whether reviewers made any comments in the lore thread.
  Since this is a doc-only change, that does not affect the decision.

**YES**

 Documentation/filesystems/smb/ksmbd.rst | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/Documentation/filesystems/smb/ksmbd.rst b/Documentation/filesystems/smb/ksmbd.rst
index 672c5d3892ff9..050af25d5339b 100644
--- a/Documentation/filesystems/smb/ksmbd.rst
+++ b/Documentation/filesystems/smb/ksmbd.rst
@@ -82,8 +82,7 @@ Signing Update                 Supported.
 Pre-authentication integrity   Supported.
 SMB3 encryption(CCM, GCM)      Supported. (CCM/GCM128 and CCM/GCM256 supported)
 SMB direct(RDMA)               Supported.
-SMB3 Multi-channel             Partially Supported. Planned to implement
-                               replay/retry mechanisms for future.
+SMB3 Multi-channel             Supported.
 Receive Side Scaling mode      Supported.
 SMB3.1.1 POSIX extension       Supported.
 ACLs                           Partially Supported. only DACLs available, SACLs
-- 
2.53.0

