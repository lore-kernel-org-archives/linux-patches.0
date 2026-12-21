Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797868834;
	b=Y07fhqZJNILAQzLFhCiLkA8kuGdTiWnNXh7m+KdSGpYhHM4ybW9q2CeMhjHZ5txtqHw6
	 gjKLyKsDezmlmopvRdWdPzJSOcHmLSRNJV633SGmxZ81sWHOeGDqcJbk/MSV3f7Yod/CV
	 iEBLuIDOhocttDZE4h7oUB9HtNZLqVlI7jg1pqx88fj3MGEKLls+ZjR5umjO5Gwl3zYcl
	 v5GgMNCqsn+IiT9uhPE6LY/v91Zf3s58epS/RmgjbUgak2+8FvM9af5WGVq9rAnAENsH3
	 liyeU+otwUAIbxYhDSIhLvvYxsTEByZrrxjzDx/V9LKRUv9BZ4rVxC5DHkcJn+k+WJw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797868834;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=dn1BttAavh0LrGpy8I2oEW2pdcR5BC06V1vM793j25I=;
	b=xW1YopdzRljF82DsvroImxXtR3X7J/KkjByFSKalpVtidaFkQ5VYGtvsFj9VdCYFdyY0
	 MJZeJRmXHI5qi+zrvcIes5tsXIqDWxVATjhF7IoMgm1/erxPDXzRyIkndBs0j9yjQq6S4
	 YV3OTC1i7hn/HYFyzfmXjtYGf9dXmtPWDHreSVUv3osMjQ3M57RGo9CHIcrQrFCm9hlq1
	 He0QJXG7Tkr6vC9aajYHc/UnII3MOwK/bjZy3AGSuwqPLaxkrNGVXLIAslsz0frfvqM5x
	 xU7VtMq1d38X6VwkIOYZt7myWLiGFN/sDHU1N00Thctfbn7HLG9QTe6fbaFcXOhCjLQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=fORAliL3;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E69B6606A333;
	Mon, 21 Dec 2026 16:00:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=fORAliL3
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 54BDE1F000E8;
	Mon, 21 Dec 2026 16:00:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797868833;
	bh=dn1BttAavh0LrGpy8I2oEW2pdcR5BC06V1vM793j25I=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=fORAliL3dddEMy1UzsO6k23em4Sp8TSdxaupxfD8K/iv534CDKTZL9HXHlVQsGajn
	 pdCQYZgSfwYLETCKZgQcwdI6YDKkqa3N1lrwIUHWsqnwU4Enyu4x8ut2Rhta37Qepb
	 8PQ07ao6Lfe3BTjI8AdYc9qFlNgHa2zmfIuuL/J8=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	George Guo <guodongtai@kylinos.cn>,
	Huacai Chen <chenhuacai@loongson.cn>
Subject: [PATCH 7.3 154/359] LoongArch: BPF: Fix the offset of stptr.w and stptr.d stores
Date: Mon, 21 Dec 2026 16:50:54 +0100
Message-ID: <20261221155109.655513859@linuxfoundation.org>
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
@@ -1352,8 +1352,8 @@ static int build_insn(const struct bpf_i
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
@@ -1363,8 +1363,8 @@ static int build_insn(const struct bpf_i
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
@@ -1412,8 +1412,8 @@ static int build_insn(const struct bpf_i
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
@@ -1422,8 +1422,8 @@ static int build_insn(const struct bpf_i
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
@@ -45,13 +45,17 @@ do {										\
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


