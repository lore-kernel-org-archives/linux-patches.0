Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797439744;
	b=32DAe6Iw46fthq5aSGDoVG7sgkRBVqSgQIPnw29oMqTj6semvXFGIpJ928SBB10zB6OZ
	 oufdY8GOGYXOCgPsCJlbw8gc1YBryWB4RWNIGgF/cwmTOoV6CGgKr18vOYbNlSNrtWUnc
	 vw7rQSaVFPqWI0I14qNRplZd+7y5m9CjXCDCp1tO1eda8OCq/TsPfByHUA0n09vvYyK2q
	 x1/AN8U5Unhi4/BrpUrlz3NFt5p7XnKX363VRJif8AAD/qbAkFNbo4nCHAhQtxkgFcxVy
	 3IizW9XZz9p4njNdnte38hwmtkcFXqzxHEZfOR2AbeeoqR3BQ7NA1pw1l/OIsA8M2dg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797439744;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=7SD+7wRPQQGOKMg5a7R/z+kHds3O2QkbotQs5cDVk1Y=;
	b=IUQHgyX3zqQ5MN+idM6iuQ1bLdH/tuExpSOiULV0BpicJ6JVBYw0QnpX4T5XRB+UxOAU
	 9rkd4go2p0vZNiFv5w3aVqXQriVLJO/nKuApbBylSkXFqJWfPsGjZlwPwN6BgtocLBHTZ
	 amt6qY1cgyS30Nb9rJeZXe2Eh2lEKVxsBAMI7C3gDcwShb+9WfpqwgV3xr/dBpGN5rrOM
	 KO2DT6gIwKw+QDJQuazmIZd83SFRcvmSCe0M3Q4AnSRPVIxVSBFtFq11yOCp0sttczaJk
	 zc6rpndKXWN5stTs5tarmRY+YpLYSOIq9vMlTLhsFzrUXrswtIoPcq0WsXiqc2UavbQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=oLooXZ72;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 91043606A31D;
	Wed, 16 Dec 2026 16:49:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=oLooXZ72
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E4BD31F00936;
	Wed, 16 Dec 2026 16:49:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797439744;
	bh=7SD+7wRPQQGOKMg5a7R/z+kHds3O2QkbotQs5cDVk1Y=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=oLooXZ72JqVpWpDqyy8xjMEyyhtflfbbqRC+VvDmdyH0rL2WbgiWHliKM8baJ83s+
	 3oMwzBUSBmTv5siGEOkPcxJvjXZRzqwYYwxVwIQsvntvVgrywAJ13o2Tp9w1AMxtYL
	 ilnitXoo+1PIFKI0JKDUAobDEu3wNk7nbSWsNHJc=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Matt Turner <mattst88@gmail.com>,
	Helge Deller <deller@gmx.de>
Subject: [PATCH 6.18 807/986] parisc: Use inc_irq_stat() for the FP assist and unaligned counters
Date: Wed, 16 Dec 2026 15:51:06 +0100
Message-ID: <20261216145348.265780753@linuxfoundation.org>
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

From: Matt Turner <mattst88@gmail.com>

commit 6a923ca66ddd55f09b8005cd6968a715f0501015 upstream.

handle_interruption() enables interrupts when the trapping context had
them enabled, so the FP assist trap (code 14) and the unaligned access
handler can run preemptible. Both bump a per-CPU counter with
__inc_irq_stat(), which is only safe with preemption disabled. A task
can migrate in the middle of the read-modify-write and lose an update
to another CPU's count, and with CONFIG_DEBUG_PREEMPT it warns:

  BUG: using __this_cpu_add() in preemptible [00000000] code: systemd-timesyn/1338
  caller is __this_cpu_preempt_check+0x38/0x4c
  ...
  Backtrace:
   show_stack+0x68/0x80
   dump_stack_lvl+0x1a8/0x260
   dump_stack+0x34/0x48
   check_preemption_disabled+0x18c/0x194
   __this_cpu_preempt_check+0x38/0x4c
   handle_interruption+0x674/0x106c

(The rest of the trace is garbage from the unwinder bug fixed by
"parisc: unwind: Stop at interruptions from user space".)

Use inc_irq_stat() instead.

Fixes: d0c3be806a3f ("parisc: show number of FPE and unaligned access handler calls in /proc/interrupts")
Cc: stable@vger.kernel.org
Signed-off-by: Matt Turner <mattst88@gmail.com>
Signed-off-by: Helge Deller <deller@gmx.de>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 arch/parisc/kernel/traps.c     |    2 +-
 arch/parisc/kernel/unaligned.c |    2 +-
 2 files changed, 2 insertions(+), 2 deletions(-)

--- a/arch/parisc/kernel/traps.c
+++ b/arch/parisc/kernel/traps.c
@@ -633,7 +633,7 @@ void notrace handle_interruption(int cod
 	case 14:
 		/* Assist Exception Trap, i.e. floating point exception. */
 		die_if_kernel("Floating point exception", regs, 0); /* quiet */
-		__inc_irq_stat(irq_fpassist_count);
+		inc_irq_stat(irq_fpassist_count);
 		perf_sw_event(PERF_COUNT_SW_EMULATION_FAULTS, 1, regs, 0);
 		handle_fpe(regs);
 		return;
--- a/arch/parisc/kernel/unaligned.c
+++ b/arch/parisc/kernel/unaligned.c
@@ -378,7 +378,7 @@ void handle_unaligned(struct pt_regs *re
 	int modify = 0;
 	int ret = ERR_NOTHANDLED;
 
-	__inc_irq_stat(irq_unaligned_count);
+	inc_irq_stat(irq_unaligned_count);
 	perf_sw_event(PERF_COUNT_SW_ALIGNMENT_FAULTS, 1, regs, regs->ior);
 
 	/* log a message with pacing */


