Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797868966;
	b=GVaib0uutpT34aKyL7bmw08kmmP+A39AaMPaBbICKZfSUwzOpbTgiZM02UcNZuvyvF2f
	 xnzE0ucR7LWbYuYsJ4entWIrlzzM4pY2lZRsCkL1qmLMMxIP82x1st/V8nsLXj60waqiF
	 NplQb5rzZt6Fy9tQiNFrFQ1B/+UJlDZRtfvOl7Oz/GkGuW+UdJFx81TXFBdXKbnSCHpxV
	 VympPMJLWAyy8DZqP9cuBwv+3yTQ7OQufYM4z06heXJqkf5B6gd3+pTE1/f1NXqm/yW6i
	 zubyJ5fyu7OqhdxgQAreSX5nZ/sp2iYfDcqyRv8kGZQ4zf0+za5lzdGpTIvOfoG/mDA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797868966;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=VMxBl6k4/81c79IK16RhvHRjijUBtl7Xnhw7KHh9lAA=;
	b=TVkLDkFkSA9asB8Emtlij/CAqXvRvLtjsqQ5UGZae4ej62TtEgqsDqbF11MSXavzDERD
	 OAvFWrhwS7qo4/ODSrWmMmd7HUhu6iRiNlJkxunP7moykcA6Z3WogjTH5YPopjPTdlavK
	 /9siiDjw9G1MLKmbaCWMEOw06vYzRkODSRHd35Ni4NqKmNdhpx7sqZ8BbFxXfi0DCoKhs
	 pYO2UYd8zbsNeZS32Ihax2drukFPsJkTy+LOYJIugPh+or9WpylJuHg9lNsgUvfDzZCdv
	 Ou7/IIKEAP8Bqf+/tFWP8Tajl+LsbKkqESnjbmu0SHFrRmqurR3fQGMfTd5OfuXYjaA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=q9vHqrLe;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3E292606A685;
	Mon, 21 Dec 2026 16:02:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=q9vHqrLe
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A05951F000DA;
	Mon, 21 Dec 2026 16:02:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797868966;
	bh=VMxBl6k4/81c79IK16RhvHRjijUBtl7Xnhw7KHh9lAA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=q9vHqrLeAP7uZUS0ReiE3gVZH6fu6tCkvQuLF118BTviyo/F9VLhkX+l9Ivt2hdLP
	 DvRzOJdFLxNfRapyaJHQgxaPnmTbCKi1rtBh5fmeJ144OyUCg8UJJSkMO1FM4ooW+9
	 dFWgxSvCitvn+GbQ44Cbhg90btLDdnOLMz1qf41U=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Patrick Lister <patrick.lister.dev@gmail.com>,
	Arnd Bergmann <arnd@arndb.de>,
	Russell King <rmk+kernel@armlinux.org.uk>
Subject: [PATCH 7.3 207/359] ARM: 9527/1: nwfpe: use task_pt_regs() to find user registers
Date: Mon, 21 Dec 2026 16:51:47 +0100
Message-ID: <20261221155110.876215126@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261221155105.993400613@linuxfoundation.org>
References: <20261221155105.993400613@linuxfoundation.org>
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

From: Patrick Lister <patrick.lister.dev@gmail.com>

commit d2000735150e3eddc510075dec7b4e84d764fc76 upstream.

NWFPE locates the trapping process's saved registers relative to
current_thread_info(), assuming thread_info sits at the bottom of the
kernel stack. Since ARM moved thread_info into task_struct, that
expression points past the end of the task_struct instead.

This breaks FPA instruction emulation, as the user registers are
never read or written and causes out-of-bounds reads and writes of
kernel memory beyond the task_struct. Any unprivileged process can
trigger this.

Fix by using task_pt_regs(current), which finds the registers on the
stack.

The bug was found with assistance from Claude Code (Anthropic), model
Claude Opus 5.5 (claude-opus-5-5).

Fixes: 18ed1c01a7dd ("ARM: smp: Enable THREAD_INFO_IN_TASK")
Fixes: 9c46929e7989 ("ARM: implement THREAD_INFO_IN_TASK for uniprocessor systems")
Cc: stable@vger.kernel.org # 5.16+
Signed-off-by: Patrick Lister <patrick.lister.dev@gmail.com>
Reviewed-by: Arnd Bergmann <arnd@arndb.de>
Signed-off-by: Russell King <rmk+kernel@armlinux.org.uk>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 arch/arm/nwfpe/fpa11.h |    7 +++----
 1 file changed, 3 insertions(+), 4 deletions(-)

--- a/arch/arm/nwfpe/fpa11.h
+++ b/arch/arm/nwfpe/fpa11.h
@@ -13,13 +13,12 @@
 #define GET_FPA11() ((FPA11 *)(&current_thread_info()->fpstate))
 
 /*
- * The processes registers are always at the very top of the 8K
- * stack+task struct.  Use the same method as 'current' uses to
- * reach them.
+ * The process's registers are saved at the top of its kernel stack.
  */
-#define GET_USERREG() ((struct pt_regs *)(THREAD_START_SP + (unsigned long)current_thread_info()) - 1)
+#define GET_USERREG() task_pt_regs(current)
 
 #include <linux/thread_info.h>
+#include <linux/sched/task_stack.h>
 
 /* includes */
 #include "fpsr.h"		/* FP control and status register definitions */


