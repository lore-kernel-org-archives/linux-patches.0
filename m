Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796386718;
	b=BabuP7q6xYsdePsCC3qttNBG04ofMGfpA+atYtEjfjPBLele0dnbz4OFq/Ar0yelqeus
	 HmxbZC9B7eAGzzJzpBjfQDn49TAPaf8EvEn6nlhrwn5b+SPzVReSx8asKzb0mplm28Fao
	 +mUYDVeHN4IibSxnPXaleF23Jrn0hEag9CgTlAqMATvmjPA4vjdHwZl/VhznOXNA5g3JH
	 gEwNUKBZfnZjHMppsyZshy54rT0n9Wb4WkCnvLv/QllAyO1D3b6Nk90DSqJj3L1wI9/kA
	 whNqF2Z2FFYxkXTgBlc1ZJkQvlr46oWtJ+Uzrorww67ecBpWD3db/EstU2lPC8hUeWQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796386718;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=gZewxh5kAiXlnbNMtVmv5+8Zs3ssE03f7y0N+TeuORo=;
	b=jNkFKnHnGL3IUgt/K1NkvHO1EcC1zqvvRI0HxVyZTF8ID0r4RPRQqnTY8I4M8IvZb9aH
	 DO1xQw6ZC42iknVLZVWBnPN434ybC2P2vKvoa7NK5WXtlX7vUgd5n7Opj8B0U3DtdKgGS
	 Ww3E/Bv005FJ4fKIoNN+PSGP+b5+XdjoK4qPFdniteQeMwdjcyQGp3J8FMwANIW4rPalm
	 Ae0aRk8eG188xSLdmO9reDyegK1/B3A4kipyUTh4IR13Qo41M8zglEf/7rMFHC32KwwKy
	 oNTLLYvA2ANOD5E1fPRNQD7cb17G85vZHNeHFsZLkqGtRl67iAoTmA8t+RaXljDqZbQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Kx1cqjtf;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AEBC5606A322;
	Fri,  4 Dec 2026 12:18:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Kx1cqjtf
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2A45E1F000C2;
	Fri,  4 Dec 2026 12:18:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796386718;
	bh=gZewxh5kAiXlnbNMtVmv5+8Zs3ssE03f7y0N+TeuORo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Kx1cqjtf/M90yCkogw8P9knMC7dTB8C51VVgWdN4XCLmEjq7aBxsgxe3k3FMREzUm
	 zalu4E5SdNf1CWS1TocEMiZ2Xt/Z7jlrGcdGvvBhTKD7tRjGmACzKtPLP/wGrTgkvi
	 0chfsVpUurT06zjkn9R+krB9NAmT7zYj5ZF4/IOs=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Karl Mehltretter <kmehltretter@gmail.com>,
	Helge Deller <deller@gmx.de>
Subject: [PATCH 6.6 1085/1167] parisc: Fix register corruption in 32-bit dynamic ftrace
Date: Fri,  4 Dec 2026 19:08:32 +0900
Message-ID: <20261204100730.451858883@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100702.047403948@linuxfoundation.org>
References: <20261204100702.047403948@linuxfoundation.org>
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

6.6-stable review patch.  If anyone has any objections, please let me know.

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


