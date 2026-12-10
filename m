Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796914984;
	b=WyQYgGHQ3K5KdfoyCrV93o8Tga2ysOErWp1ppTgLNvyISB49NyaNQzz2C/vJX7Dns8mH
	 0RuTrYnQGmflwTuPIrewgMlS2zvdNXGe11FuW9QqmDw6fhxRQUDuq3sOkqE6LyZzC19MG
	 tHNt+Kjo5C6mxRDKqFyvioxddvba09gqa1x8A26pvjQqj4eeZBW07eF5NJwpwZqoYhB4N
	 Sr0B1gfx3ez4BC5AnGZpYWdof6U5opfnR8IDPxXDhHkM/GkFPQYRf6RY7YLrvwtLp0DKq
	 oV/2IkXtKhj6eYKffzFWoj8ZTF0MXc95PfjJUPpBg5JEp5Kn5BZPH8nezYTHYUvBs6Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796914984;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=8Dm+xvJfY8w6sO4N3gozeJ6C2MbyFIUEw+aKSKjW2n0=;
	b=3V/9a5FgfsRsVDCds7mP7lTp4l4JvEhqmCV6tAXWZWwITnfvUG4EGCcwwRxUn89Fec3y
	 D5ZkW51yzcCd9Grd4avflOA7bwFYcoGO5DWmeNSX/3D7PgcatVXRvjQD7wDHii/GqIeYX
	 JZrinOwmEC2TLe139HDdez1a6lfPYsCshv/XSLn/smc6wbH4OUe7YZZArY2BE1UOyNHui
	 3VPNitS28pXzZww1Ucz/SvFsGF9iUmdv0ntheAJloaGCx4sqta6vG8n1vQ/3WIxEyDYdo
	 jKy0rUNAtJonXvw0a2sSoYV84WhskGCQB26g+Atwphu/qDsbpQhYuZZeKZOvPRsNs1g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=fq49UfTm;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A5022606A31A;
	Thu, 10 Dec 2026 15:03:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=fq49UfTm
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EEF7F1F00936;
	Thu, 10 Dec 2026 15:03:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796914984;
	bh=8Dm+xvJfY8w6sO4N3gozeJ6C2MbyFIUEw+aKSKjW2n0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=fq49UfTmfsViVWO/OLflCblQR2YKtOOZQ8qIue7wdieugBAc3Lzs7mIhKvLSfKTKs
	 w4N5dj+rLlKZMYGY3Xn36HVd79tDtC03rfLImRC0JaV1Pl49VUQhUA2klep1rEwH/T
	 eiNKFHP2QOtSiWXidAw+Lep06SQZ3rqROwYPxGnM=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Alexei Starovoitov <ast@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12 461/592] bpf, arm64: Restore the shadow call stack pointer after an exception
Date: Thu, 10 Dec 2026 14:38:52 +0100
Message-ID: <20261210134043.954351511@linuxfoundation.org>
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

[ Upstream commit 918bea2c6b682405b20cde0f44e76b0161dde912 ]

bpf_throw() does not return, its return address stays on the shadow
call stack. The caller of the program takes it for its own.
test_progs -t exceptions crashes the kernel with
CONFIG_SHADOW_CALL_STACK:

  Internal error: Oops - FPAC: 0000000072000000 [#1]  SMP
  pc : bpf_test_run+0x410/0x968

JITed code puts nothing on the shadow call stack, and bpf_throw() skips
only frames of JITed code. So that address is the only entry that is
left behind. Pop it in the prologue of the exception callback.

Fixes: 22fc0e80aeb5 ("bpf, arm64: support exceptions")
Signed-off-by: Alexei Starovoitov <ast@kernel.org>
Link: https://patch.msgid.link/20261125032938.670542-38-alexei.starovoitov@gmail.com
[ sashal: Placed the comment above the existing callback call in bpf_throw(), which passes ctx.sp without stack_arg_sp_adjust. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 arch/arm64/net/bpf_jit_comp.c | 7 +++++++
 kernel/bpf/helpers.c          | 1 +
 2 files changed, 8 insertions(+)

diff --git a/arch/arm64/net/bpf_jit_comp.c b/arch/arm64/net/bpf_jit_comp.c
index 6900a5ddb9439..c755e433e4e1d 100644
--- a/arch/arm64/net/bpf_jit_comp.c
+++ b/arch/arm64/net/bpf_jit_comp.c
@@ -13,6 +13,7 @@
 #include <linux/filter.h>
 #include <linux/memory.h>
 #include <linux/printk.h>
+#include <linux/scs.h>
 #include <linux/slab.h>
 
 #include <asm/asm-extable.h>
@@ -536,6 +537,12 @@ static int build_prologue(struct jit_ctx *ctx, bool ebpf_from_cbpf)
 		 * 12 registers are on the stack
 		 */
 		emit(A64_SUB_I(1, A64_SP, A64_FP, 96), ctx);
+		/*
+		 * Pop the return address of bpf_throw() from the shadow call
+		 * stack. The frames of the JIT put nothing there.
+		 */
+		if (scs_is_enabled())
+			emit(A64_SUB_I(1, A64_R(18), A64_R(18), 8), ctx);
 		/* The callback may use its own BPF stack, set up fp for it. */
 		ctx->fp_used = true;
 	}
diff --git a/kernel/bpf/helpers.c b/kernel/bpf/helpers.c
index 8f680951a39ab..c2f526752a674 100644
--- a/kernel/bpf/helpers.c
+++ b/kernel/bpf/helpers.c
@@ -2848,6 +2848,7 @@ __bpf_kfunc notrace __no_sanitize_address void bpf_throw(u64 cookie)
 		WARN_ON_ONCE(!ctx.aux->exception_boundary);
 	WARN_ON_ONCE(!ctx.bp);
 	WARN_ON_ONCE(!ctx.cnt);
+	/* arm64 drops one entry of the shadow call stack, don't move the call to a callee */
 	ctx.aux->bpf_exception_cb(cookie, ctx.sp, ctx.bp, 0, 0);
 	WARN(1, "A call to BPF exception callback should never return\n");
 }
-- 
2.53.0



