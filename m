Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797869753;
	b=n/Df42C9bR/v8oxA5tqHmmIwZ8foXtPjp7CzCJVWEFmgSjs6K9/ehyMcY26XJwezGd+4
	 YiFWavPSSSPlEtjBbK1kgAWTvywAcX43cWRiOEehWfjYV4CBR/bua0nxI5kOjHmxb2YKm
	 OUXXitlwY8IAi3wxJVlas6FkgK6XLSv2so2slSzbgQpuVa3I82Mlf/nnkHAVkOOab50rN
	 8gYbhnGRGHcnssJrFslxIQNZTAln4+KbecFo7BlJ5bmSRwBvwkjTaWHMD+rHnzts0fzsT
	 EKxnZMNiN5l3BaPyRBA6wv5iaWQeJn5LhQMwiX5HJ3vSv295qdLhihNvVA3wvZeODhw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797869753;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=4AMqvjGBklBottCPZEYxHnc88xqHkFLk6fAuOln2iUQ=;
	b=HqYIUM4AF0owx8Cpb1+ME/1+9lSW+Co3Ogm7h/VyPgQ3qkvZSyiDEEboiD0SAGZSgttr
	 AOUKVm6acy+1kB+nggGKc/IkKJyWVfNk7K+zU47EM3F4KJul7H+FJZ3eSxm2HTaoK+jO/
	 vpxuIEMBtT+at1L3btxFQJJPawTof+JORiSALgvrCOVme4gwM9hxhHd9v4nQCOkG7bids
	 1iMDwxE28RbdFwpCsEa3NgGwLMxaogltq5Hbi/rH8EyNWduUtSB24nC+A3DnUYwK8dkX+
	 2sW1Jo9HVWHnzh1mmdFZfcFB1C/1AKYOwVFuWiG+/0wDNapVKdvllHv4FM1uPKqLc+g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=QnrGzWWV;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F2392606A31A;
	Mon, 21 Dec 2026 16:15:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=QnrGzWWV
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 60F331F000D9;
	Mon, 21 Dec 2026 16:15:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797869752;
	bh=4AMqvjGBklBottCPZEYxHnc88xqHkFLk6fAuOln2iUQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=QnrGzWWVz03gBlr4vHSpyz6K85tyGycQixruvl7ryxb11IzgZVp81+M7e19S/Vs7y
	 aU1v+gxw/PPAhGBt5/yhiEfDjMs1qcbupJWow6+4FmbhfjB4JApKQYGn7Zzjb+xL9h
	 lvhvQmUGzvscinj/K2OVOYYUhOgOrE72Z/a/5UWY=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	George Guo <guodongtai@kylinos.cn>,
	Huacai Chen <chenhuacai@loongson.cn>
Subject: [PATCH 6.18 161/336] LoongArch: BPF: Fix the offset of stptr.w and stptr.d stores
Date: Mon, 21 Dec 2026 16:51:42 +0100
Message-ID: <20261221155107.083556090@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261221155103.306125005@linuxfoundation.org>
References: <20261221155103.306125005@linuxfoundation.org>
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

From: George Guo <guodongtai@kylinos.cn>

commit 1e5833fa31cb4aa3934cf89416ff8e285a9bd821 upstream.

When testing bpf selftests "jit_insns" and "jit_insns_blinded", the
"ldst_offsets" subtest fails for word and doubleword stores:

  $ sudo ./test_progs -t jit_insns/ldst_offsets | grep FAIL | head -1
  store_offsets:FAIL:stx size=0 base=r0 src=r1: byte at offset -16384

The JIT incorrectly treats the signed 14-bit immediate of stptr.w and
stptr.d as a byte offset. For offsets outside the signed 12-bit range
of st.w and st.d, it checks the byte offset with is_signed_imm14() and
encodes it unchanged. However, the hardware scales the encoded immediate
by 4 when calculating the memory address. For example, a store at offset
-4096 writes at offset -16384 instead, outside the memory range checked
by the verifier.

Pass the offset in units of 4 bytes when emitting stptr.w and stptr.d
for both immediate and register stores. Use these instructions only for
offsets that are multiples of 4 in the range [-32768, 32764], and keep
the register-offset fallback for other offsets that don't fit the signed
12-bit immediate of st.w or st.d.

