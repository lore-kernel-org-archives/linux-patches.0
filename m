Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796913147;
	b=HetJ16aZyWdTgLLvsj+jF8pG228dxWghdlViBiYB0rzKU/c8dkYasBf/+nqlQ3ZOuW+n
	 b5LCuNl0sghdZ7TM9IEqCWnyHzI9e2m5KItlDWukONk0OV/L/JtxToQpp/pPVfk10lktL
	 1dGmu546mn9KRlgtBiQedIJd+FbA2W5/1jGVDYmuuYr+stMIAez+HgM0veOPfn5XCppCP
	 66jdzjZR3qteshf/F5C7dqeACC7mCUphp7RMEvfgsEKdvrHnN6uzc0Iov+/+iFgU69mEj
	 q0BBoCdLXYAmhU19+Urh59+IsIMmFS3FbfvHyHX5VZ/Rio1t9CBgUzILZeLZSfEUgaA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796913147;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=EEfVeweDsFbSc7D37Y7bohUxHYA2ahRl+xTaiA2l4Mk=;
	b=Tg8zppEDMObrR4Bq22+PmYPp5DcVg7LwORwf3efK77m2v6dyDke1AuRNrWbQE8fMAy6m
	 n9vxaB6Lxt/Fx2XRgmTLXrdxxxLGIr5ofWgcuSYiZJxkwVy/HDXjxtX8C2SwJv7vWvBz/
	 Taj87bSq7SoJyFHNHfsGg9xsBXtKlbfRmOrS2A9WUKII9H60zFm/Ujx0hYLiG8QOxGby4
	 XDlNjV9rN1Xy0AgJD+PMuLKyGcOfUtWdSCrw9Yvmt0f2waRq9Hw6Ws+bRLU8+dlerkzdH
	 bzH/cS/NzVvx5FRHk4nOmsAViZKgSTdZ9ItS5xj5pIiCXBAhjUfXYJU4I8+HTdtkKlA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=DwrYma2F;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 74F0E606A327;
	Thu, 10 Dec 2026 14:32:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=DwrYma2F
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7872A1F00A04;
	Thu, 10 Dec 2026 14:32:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796913147;
	bh=EEfVeweDsFbSc7D37Y7bohUxHYA2ahRl+xTaiA2l4Mk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=DwrYma2FbFN7v+ppL8Kd7AN56eGTV/XwF0eFHX7WAmLeJELhAxsn7HWpo1gCeqmG8
	 +QiS4UKpcaEZF5NPsplxQg5NTl+5m8ilVY43BKBtrq2K9gUCiI/7vG2rHmQ4WBLkrn
	 Ycr7vAfc5pbpuMU3X4RonoeNQCNCnteVID9lnysE=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Alexei Starovoitov <ast@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 410/588] bpf: Leave nothing behind in the frame of bpf_throw()
Date: Thu, 10 Dec 2026 14:38:02 +0100
Message-ID: <20261210134042.397639057@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134031.977578958@linuxfoundation.org>
References: <20261210134031.977578958@linuxfoundation.org>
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
[ sashal: Dropped the KASAN unpoison call and comment as upstream does, but kept this tree's bpf_exception_cb(cookie, ctx.sp, ctx.bp, 0, 0) line since stack_arg_sp_adjust doesn't exist here. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 kernel/bpf/helpers.c | 11 ++++-------
 1 file changed, 4 insertions(+), 7 deletions(-)

diff --git a/kernel/bpf/helpers.c b/kernel/bpf/helpers.c
index 1e658d874491b..67139aa831723 100644
--- a/kernel/bpf/helpers.c
+++ b/kernel/bpf/helpers.c
@@ -22,7 +22,7 @@
 #include <linux/security.h>
 #include <linux/btf_ids.h>
 #include <linux/bpf_mem_alloc.h>
-#include <linux/kasan.h>
+#include <linux/kprobes.h>
 #include <linux/bpf_verifier.h>
 #include <linux/uaccess.h>
 #include <linux/verification.h>
@@ -3070,7 +3070,8 @@ static bool bpf_stack_walker(void *cookie, u64 ip, u64 sp, u64 bp)
 	return false;
 }
 
-__bpf_kfunc void bpf_throw(u64 cookie)
+/* It does not return. What a tracer keeps for the return would stay behind, redzones too. */
+__bpf_kfunc notrace __no_sanitize_address void bpf_throw(u64 cookie)
 {
 	struct bpf_throw_ctx ctx = {};
 
@@ -3080,14 +3081,10 @@ __bpf_kfunc void bpf_throw(u64 cookie)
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



