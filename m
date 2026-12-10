Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796913152;
	b=tzyO5BZIMjtJo+nybxCj0CgGw05IoI/GsrM95+Mh4rrCDqFNlR8bXy1vJJCIErJGz6LE
	 tHzrVE7/Eco0xnNu6vx0j/VEU8nPefMvhmqbgsSisZ8lCWuOHAmcXt5XY5LLLGMPSaGE5
	 7QCO0oBdD4S5nADJbOhorNXGMmotKAlIsXDSLJciITHvRd9I8qr5eqmqU5snHy+rsjihr
	 slbft5IDFQnB2VG7IPhkC6txNaCwE3VltL7bUEPouyrx3FqGcUMhyRFepKVe2DJcSGmGS
	 +U9+dNNHn7BhNxW9q8SNHsCzmiCIbFPJqUQC0Sya6cD1ZCG5g+CwegTnSoWoTppt3rA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796913152;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Xg+ZtSkPWgK4Br/kKz9NYSUihmF2VQBskgmMnNKkrpg=;
	b=1T64Y84PD9Rf1t8A9BnmXUDkYXUSvSbQtZ19I7SpXeEPzWWxpkp4YDKAkpvI9lvVA7w3
	 Zhf/9Ciq06enCDIP11kDv86nKMEeCOnSca4l4iZBUTssdIjnZVoL3RY1PVwKsZDe0G4KK
	 +7vVrPQoenS39qYZOhvwWbhvIxJ97ey1XpX1Jx1j6rmzzTvQ9bZlgujIkASMZxpjS9DAK
	 Sswe6DU2BaYD0H7BI7EgkWQOmnEyZarW/A3Bu8K8z3um5QH0UTTQ0EFh9OjOCz1sa7Xn+
	 AXM6VzMxzIfEqAWvpWfnE2A009iC1CtCI3Ogu6HW+usWfPFcwt4kjRb1obyIMrif3Gg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=0lFi36BZ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BF5A5606A31D;
	Thu, 10 Dec 2026 14:32:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=0lFi36BZ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1C9681F0092B;
	Thu, 10 Dec 2026 14:32:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796913152;
	bh=Xg+ZtSkPWgK4Br/kKz9NYSUihmF2VQBskgmMnNKkrpg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=0lFi36BZ/it7kOJwT2yRsgVFWPB6MVMBosrjpb+1YO/PbieEOL3ZrVudHPjsV/7aS
	 Jwacpg7B7WfsMkMIfCWKLU+UT1LnWlcuohlLbfiGl5NfannTrGimW0GX8Lyh7bWRJ3
	 prCYgRsPjwkkjKkQdisMMihbpP7LZ8ONa1uA5S4U=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Alexei Starovoitov <ast@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 412/588] bpf, arm64: Restore the shadow call stack pointer after an exception
Date: Thu, 10 Dec 2026 14:38:04 +0100
Message-ID: <20261210134042.446847150@linuxfoundation.org>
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
[ sashal: Adapted the bpf_exception_cb() call context in bpf_throw() to this tree's call without stack_arg_sp_adjust, then added the upstream comment above it. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 arch/arm64/net/bpf_jit_comp.c | 7 +++++++
 kernel/bpf/helpers.c          | 1 +
 2 files changed, 8 insertions(+)

diff --git a/arch/arm64/net/bpf_jit_comp.c b/arch/arm64/net/bpf_jit_comp.c
index f2ed5e511acb9..f16b623144069 100644
--- a/arch/arm64/net/bpf_jit_comp.c
+++ b/arch/arm64/net/bpf_jit_comp.c
@@ -14,6 +14,7 @@
 #include <linux/filter.h>
 #include <linux/memory.h>
 #include <linux/printk.h>
+#include <linux/scs.h>
 #include <linux/slab.h>
 
 #include <asm/asm-extable.h>
@@ -591,6 +592,12 @@ static int build_prologue(struct jit_ctx *ctx, bool ebpf_from_cbpf)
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
index 67139aa831723..1fc94928ca2a6 100644
--- a/kernel/bpf/helpers.c
+++ b/kernel/bpf/helpers.c
@@ -3081,6 +3081,7 @@ __bpf_kfunc notrace __no_sanitize_address void bpf_throw(u64 cookie)
 		WARN_ON_ONCE(!ctx.aux->exception_boundary);
 	WARN_ON_ONCE(!ctx.bp);
 	WARN_ON_ONCE(!ctx.cnt);
+	/* arm64 drops one entry of the shadow call stack, don't move the call to a callee */
 	ctx.aux->bpf_exception_cb(cookie, ctx.sp, ctx.bp, 0, 0);
 	WARN(1, "A call to BPF exception callback should never return\n");
 }
-- 
2.53.0



