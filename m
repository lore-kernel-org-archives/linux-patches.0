Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797439506;
	b=JaiGmbB72owWjfmdVmOIQm2iRPsBK4TcXlTRy2/Kl0DZp13gG/qLl2FJzOnjElPAUxme
	 0E2OpL/nbD5RxLQqqRM8iOOLeoonV4JbTaP46W+iS+M84/119V3gO16aTeug/ftoR2dCB
	 Ae6JIqeZQA3Gk6+ZN2lQavMs15AAEcqjsJgj01D5py16ZxFEf5sy6YmBEWQEKivnjUCnr
	 XSqRP8e4Wc8/IwUk/r7+3/5TPd1oUC7Sq6wTCrZyOhMiDh4DcEBhya+tMfmHysuJdseT+
	 TXQ/b2I5OpVjIpv2wr3KaNRsjgd7gvfEkWHqiTn343pFMXnt48dNIo5qfW1oDxS13Jg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797439506;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=U2n/ZDl9E5q9KafQL4PTDucqDVgbSNtA+ROILxHoX2g=;
	b=1AZKWuIZtANpZ+ESZTztM6tV309LmcLc0+6uxNR7+2G8s2xIOULOVtXRTg7cON6xRkK2
	 xu2A6HO3zIPpiuTezaQXN8ZfPfU69vwV8Zh0fJffW4XG6OFQd0SxSb5FCoS2CPnfZi+mF
	 4mKk3jXmrIQrJY/Kjku3S/NwjAVzXyWzWQVpnaizX2FxZ9zdMM3sS0SIgRb659zHnQe6b
	 m+Vm7RdkL4dC6jNoi61L3xe9GlS6ZMt1pfxB9dAgzqrgtnVCckw1yHdKzRiXpNmtEUv0p
	 iBtSGDpBWV8ZiB28QjgC0aYT/bDtktPJXWiT4A5q4mR2N+czVhpdL+R/YO5cJPi4/tA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=LpFb6Fsx;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B2AED606A32D;
	Wed, 16 Dec 2026 16:45:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=LpFb6Fsx
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1138F1F00936;
	Wed, 16 Dec 2026 16:45:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797439506;
	bh=U2n/ZDl9E5q9KafQL4PTDucqDVgbSNtA+ROILxHoX2g=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=LpFb6FsxtZpFmBFC9HUNONl2faq47dqnvcadjrQTo2Nh8y3Rj0yvmro0LnbuOJTp3
	 WQAN9vtGB0Gw1bzoyKWwfbr40hBIPREoAce0onsK8dEeAOan7oJ9W+JRHL7PYOYeR7
	 cxHYK0BCFt4UtohDhnIbRZy55A5R7QDCaI6riRQk=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Sashiko <sashiko-bot@kernel.org>,
	"Masami Hiramatsu (Google)" <mhiramat@kernel.org>,
	"Peter Zijlstra (Intel)" <peterz@infradead.org>,
	Oleg Nesterov <oleg@redhat.com>
Subject: [PATCH 6.18 684/986] uprobes: Add missing read memory barrier in prepare_uprobe()
Date: Wed, 16 Dec 2026 15:49:03 +0100
Message-ID: <20261216145345.302839514@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145329.350441726@linuxfoundation.org>
References: <20261216145329.350441726@linuxfoundation.org>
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

6.18-stable review patch.  If anyone has any objections, please let me know.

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
@@ -1098,7 +1098,11 @@ static int prepare_uprobe(struct uprobe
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
@@ -1118,7 +1122,11 @@ static int prepare_uprobe(struct uprobe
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
@@ -2772,18 +2780,14 @@ static void handle_swbp(struct pt_regs *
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


