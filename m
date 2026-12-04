Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796383977;
	b=YSDVTv21y5d+3+60oz12d8oscAIgmcKefoOH9pc6LKLIVXADiNtnKRg2a1bXJb+x8y3Y
	 UMAEg4y1ngeKvACaEdjgCiI8+8v/69FSeiFTBz9ho7qFdNYla5K1i2fpTjnpBzTlsGXuS
	 9juVo7UYCXNRVFReSjlunK+uULVWHcJrFsv+vTGD1CpLUfUXEiZLh0uojRqImoKHpxGbI
	 8cSyE20a+mu9d99gYw3FwNTT2YcaNHNfWlCmLMYOGfTEDctM75943lGWsTtLdQaSsfeAh
	 PQY/I+Y3uhTTtUAXtLZaR3mghQqWxsvEekd3Oq+6ByUABHlbtQ4+qLCG+MLplZmVMug==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796383977;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=uR6bw5TLdIHlGh0LCG5Tnn5W0CYv03iinMRn++0i1Do=;
	b=jCRcspKke3feheWhzo36LigxPgSrUfjcL9HCRzkjZjSTIkW+ptqZ9mM2FPATKahVr8y4
	 OLtvRjKzyuTd4IBkaorOOCbxSX4O1xKGcazs1DlckqQX90xzle2FYJIQVW+FfM4oOQ9km
	 LxSEouA8keFSxuLhN5q8AsOkhJRkNhL6tyqvE3lPDyGkHTjn7CfPzW10wCucJoe98jVVN
	 mdS4upxYgivY3fzcJVbO8jhKqAMBubMokFyHrgMw8PXrxGsP67Iyt/O3Yss2jxBtIZBt8
	 yk5gp6shnJX9jeoNBnp3PK8ufvymENCbvWg44XEHhfanxJTcud7Nkx8HDzaPHXZ7lVA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=iqQSkYXd;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 09457606A336;
	Fri,  4 Dec 2026 11:32:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=iqQSkYXd
Received: by smtp.kernel.org (Postfix) with ESMTPSA id ECE3E1F000C2;
	Fri,  4 Dec 2026 11:32:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796383976;
	bh=uR6bw5TLdIHlGh0LCG5Tnn5W0CYv03iinMRn++0i1Do=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=iqQSkYXdaznLVBWGcTEul1KAJEnnT+2bCznL1w9EXtoBpvswqFVa0uHuLfczaSJvB
	 /oZshEW+uMWo3O9X1ZcwLp356jCcdpGMymkKOr7yc4LAZFyLp8dOuzZYIzv6xXEcyM
	 QKDa+cJn7fL/BmcLvaODV2nRrbLEmshLXTRXe1Ls=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Karl Mehltretter <kmehltretter@gmail.com>,
	Helge Deller <deller@gmx.de>
Subject: [PATCH 6.12 443/555] parisc: Fix register corruption in 32-bit dynamic ftrace
Date: Fri,  4 Dec 2026 19:08:06 +0900
Message-ID: <20261204100626.412383623@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100603.988357525@linuxfoundation.org>
References: <20261204100603.988357525@linuxfoundation.org>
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


