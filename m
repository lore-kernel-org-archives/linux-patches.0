Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796914954;
	b=xBDX4nGdzW6ZPnW7/WStZymnffqiM8V6mNFRyLLwPJIrfL68g81iWoXsPrv+R1T7zxBM
	 juSWBj+kiiRfuF3ussARkKK4UHJ8PvtYpODVcCvZfJpWoX27IhJkEFc2D7wWonaQcrWuE
	 ojGDsdpEozy+n1l4iixAZ6rwmfCtme0vdzw+4lCm7GQ6SjLhrAOfYeoTrMkooI8MamPYk
	 gi2dmkuusZ7A19QAjgYa8mkuY0m6ICNBGrraQQO5hed67zj+I8nPoVx3rCdADBY0/3dKz
	 LWj8k+IC28X/BQiw62Mj86bQVcyWSRhzF1s6OzzLh8FMBZ3VRUBM12uNc62Q5eEAcEA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796914954;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=+24rgCfZXOlr+VXxEeCydc04GaDqdz6YddllnGY4A5M=;
	b=4Iq/PFyrgDcdM02euENC/CCRdYQ3M60gJBZg4OogVem7BEwl1Xu5ThD7X9r9Mrcr5Sut
	 4NSG8tKC2cEzPZcu2x/TsraTSOTd/gBxF4J/XA6xlFn+brl3rVZJFPkYDB0QqTa7czSV6
	 5GVOj10A1A0Upiy5vtADTN4OT7nhbnF7kAh9YAzfnLZp1CSNc7enNwz0IsVD17O8uSu1l
	 jTGtC8q85aPgcKGy2/2u2XEIO2mToURWiySI/l4OW7fPgUkk9xXJNUZg69vlnkGOd3upR
	 o20l5D8SyS6SYvwgTlvtErC0NOnqUBnSn6KXXmRE3z7stGh2gu52Bt7RHfbRABONaIg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=B4mBiAUl;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E674C606A695;
	Thu, 10 Dec 2026 15:02:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=B4mBiAUl
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4916D1F0092B;
	Thu, 10 Dec 2026 15:02:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796914953;
	bh=+24rgCfZXOlr+VXxEeCydc04GaDqdz6YddllnGY4A5M=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=B4mBiAUlB+8wUcsNwvPwBFLxt7+9RZi/scaGjJXUeEV5v/5HIi+Ypk8+f7JkKk5hb
	 GrfpcTj2PPOVb3RUMifHwBSNebYhc5CEkcZ/UA4t5uBGnL35osBdq9ipLBcfkam3IQ
	 EC5mtlM+lQbc/1Ob9zGjBt37fl4kXEpiGwtpN4X4=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Alexei Starovoitov <ast@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12 451/592] bpf: Leave nothing behind in the frame of bpf_throw()
Date: Thu, 10 Dec 2026 14:38:42 +0100
Message-ID: <20261210134043.698675819@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134032.263532301@linuxfoundation.org>
References: <20261210134032.263532301@linuxfoundation.org>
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

From: Alexei Starovoitov <ast@kernel.org>

[ Upstream commit 86cedb416c4651dde27cfb8142541de8dd2801d9 ]

bpf_throw() does not return. What is kept for the return stays behind.

With fexit on bpf_throw() the trampoline is never freed. With kretprobes
and function_graph the next traced function up the stack takes the
return address of bpf_throw() for its own. Mark it notrace and
NOKPROBE_SYMBOL.

kasan_unpoison_task_stack_below() takes the stack for aligned to
THREAD_SIZE. The stack for interrupts of x86-64 is aligned to a page.
A program that throws in softirq can leave the redzones of bpf_throw()
there:

  BUG: KASAN: stack-out-of-bounds in stack_trace_consume_entry+0x14e/0x170

It is the only frame with redzones that is skipped. Do not instrument
it.

Fixes: f18b03fabaa9 ("bpf: Implement BPF exceptions")
Fixes: ec5290a178b7 ("bpf: Prevent KASAN false positive with bpf_throw")
Signed-off-by: Alexei Starovoitov <ast@kernel.org>
Link: https://patch.msgid.link/20261125032938.670542-14-alexei.starovoitov@gmail.com
[ sashal: Adapted the stack-unpoisoning removal to the older kasan_unpoison_task_stack_below() call. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 kernel/bpf/helpers.c | 11 ++++-------
 1 file changed, 4 insertions(+), 7 deletions(-)

diff --git a/kernel/bpf/helpers.c b/kernel/bpf/helpers.c
index af00019b53880..017139af61cc4 100644
--- a/kernel/bpf/helpers.c
+++ b/kernel/bpf/helpers.c
@@ -22,7 +22,7 @@
 #include <linux/security.h>
 #include <linux/btf_ids.h>
 #include <linux/bpf_mem_alloc.h>
-#include <linux/kasan.h>
+#include <linux/kprobes.h>
 
 #include "../../lib/kstrtox.h"
 
@@ -2837,7 +2837,8 @@ static bool bpf_stack_walker(void *cookie, u64 ip, u64 sp, u64 bp)
 	return false;
 }
 
-__bpf_kfunc void bpf_throw(u64 cookie)
+/* It does not return. What a tracer keeps for the return would stay behind, redzones too. */
+__bpf_kfunc notrace __no_sanitize_address void bpf_throw(u64 cookie)
 {
 	struct bpf_throw_ctx ctx = {};
 
@@ -2847,14 +2848,10 @@ __bpf_kfunc void bpf_throw(u64 cookie)
 		WARN_ON_ONCE(!ctx.aux->exception_boundary);
 	WARN_ON_ONCE(!ctx.bp);
 	WARN_ON_ONCE(!ctx.cnt);
-	/* Prevent KASAN false positives for CONFIG_KASAN_STACK by unpoisoning
-	 * deeper stack depths than ctx.sp as we do not return from bpf_throw,
-	 * which skips compiler generated instrumentation to do the same.
-	 */
-	kasan_unpoison_task_stack_below((void *)(long)ctx.sp);
 	ctx.aux->bpf_exception_cb(cookie, ctx.sp, ctx.bp, 0, 0);
 	WARN(1, "A call to BPF exception callback should never return\n");
 }
+NOKPROBE_SYMBOL(bpf_throw);
 
 __bpf_kfunc int bpf_wq_init(struct bpf_wq *wq, void *p__map, unsigned int flags)
 {
-- 
2.53.0



