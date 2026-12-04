Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796382590;
	b=XX/pWUlits5QUtr+2XXn6NpI0k9jxq3ZOfppHwPLJECDLP4c+tQ4dOALwQV9/7tv6lmx
	 ubgvG6NyozbIONLFjPzHU/Xj/yX0omZGI4jvRZmlozuz+e3gZ/Z/ekCSkLWcm8B0N8kH/
	 NKbpj8+MKiAERqHAXRFhBE5GfOcRXt+F6aRJylqrnxOWhouJ05RKlqe/hbTbv8Lq5JcOU
	 pMYhwT18gTThFfY4WmOqh6R89ktp0XYuwX6hwD496yqsMeCfb1BK4lkrKJlEmavU8Uw/o
	 8cL9a1NtQnwESBI5rMb9Mzb96L1PohHCsu4qmXN7a3JdMd6bZ9F/RVGnS/Nz7EjbwoA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796382590;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=2x5ODuqpNuomPGR6AGWhhJ+u3NoaiRscu8rURl4wVag=;
	b=jHgjmXhonu5Lb101kVgS63wl6UZOtITcLi28lL47RnYmiimsGZUlxRb8MU9nG6cn5zAR
	 pf8Ykgp6yC67Y4wTB/UemDYtZZF+ndchWlbM6f4Wd4V4B6j4YdIfipSZgv+oh/Sgaf+kc
	 mn1ULYNZSNWYZ/aldFso37Df7rv0SHc+7iooi6/SXdCQifk6LUUmVSLofioW2gy3iuKEg
	 eCDrp3hvMPWAPioCF/zx1ySrxU3Zj/F1QiKGbahVRi2z7yGnGKj3wlbhOPLtoJQcRoSEz
	 YMFsrGG/JCZULJkcmpDTsHxbOWPvZws2fnRi2Fu6BO69njpjhkGNCN7t7A/HM78sVaQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="AD+/M4yq";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 857E7606A322;
	Fri,  4 Dec 2026 11:09:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=AD+/M4yq
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EF2571F000C2;
	Fri,  4 Dec 2026 11:09:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796382590;
	bh=2x5ODuqpNuomPGR6AGWhhJ+u3NoaiRscu8rURl4wVag=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=AD+/M4yq9gCqKscxhf82Mb/fkBXjf/g0Kk0246yKpZwgIwDFw7RHfmdpZTZLCENRI
	 yGuF/RZXWKzsWWbY45/nNahAJnmFLP/9OQ3+ETWJ1Ai/JZqwqiTdpmUyIZ1hvk6gn1
	 L0HP9JV/MvEkoW7e/XR+H7Vv5wcHLWBAV7MLLVbQ=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Karl Mehltretter <kmehltretter@gmail.com>,
	Helge Deller <deller@gmx.de>
Subject: [PATCH 6.18 519/703] parisc: Fix register corruption in 32-bit dynamic ftrace
Date: Fri,  4 Dec 2026 19:06:58 +0900
Message-ID: <20261204100641.599959619@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100627.522266145@linuxfoundation.org>
References: <20261204100627.522266145@linuxfoundation.org>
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


