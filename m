Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797435754;
	b=FLbCRIf0RgcOJRbd7Skg2DuMcTbE/MNVhDM49DW0qSH1vDE6C+06u1znNXQUYCatAqrd
	 5xoM/HqGb9hBTeh9gMWaD8LncASQm+8NbfyL4tlnppEkuGbVXkN0/zH7D9W9NJmz3TW0x
	 SO3zn31VnkCAq9zpjirLavXMPsvrYuu/cymD0qSsB/SaEcj1rkkgP+X5H9J3KvxUSzHh+
	 J6TeGck4MuxYcgqfKIytpxRcfrLXVVc0XU8iawo0t4Mu6nNx/QWOZv7+5RS2gfD1EyJOV
	 s9RI2BDOuYfeGGYHvweOsW27T3lhKRW0RSYjiP1MlzjKwMsZyyOsn4XlbMn+JjZBSSg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797435754;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=bE7oGe8t4FNv+aB2IXrjWXY0M3wY44nvEurTIHeVCmc=;
	b=GgknWpOzGjoQT3ODaDV21ExwNsXgli8XmQlc6aVj2NCXkF2PuCA/r++KsBs4NOUNqLQu
	 vvBTzIvnkGhAgatp4TYWkTcX5h8jDpKiIe0mhtjcXocd0eJtR17YoWtI2MJswNg/4Hg+7
	 vkC5oVDO8oBYDtdrt7aGHwmLZSR6GPURsgPsdcmnRREO7eynw2kaxm9862t4orjq7Erqd
	 eObyxOpIc9CwGP5Y0QSJM3vDTBb2dExVhbrBgUxwoUrFWDEiibLultHWhlHtrVkG6mdPx
	 p89BGtMYlItjaQVao6FO6G9EFs6vzvkn7uUe5OvAECYGnUQbboRkLzhc24ndntG/Ufg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=ejZ9E2Of;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 576A8606A321;
	Wed, 16 Dec 2026 15:42:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=ejZ9E2Of
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AACF21F01562;
	Wed, 16 Dec 2026 15:42:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797435754;
	bh=bE7oGe8t4FNv+aB2IXrjWXY0M3wY44nvEurTIHeVCmc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=ejZ9E2OfQYh0E83lvYwJ7GRsP6NY5xYs0WEX1NTBwFvu6MY9tmgJF6M4URm2h0G+y
	 yidTfKam3Jn3UXWjAhgwcRjleofGsWUG+t+8NCMsBCUpzV5f8KMM9HdSimI/pS2t+P
	 Bj+ol37N53k1ZOwPVROEF18knbon59Y2mit4Nlxw=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Sashiko <sashiko-bot@kernel.org>,
	"Masami Hiramatsu (Google)" <mhiramat@kernel.org>,
	"Peter Zijlstra (Intel)" <peterz@infradead.org>,
	Oleg Nesterov <oleg@redhat.com>
Subject: [PATCH 7.3 0811/1124] uprobes: Add missing read memory barrier in prepare_uprobe()
Date: Wed, 16 Dec 2026 15:49:12 +0100
Message-ID: <20261216145403.146265601@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145342.712504757@linuxfoundation.org>
References: <20261216145342.712504757@linuxfoundation.org>
User-Agent: quilt/0.69
X-stable: review
X-Patchwork-Hint: ignore
X-Mailing-List: patches@lists.linux.dev
List-Id: <patches.lists.linux.dev>
List-Post: <mailto:patches@lists.linux.dev>
List-Help: <mailto:patches+help@lists.linux.dev>
List-Subscribe: <mailto:patches+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:patches+unsubscribe@lists.linux.dev>
List-Owner: <mailto:patches+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

7.3-stable review patch.  If anyone has any objections, please let me know.

------------------

From: Masami Hiramatsu (Google) <mhiramat@kernel.org>

commit 5dacbe2d94faa2bf32c2b577f8536873ad1ea6da upstream.

prepare_uprobe() uses double-checked locking around UPROBE_COPY_INSN to
serialize concurrent callers (for example, register_for_each_vma() and
uprobe_mmap()). The writer populates uprobe->arch, issues a memory
barrier, and sets UPROBE_COPY_INSN in uprobe->flags.

