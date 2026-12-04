Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796389412;
	b=xOW25u8nLf5NY0ZdXmV9wEn0RboX7CxkmYALucf74nj0VzKa/KRL9HzoctNiwcLayKtL
	 iN2BMkDze4BQyEpWgQG7vX1Ik2wV1V73AH/tqerI8Z3jbqZhacL3czbcRBnAK4jciw3+S
	 dNpA0uBlFnr5Frp815jZjCp+GUxBKGp7ZOhhIJPsYjP/R5EtwR8zBaBwO9tZf9HImUkGs
	 H2itbxoFXeLUPhg/TJsp5zMdxmrmP5mf2hXBrAfi5M1x/436HnDB232N1OTUV+1SUemgk
	 2QwoKbijW+2lX/Nc4koHUAnKmiWlnV08KGWMlMZP9yUAfojf4rvB3tivZ5QCBU+e9qw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796389412;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=va71wyjkb8DlMbcWSL2THhcpOo9soWcrs1ogsALeNkI=;
	b=n9eeijjvaRso2cXaZ75/n5GIlVMpuG7+Yw4TQqlPZGTp8c0Jbqu0E+XZFYP/HWWAkCiF
	 R0tX+K3cEmJir17lHHVpJgaih6GPq6uf3N9D66vfdiWVEDUMQ2ccBHd3oCcpeX3J2wfaw
	 SmznRcFmpVx/4yr+8lKdkrn0E8Mc5qG9+NK49Vp/sXZ/G/GkCPSReRU5zk4JzlO+7xxU1
	 RJm1dgiDk3ZFvdJfXxL8rAxJML2zNX1HARQJALNez9ZIJA/owzP5COr4gqjiblUNIN70l
	 fX++mW6VQodqhWocsri0heTeZ0pbtgv3GQw49dXBlFvuwEB4mYgtUIYZe9q+zweVepw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=C7lWzyc+;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BE797606A322;
	Fri,  4 Dec 2026 13:03:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=C7lWzyc+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 242411F0092C;
	Fri,  4 Dec 2026 13:03:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796389412;
	bh=va71wyjkb8DlMbcWSL2THhcpOo9soWcrs1ogsALeNkI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=C7lWzyc+ltobrB+Var3gr+Zwsn1LPBU3NoT4XAIoJAJH+xS3zmENEbv33ANK1Das4
	 Xhhvx9Kg+/N7Vj+21n8Wsuf7W2m42k9oJfPR130RM86e+oBKtyotJuaWlO5tMl9u2Z
	 saT+WBTiW2iMVT8hEtZnXGhn1LPFExJfzPvGJPi8=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Karl Mehltretter <kmehltretter@gmail.com>,
	Helge Deller <deller@gmx.de>
Subject: [PATCH 6.1 0983/1059] parisc: Fix register corruption in 32-bit dynamic ftrace
Date: Fri,  4 Dec 2026 19:08:34 +0900
Message-ID: <20261204100709.467062209@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100643.980430235@linuxfoundation.org>
References: <20261204100643.980430235@linuxfoundation.org>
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

6.1-stable review patch.  If anyone has any objections, please let me know.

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
@@ -1927,11 +1927,7 @@ ENDPROC_CFI(mcount)
 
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


