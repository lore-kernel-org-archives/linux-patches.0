Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797869842;
	b=3Qq/k+IDKNmC9rRf0eT7okL05Yt+5uD6rHplgL4E2C/Q6EKzjCdmT/dd7au86HIPtXEN
	 Ai3pB+ZTRJEzMuEhIhZpMekCxu9BH18P9HkSxArMGQbOMGZxfCiphNrtoAskgTR1RTkxQ
	 saWVh1eAXD5JP8JtacN/AHIP8IHbSSM1atndbPnbxlsLPwaMjCC4wLhOsW2bh//Cr+x1l
	 fpJ+kgivTNFlWHGpUG71claryRWh+lV9QFAerZKwBhxc9Auw4Jwhp86FSiIFKm55bw6vF
	 TD1bUJ+WY8pwepMHgJMVMisAVofiJczLQBaBaVgjYi4dmPdUisItCIBICTyHthObxjg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797869842;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=G4r02mKAFykyXVIPUhSIlyAPh4Fa0UYQLWvgh6fwPZk=;
	b=vqR3NphxGRgysuSr2q4kiGRAyibQipsOWYACpfE5u27OmZB4rB/xEEKt/ug7ZiFAKKhR
	 A1h/VkUt4+C/LWaTGbQ+Tmi/dlXTfjz4GoKbExuNHb/FQw/mm47oMK39mOm5xgyoOqpFQ
	 tPcU7kH4/qu3W8wAbVPbyk0XTkBVArMtZXQ+qgFnqTeh2F6MwfRGLgM7MiOr9O68OUBlk
	 VQqkFJZScrT1IA7acYQWugtiD/c9rXyKr2V45ajxexRosEUgjvPIErBzrWPn+bvuBFbK0
	 52tVz709zPxXl6bfmuArYSk/4eoraBaT3vkwB1/k3h3maDQvY3reFzPJaQBeQ4WYDBw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=cj5W4MmG;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 96DB1606A31A;
	Mon, 21 Dec 2026 16:17:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=cj5W4MmG
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 059DE1F000D9;
	Mon, 21 Dec 2026 16:17:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797869842;
	bh=G4r02mKAFykyXVIPUhSIlyAPh4Fa0UYQLWvgh6fwPZk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=cj5W4MmG1LbKJFRAFZPgCefhjbSQivSHLRYaj/MMhlxIxxcmmfPsjXH7+cTNg8YIi
	 ICY/Homa6UAfZcrHxsai1AZKKmkw+dYgXLur4OmEfIicQRu+BwAD14brKLmB/O0qvx
	 uugP9fMbAPrNWVH9sfCB3AYjJNNT8/068bvbsUTQ=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Patrick Lister <patrick.lister.dev@gmail.com>,
	Arnd Bergmann <arnd@arndb.de>,
	Russell King <rmk+kernel@armlinux.org.uk>
Subject: [PATCH 6.18 198/336] ARM: 9527/1: nwfpe: use task_pt_regs() to find user registers
Date: Mon, 21 Dec 2026 16:52:19 +0100
Message-ID: <20261221155107.973005820@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261221155103.306125005@linuxfoundation.org>
References: <20261221155103.306125005@linuxfoundation.org>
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