However, the lockless fast path at the start of prepare_uprobe() tests
UPROBE_COPY_INSN and returns 0 without a paired read/acquire memory
barrier. On weakly-ordered architectures, a concurrent caller taking the
fast path can observe UPROBE_COPY_INSN set while subsequently reading
stale or uninitialized fields from uprobe->arch (for instance,
auprobe->bpinsn in ARM's set_swbp()).

Use test_bit_acquire(UPROBE_COPY_INSN, &uprobe->flags) on the fast path
of prepare_uprobe() and switch the writer side from smp_wmb() to
smp_mb__before_atomic() before set_bit(UPROBE_COPY_INSN, &uprobe->flags)
to form a standard release/acquire pair. Also convert handle_swbp() from
test_bit() + smp_rmb() to test_bit_acquire() for consistency.

Closes: https://sashiko.dev/#/bug/linux-68084e34-bdf9-4e4a-8740-e4208f044e15
Fixes: 4710f05fd146 ("uprobes: Fix prepare_uprobe() race with itself")
Reported-by: Sashiko <sashiko-bot@kernel.org>
Signed-off-by: Masami Hiramatsu (Google) <mhiramat@kernel.org>
Signed-off-by: Peter Zijlstra (Intel) <peterz@infradead.org>
Acked-by: Oleg Nesterov <oleg@redhat.com>
Cc: stable@vger.kernel.org
Link: https://patch.msgid.link/179636411309.1272823.9341041910865477849.stgit@mhiramat.c.googlers.com
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 kernel/events/uprobes.c |   24 ++++++++++++++----------
 1 file changed, 14 insertions(+), 10 deletions(-)

--- a/kernel/events/uprobes.c
+++ b/kernel/events/uprobes.c
@@ -1101,7 +1101,11 @@ static int prepare_uprobe(struct uprobe
 {
 	int ret = 0;
 
-	if (test_bit(UPROBE_COPY_INSN, &uprobe->flags))
+	/*
+	 * Pairs with smp_mb__before_atomic() + set_bit(UPROBE_COPY_INSN, ...)
+	 * below so stores to &uprobe->arch are visible to callers.
+	 */
+	if (test_bit_acquire(UPROBE_COPY_INSN, &uprobe->flags))
 		return ret;
 
 	/* TODO: move this into _register, until then we abuse this sem. */
@@ -1121,7 +1125,11 @@ static int prepare_uprobe(struct uprobe
 	if (ret)
 		goto out;
 
-	smp_wmb(); /* pairs with the smp_rmb() in handle_swbp() */
+	/*
+	 * Pairs with test_bit_acquire(UPROBE_COPY_INSN, ...) in
+	 * prepare_uprobe() and handle_swbp().
+	 */
+	smp_mb__before_atomic();
 	set_bit(UPROBE_COPY_INSN, &uprobe->flags);
 
  out:
@@ -2770,18 +2778,14 @@ static void handle_swbp(struct pt_regs *
 	 * TODO: move copy_insn/etc into _register and remove this hack.
 	 * After we hit the bp, _unregister + _register can install the
 	 * new and not-yet-analyzed uprobe at the same address, restart.
-	 */
-	if (unlikely(!test_bit(UPROBE_COPY_INSN, &uprobe->flags)))
-		goto out;
-
-	/*
-	 * Pairs with the smp_wmb() in prepare_uprobe().
 	 *
-	 * Guarantees that if we see the UPROBE_COPY_INSN bit set, then
+	 * Pairs with smp_mb__before_atomic() + set_bit(UPROBE_COPY_INSN, ...)
+	 * in prepare_uprobe(). Guarantees that if we see UPROBE_COPY_INSN set,
 	 * we must also see the stores to &uprobe->arch performed by the
 	 * prepare_uprobe() call.
 	 */
-	smp_rmb();
+	if (unlikely(!test_bit_acquire(UPROBE_COPY_INSN, &uprobe->flags)))
+		goto out;
 
 	/* Tracing handlers use ->utask to communicate with fetch methods */
 	if (!get_utask())


