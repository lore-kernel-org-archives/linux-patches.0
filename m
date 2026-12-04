Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796381163;
	b=uJmWubnP+jMEY9Pjf4ctIcj0b+cVjj2nKXNF9cbRlQIXXQvL9gB/vnfZb100dqg1cZAq
	 RJoKWj7q+QkM1+bQxh6PWjWU1La5GFMgVCMsQvRnhqb7/iqH6rkS2lPVbtodRuyzvTg5X
	 43wOy7PF5HG2Sf6P1znBaY4prCF2MeB7OUwELb8cv2t74W84Nog3I1N+78x98IAyGsdIR
	 8f7K3f+ildIOvj7AwraESbVFiSyyzPfV6/ca72aLsKD8I8aExZ+eQoqmoTeClwvTBKnLz
	 YP5NMh+ecPHch3RY7e3iDoMo2/qxXGe24VqRBWErkSTCq8EUXZP9GAlxFINVfpfK7bA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796381163;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=fu0W6jZZhICMPGTKZBuMWS+g4ZjLC4KuWrEUR8OTpxo=;
	b=PmTnBUG2zIQ14pntTfFPbDXwE1akHTtd3ANt2hAU9gJTFLYfjXx5Lzs9F7lghRl7gfUJ
	 Jso4EvjUm37lf4v6ZFzOQAOIQHu1xoi7CIbXRM+DBD6dxQlc6/A8Zs2oJGLjGAGaaEBKw
	 QU5dpHxtqfnZif1Q2j7BRWJ83k6aeJxuSZOzbk0s+90GDwVRh4JKk6vSDDflLx4DeFyTM
	 /+XdcS9qYSb9F0fp2u8dMvpOFjlCPpz2ABlocsFzSwpNKOYIagzPim0KSewPmd4ast5LC
	 xINb+zXF05eH7EL4uDz0Cd7NgJFz/6+OXB2+Fm1M+R4PV3ahe4LoQP2AB7Q/59ph/fw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=eu0MYFLX;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B704B606A681;
	Fri,  4 Dec 2026 10:46:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=eu0MYFLX
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 09BC51F00897;
	Fri,  4 Dec 2026 10:46:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796381163;
	bh=fu0W6jZZhICMPGTKZBuMWS+g4ZjLC4KuWrEUR8OTpxo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=eu0MYFLXCoeKahz7yYhzYXo7shTrWVk8WaJyDidGii7zhukqnBNzbmTGbIYBOqY5p
	 dzU9YVTPTy5X4pfxfEcP/alyGPaqm52n4ORwbsAEaKcMAYwdD7WrlgmKPGWhDrU4qA
	 rExV3ioY4SiWX3rgQqLhqxuIRNNDeY5mzm0siYtA=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Karl Mehltretter <kmehltretter@gmail.com>,
	Helge Deller <deller@gmx.de>
Subject: [PATCH 7.3 587/742] parisc: Fix register corruption in 32-bit dynamic ftrace
Date: Fri,  4 Dec 2026 19:07:31 +0900
Message-ID: <20261204100650.720625526@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100635.034361255@linuxfoundation.org>
References: <20261204100635.034361255@linuxfoundation.org>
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

From: Karl Mehltretter <kmehltretter@gmail.com>

commit e9c14351f84f2ddf4aae2914979c0378bc14460a upstream.

The 32-bit dynamic ftrace trampoline allocates a 64-byte frame.
ftrace_caller() saves %r26 at offset 20, which overlaps the third
argument's spill slot for ftrace_function_trampoline().

In the failing build, GCC spills org_sp_gr3 into that slot, overwriting
saved %r26 with the original stack pointer. Tracing preempt_count_add()
then passes that pointer as val and corrupts the preempt count.

Allocate two frames on 32-bit, as 64-bit already does, and update the
generated trampoline instruction to match.

Fixes: 6ca6366220ed ("parisc: add dynamic ftrace")
Cc: stable@vger.kernel.org
Signed-off-by: Karl Mehltretter <kmehltretter@gmail.com>
Signed-off-by: Helge Deller <deller@gmx.de>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 arch/parisc/kernel/entry.S  |    4 ----
 arch/parisc/kernel/ftrace.c |    2 +-
 2 files changed, 1 insertion(+), 5 deletions(-)

--- a/arch/parisc/kernel/entry.S
+++ b/arch/parisc/kernel/entry.S
@@ -1949,11 +1949,7 @@ ENDPROC_CFI(mcount)
 
 #ifdef CONFIG_DYNAMIC_FTRACE
 
-#ifdef CONFIG_64BIT
 #define FTRACE_FRAME_SIZE (2*FRAME_SIZE)
-#else
-#define FTRACE_FRAME_SIZE FRAME_SIZE
-#endif
 ENTRY_CFI(ftrace_caller, caller,frame=FTRACE_FRAME_SIZE,CALLS,SAVE_RP,SAVE_SP)
 ftrace_caller:
 	.global ftrace_caller
--- a/arch/parisc/kernel/ftrace.c
+++ b/arch/parisc/kernel/ftrace.c
@@ -146,7 +146,7 @@ int ftrace_make_call(struct dyn_ftrace *
 #else
 	u32 ftrace_trampoline[] = {
 		(u32)addr,
-		0x6fc10080, /* stw,ma r1,40(sp) */
+		0x6fc10100, /* stw,ma r1,80(sp) */
 		0x48213fd1, /* ldw -18(r1),r1 */
 		0xe820c002, /* bv,n r0(r1) */
 		0xe83f1fdf, /* b,l,n .-c,r1 */