Before:
  $ sudo ./test_progs -t jit_insns/ldst_offsets | tail -1
  Summary: 0/0 PASSED, 0 SKIPPED, 2/2 FAILED

After:
  $ sudo ./test_progs -t jit_insns/ldst_offsets | tail -1
  Summary: 2/2 PASSED, 0 SKIPPED, 0/0 FAILED

Cc: stable@vger.kernel.org
Fixes: 5dc615520c4d ("LoongArch: Add BPF JIT support")
Signed-off-by: George Guo <guodongtai@kylinos.cn>
Signed-off-by: Huacai Chen <chenhuacai@loongson.cn>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 arch/loongarch/net/bpf_jit.c |   16 ++++++++--------
 arch/loongarch/net/bpf_jit.h |    6 +++++-
 2 files changed, 13 insertions(+), 9 deletions(-)

--- a/arch/loongarch/net/bpf_jit.c
+++ b/arch/loongarch/net/bpf_jit.c
@@ -1109,8 +1109,8 @@ static int build_insn(const struct bpf_i
 			move_imm(ctx, t1, imm, is32);
 			if (is_signed_imm12(off)) {
 				emit_insn(ctx, stw, t1, dst, off);
-			} else if (is_signed_imm14(off)) {
-				emit_insn(ctx, stptrw, t1, dst, off);
+			} else if (is_aligned_signed_imm16(off)) {
+				emit_insn(ctx, stptrw, t1, dst, off >> 2);
 			} else {
 				move_imm(ctx, t2, off, is32);
 				emit_insn(ctx, stxw, t1, dst, t2);
@@ -1120,8 +1120,8 @@ static int build_insn(const struct bpf_i
 			move_imm(ctx, t1, imm, is32);
 			if (is_signed_imm12(off)) {
 				emit_insn(ctx, std, t1, dst, off);
-			} else if (is_signed_imm14(off)) {
-				emit_insn(ctx, stptrd, t1, dst, off);
+			} else if (is_aligned_signed_imm16(off)) {
+				emit_insn(ctx, stptrd, t1, dst, off >> 2);
 			} else {
 				move_imm(ctx, t2, off, is32);
 				emit_insn(ctx, stxd, t1, dst, t2);
@@ -1155,8 +1155,8 @@ static int build_insn(const struct bpf_i
 		case BPF_W:
 			if (is_signed_imm12(off)) {
 				emit_insn(ctx, stw, src, dst, off);
-			} else if (is_signed_imm14(off)) {
-				emit_insn(ctx, stptrw, src, dst, off);
+			} else if (is_aligned_signed_imm16(off)) {
+				emit_insn(ctx, stptrw, src, dst, off >> 2);
 			} else {
 				move_imm(ctx, t1, off, is32);
 				emit_insn(ctx, stxw, src, dst, t1);
@@ -1165,8 +1165,8 @@ static int build_insn(const struct bpf_i
 		case BPF_DW:
 			if (is_signed_imm12(off)) {
 				emit_insn(ctx, std, src, dst, off);
-			} else if (is_signed_imm14(off)) {
-				emit_insn(ctx, stptrd, src, dst, off);
+			} else if (is_aligned_signed_imm16(off)) {
+				emit_insn(ctx, stptrd, src, dst, off >> 2);
 			} else {
 				move_imm(ctx, t1, off, is32);
 				emit_insn(ctx, stxd, src, dst, t1);
--- a/arch/loongarch/net/bpf_jit.h
+++ b/arch/loongarch/net/bpf_jit.h
@@ -43,13 +43,17 @@ do {										\
 } while (0)
 
 #define is_signed_imm12(val)	signed_imm_check(val, 12)
-#define is_signed_imm14(val)	signed_imm_check(val, 14)
 #define is_signed_imm16(val)	signed_imm_check(val, 16)
 #define is_signed_imm26(val)	signed_imm_check(val, 26)
 #define is_signed_imm32(val)	signed_imm_check(val, 32)
 #define is_signed_imm52(val)	signed_imm_check(val, 52)
 #define is_unsigned_imm12(val)	unsigned_imm_check(val, 12)
 
+static inline bool is_aligned_signed_imm16(int val)
+{
+	return !(val & 3) && is_signed_imm16(val);
+}
+
 static inline int bpf2la_offset(int bpf_insn, int off, const struct jit_ctx *ctx)
 {
 	/* BPF JMP offset is relative to the next instruction */


