Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796389415;
	b=WHGjNuuCvyiL44uzuJ0MuuyVo6TIR0TTvOzPyVMQJMudBfFuoMl5gte6e1BGz0SEF+fW
	 U/t51dj+P0S9YsmGiwEoGGo5/ctloU9BQ0KESdI6eIHpW0Glaqge/lQTbp0h9Gg8qP9f3
	 3A71wltv9mXWvMtglO9WvgeIm61xT2+9+h3oKhXujSTB9+bczK4E9IjDvxF9y9SaPbaQy
	 fph95Pnz0hYw9rqBn7575bOfMJ+eRBpkehy/WL7YhRWedayeF98Am1JOf3xliJGrJyX7i
	 wlAF8cuAi3qvYASvcj28ZC1YUF2g7Y7mJ6AFbvnqAAE3U6tr7+2ST6o9HqdikVpniiA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796389415;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Vkwfs8iSNLjB030Th9pObwWKpPwrEtyNJwNoRNIL708=;
	b=ZQ1ITzwvDhG69kDySHndOa4SPoHZEDnjnHi0eh0b7mmIOIuNI7ISQbDzpATicN6W1cYn
	 21THXay7cW/NheTZdemCigpMPZTvy67u0b9kab2PddwuikDVFxwzcFcGKoiE1Fq7Tzuim
	 UoSpDW2rFCCg7sN3lCLoFATlroNAEnLxBLmT2/FyPGe4alCXuQ9PP12+JO7bY8gJvaYcM
	 dwTmV4qR0NBw/u0CB4s2uQigENaWXvpojqkVzZpYk+0OIJHeW6M5DC3X4BmQE1L2lYC7i
	 6xF+jzeqjtLqRATGUJXusVWAnR82sN+7Frw6HqapMFwJcbgaamaqEC4uYyLRY5XgG5Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=KOFOtL9a;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 871E4606A32C;
	Fri,  4 Dec 2026 13:03:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=KOFOtL9a
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 966D61F000C2;
	Fri,  4 Dec 2026 13:03:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796389415;
	bh=Vkwfs8iSNLjB030Th9pObwWKpPwrEtyNJwNoRNIL708=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=KOFOtL9ab8/WIMa7793WVzyxKJvSSfe+2J1Z88jt+inoOYXIyAAEhHktBpqyUMPCC
	 uegFQF0Cq88XMOiPmBE1hhSthjfUKo4VgNxrQtafGIndEK7PcYpC0ImCjd603xPk0f
	 H07kU12jVCxFpV6v15I7btXaJKgY6BXmj4CWDo4A=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Karl Mehltretter <kmehltretter@gmail.com>,
	Helge Deller <deller@gmx.de>
Subject: [PATCH 6.1 0984/1059] parisc: irq: Trace hardirq state in do_cpu_irq_mask()
Date: Fri,  4 Dec 2026 19:08:35 +0900
Message-ID: <20261204100709.492837353@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100643.980430235@linuxfoundation.org>
References: <20261204100643.980430235@linuxfoundation.org>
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

6.1-stable review patch.  If anyone has any objections, please let me know.

------------------

From: Karl Mehltretter <kmehltretter@gmail.com>

commit a739c9192173c0437ed3c76f87f5a39532ef9fe1 upstream.

intr_extint calls do_cpu_irq_mask() with PSW[I] already clear. Since
commit 044d0d6de9f5 ("lockdep: Only trace IRQ edges"), its
local_irq_disable() then skips trace_hardirqs_off(), and lockdep
assertions fail in the timer tick:

  WARNING: kernel/rcu/tree.c:2739 at rcu_sched_clock_irq+0x618/0x1f84

The return to a context with PSW[I] set has not been annotated since
TRACE_IRQFLAGS_SUPPORT was enabled. Annotate both transitions.

Fixes: 366dd4ea9d5f ("parisc: Fix ftrace function tracer")
Signed-off-by: Karl Mehltretter <kmehltretter@gmail.com>
Cc: stable@vger.kernel.org # v5.9+
Signed-off-by: Helge Deller <deller@gmx.de>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 arch/parisc/kernel/irq.c |    4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

--- a/arch/parisc/kernel/irq.c
+++ b/arch/parisc/kernel/irq.c
@@ -500,7 +500,7 @@ void do_cpu_irq_mask(struct pt_regs *reg
 #endif
 
 	old_regs = set_irq_regs(regs);
-	local_irq_disable();
+	trace_hardirqs_off();
 	irq_enter_rcu();
 
 	eirr_val = mfctl(23) & cpu_eiem & per_cpu(local_ack_eiem, cpu);
@@ -538,6 +538,8 @@ void do_cpu_irq_mask(struct pt_regs *reg
  out:
 	irq_exit_rcu();
 	set_irq_regs(old_regs);
+	if (!irqs_disabled_flags(regs->gr[0]))
+		trace_hardirqs_on();
 	return;
 
  set_out:


