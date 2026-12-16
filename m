Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797441932;
	b=lsKgWh7d5+QjmfMK/BSQOR9qs4kv5ShpsOr2O77ZNSdxhPVqN1Jwq0q5Zw/hWLtxo/Ia
	 xXl95jcm1udeZ27T1u2SlbEu0hpzmLshgoRmyHIXMf45x/9qjiOqV1MlsQAJcFNhRIX6e
	 Vw3P/u5G1xI/86E6JkjtXfJxSVsEIyJsur7mFeMAO56dpN2MsVrAS6MToZTr49Glu7O6B
	 bwKwQdeS0uy+uhQZcvUT9A3ezJpxcUgUgbOoIeLXFxpXk3MKmAN4xudNTplPlrMz3LOju
	 8K1hKVS694shAUvT+ZIRQ9Tt4jqjzgVKhY84WgS5y1wx/RqjayhLRYHYoTRVDByxJSg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797441932;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Vwbzi3rnrT78gEBDz9EqEX2UJq/y7TR74BWxUrFMTkk=;
	b=xzPNLDZeN/0hOopcbLyt/b4SYIRiduDcp9lRsezqpcw+jCJHE9aC8E0G4OkMcb1reTqT
	 ocj1O2FIgLZQuEwIHOMnLiUQJlbPKWoWrN7xs8vaeYb6odcslEN1O4XyALwRWfJSRIbJ0
	 67PYhvvmZgLMwonkhMG6ekTU1ZlTHtilJH2jRGcSC9kBGZJejH0976FSRgnL7NBwVLYym
	 TO8fWrQiVBT0AlQYRA+iWGhxIwqjjwB/XRv0oze0mqiP1OjlzEEX4U/qv5URXK1No7LMW
	 ZdUlve/KTlRFnLaA7gWVZk1wlNzbR0jvDKCse101C4TFzUn6GPGGzqaiQiKJSOhdbxQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=vVcu44p+;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4F7A1606A31D;
	Wed, 16 Dec 2026 17:25:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=vVcu44p+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A21761F00936;
	Wed, 16 Dec 2026 17:25:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797441932;
	bh=Vwbzi3rnrT78gEBDz9EqEX2UJq/y7TR74BWxUrFMTkk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=vVcu44p+BuUe8Wdr5dN7EqtrRBacfvgmUhCITYF+dQXZWdb/wdE/osRGSn2isCR87
	 pZl+vWCnx/9KmrIv8j0IiqVciwe9GA9lYbk/pQU+dI9iDWFhOTTlQSajpAbIGWhHBE
	 ihQmn14UEqphBtwv/bZj24QZ+ft87oendZw3wsLo=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Sashiko <sashiko-bot@kernel.org>,
	"Masami Hiramatsu (Google)" <mhiramat@kernel.org>,
	"Peter Zijlstra (Intel)" <peterz@infradead.org>,
	Oleg Nesterov <oleg@redhat.com>
Subject: [PATCH 6.12 601/747] uprobes: Add missing read memory barrier in prepare_uprobe()
Date: Wed, 16 Dec 2026 15:51:11 +0100
Message-ID: <20261216145321.821174210@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145305.510565757@linuxfoundation.org>
References: <20261216145305.510565757@linuxfoundation.org>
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

6.12-stable review patch.  If anyone has any objections, please let me know.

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
@@ -910,7 +910,11 @@ static int prepare_uprobe(struct uprobe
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
@@ -930,7 +934,11 @@ static int prepare_uprobe(struct uprobe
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
@@ -2318,18 +2326,14 @@ static void handle_swbp(struct pt_regs *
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


