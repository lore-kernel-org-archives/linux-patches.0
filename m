Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797868768;
	b=VMd9/h5rmbNFSuJCVHWYwrJcfeG9n68B8Y62DoyjmP4LSxAKXZXhzp0U+FTQYJFbtuks
	 gb9xW90dnQ/lyRPutthHOuOL2umMU2XPDzp6L8M5w7bf207Gzal8ou1bwUymfA8RKLvdM
	 IZV4f7FmjXamKQCJjP0XM7GGDc5I69pJroGje72eGal8S7BFkkPganAAW4rIh0n9F2KiB
	 WKXKNbvubWhZ3+J+8Y+go23BaMGk/V/fOIBm/1alnBlyWLZXGet+dqk5yoES+6YHGbE9j
	 8lOBt7MtP43Bkq4uIBahZph2C8JS4t9++r5IsVH3PC7/k5lIfDhX4imcm3sOHg8hLDw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797868768;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=tDSZZcuZh9g7XNr/AIlhCSeWppBCOwcC/GyMZYJohok=;
	b=nc+0FTWVqosNChTOkSQxqw6KTV4CiBrP8QQ/AoyPwM7nV6n/h2M+PRh3IjaPCEgSWAzH
	 5BX6QKvqYMgv2Y8z0pQVgwavUhdCEAcSxgVyjHyQDgJBPN6ZVtt+h8KSpOockhGXzinUr
	 7/Dcv5YlSE7trWNRPPJIOU5aSj1dQRjkZ8cb20TmlbB0t1+M0dhCH8WKtPBQkvYTeQzu0
	 0sqkSPPJOmAdQhJrgyJobd46OIUeKSGKgSx6E9tyG1XdrKy0f0yBlDh91oFyvmTyRDXxJ
	 itOIaA9LBCSfAihQnARL/0gli/QXjLA1YIwSyHbgoRQtgBuDUJkeAhgDfb49W4yQeVg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=wBBSDDEK;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D63F3606A31A;
	Mon, 21 Dec 2026 15:59:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=wBBSDDEK
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4C3F81F000D9;
	Mon, 21 Dec 2026 15:59:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797868768;
	bh=tDSZZcuZh9g7XNr/AIlhCSeWppBCOwcC/GyMZYJohok=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=wBBSDDEK/dbqpVm+WMQa/3C7s6AgX4tKCDZHqdWxYUnt5nrs+yGfrBx8/bF8ucpyn
	 TeKzpXLEj5pOnJO5NWX3YUhitFQzXPPFXOOYHJb9LQgGLbqMliAqkLFjiAmBemrHKj
	 n/6PJ5hRrTHQUKbf1XUporaXTSXpU/J2T9J3oUM8=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Shengming Hu <hu.shengming@zte.com.cn>,
	Rui Gao <gao.rui@zte.com.cn>,
	Luo Haiyang <luo.haiyang@zte.com.cn>,
	Run Zhang <zhang.run@zte.com.cn>,
	Anmeng Zhang <zhang.anmeng@zte.com.cn>,
	Paul Walmsley <pjw@kernel.org>
Subject: [PATCH 7.3 074/359] riscv: stacktrace: Fix NULL task pointer in ftrace_graph_ret_addr()
Date: Mon, 21 Dec 2026 16:49:34 +0100
Message-ID: <20261221155107.728171425@linuxfoundation.org>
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

From: Anmeng Zhang <zhang.anmeng@zte.com.cn>

commit f6288ceeb7ead6bd9f528a9e4c7523ece423cd50 upstream.

When dump_backtrace() is called with a NULL task argument, and the
call stack contains functions that are being traced,
walk_stackframe() eventually calls ftrace_graph_ret_addr() with the
NULL task pointer, which results in a NULL pointer dereference when
accessing task->curr_ret_stack.

Fix this by assigning the task pointer to the current task in
walk_stackframe() when it is NULL, keeping the behavior consistent
with other architectures.

Fixes: ecbf894165a2 ("riscv: Fix ftrace_graph_ret_addr() to use the correct task pointer")
Reviewed-by: Shengming Hu <hu.shengming@zte.com.cn>
Reviewed-by: Rui Gao <gao.rui@zte.com.cn>
Reviewed-by: Luo Haiyang <luo.haiyang@zte.com.cn>
Reviewed-by: Run Zhang <zhang.run@zte.com.cn>
Signed-off-by: Anmeng Zhang <zhang.anmeng@zte.com.cn>
Link: https://patch.msgid.link/20260708095046716mVQlEvhyoXko9eueCxict@zte.com.cn
[pjw@kernel.org: cleaned up a checkpatch issue]
Cc: stable@vger.kernel.org
Signed-off-by: Paul Walmsley <pjw@kernel.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 arch/riscv/kernel/stacktrace.c | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/arch/riscv/kernel/stacktrace.c b/arch/riscv/kernel/stacktrace.c
index c7555447149b..dbf1befa1cd1 100644
--- a/arch/riscv/kernel/stacktrace.c
+++ b/arch/riscv/kernel/stacktrace.c
@@ -52,11 +52,14 @@ void notrace walk_stackframe(struct task_struct *task, struct pt_regs *regs,
 	int graph_idx = 0;
 	int level = 0;
 
+	if (!task)
+		task = current;
+
 	if (regs) {
 		fp = frame_pointer(regs);
 		sp = user_stack_pointer(regs);
 		pc = instruction_pointer(regs);
-	} else if (task == NULL || task == current) {
+	} else if (task == current) {
 		fp = (unsigned long)__builtin_frame_address(0);
 		sp = current_stack_pointer;
 		pc = (unsigned long)walk_stackframe;
-- 
2.56.1



