Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797436688;
	b=x6lvl3C1qGryqKt+XiwaAB+KDZ1WUqWMezCQNhqKrWVy8j+Ct+m5AxGJDfqQooXW0/r+
	 BzFQ7HO4iQHup5NI34gcqqWqcsslJ1X7IbqvE94ft6+gpYPzroY9oB56yEmpKOvVnRJwy
	 J/603qOzN2vOXUM7xpHjI8NUc4xMfW0Vs825J5HMsTOYVTxZl97Poi2fEgcCm/J0OxIAG
	 a1cl64If9b81z7F0Wnbw9oHkH4JpgRlawFFalrlMFdvTaMSEJ1BEoZWkpuWPREH+Yri/O
	 Pu5T+1/lGAu5e9v+uv0eFJIwbN7TMDG1Bb0bp9WyCq+2EUoJP+OrBqZv08g8xOUEUZw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797436688;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=XGkOIj29M8IdvGu7U1WKjCZ9PcIEN3GDHLa7nqHb/fg=;
	b=Ac13+RGvgU5r6p/PjA0Z8H84yzigwzEzpQrh1+eqyOC7yIjop3+U48VPAbl2KMn63dXc
	 s4u68QhuDs3H/2BzhRAOBbM7W7EFivg5gJnYwFF5eTDKaD2gUX9OWYn8x1FcSatLSgaKw
	 YPjcPpa0tqEQXRRl1/2inM2iTxHD5FqmWC0LFhLo29CX1bE+J54eTCVLql0R6flm1qBps
	 xUY7vNm4jIeDt2aLP7ly8fYoODwnW4Q9J2GkTRtXsLpqfC1gfqwYD02gwF7GzjZ/yvyrO
	 EBne/hW5JhadSR6KTD7gR8K2d2V8M5ElYFSqyTyzHOKZTM/bPDF7LAcXgwdAORYy6WQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="Cuserg/z";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5CEED606A31D;
	Wed, 16 Dec 2026 15:58:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Cuserg/z
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9C1CB1F00936;
	Wed, 16 Dec 2026 15:58:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797436688;
	bh=XGkOIj29M8IdvGu7U1WKjCZ9PcIEN3GDHLa7nqHb/fg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Cuserg/z7nWlD1rCmPFCYI5NQ1y4lkb/MC3FzVFqF6C/4xGUGyPo4ZnuSYcIvn0Uy
	 arnZoCNTn2XuNofHBCtsKgQSyOtFJZXXQzBnc79UdWvhUEHufTiFlx7rz6kwQwmGFL
	 b/PgT5zPg3LHkXTPqsMmMKdJ79XQR7Jdc3hUZjkM=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Alexei Starovoitov <ast@kernel.org>,
	Kumar Kartikeya Dwivedi <memxor@gmail.com>,
	Dickson Wu <dickson.wu@certik.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 012/986] bpf: Fix overflow of jump offset in constant blinding
Date: Wed, 16 Dec 2026 15:37:51 +0100
Message-ID: <20261216145329.680842849@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145329.350441726@linuxfoundation.org>
References: <20261216145329.350441726@linuxfoundation.org>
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

commit ad139384ecddb6f3e7e3c3c12765aafae0e39670 upstream.

bpf_jit_blind_insn() rewrites 'if rX op imm goto off' into:

  AX = imm ^ rnd
  AX ^= rnd
  if rX op AX goto off

and subtracts 2 from off when the jump is backward. off is s16, so
-32767 and -32768 wrap and the jump goes 32767 insns forward, past the
end of the prog. The jump is inside the patch, hence bpf_adj_branches()
doesn't check it. The kernel crashes when such prog runs with
bpf_jit_harden=2.

Return -ERANGE in such case. bpf_jit_blind_constants() fails the same
way when blinding of other insns moves a jump out of range.

Fixes: 4f3446bb809f ("bpf: add generic constant blinding for use in jits")
Signed-off-by: Alexei Starovoitov <ast@kernel.org>
Link: https://lore.kernel.org/bpf/20260924182353.277516-1-alexei.starovoitov@gmail.com
Signed-off-by: Kumar Kartikeya Dwivedi <memxor@gmail.com>
[ adapted to 6.18.y: propagate blinding errors without verifier env ]
Signed-off-by: Dickson Wu <dickson.wu@certik.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 kernel/bpf/core.c | 11 +++++++++--
 1 file changed, 9 insertions(+), 2 deletions(-)

diff --git a/kernel/bpf/core.c b/kernel/bpf/core.c
index 6489b09e40710..415fe448395eb 100644
--- a/kernel/bpf/core.c
+++ b/kernel/bpf/core.c
@@ -1342,7 +1342,7 @@ static int bpf_jit_blind_insn(const struct bpf_insn *from,
 {
 	struct bpf_insn *to = to_buff;
 	u32 imm_rnd = get_random_u32();
-	s16 off;
+	int off;
 
 	BUILD_BUG_ON(BPF_REG_AX  + 1 != MAX_BPF_JIT_REG);
 	BUILD_BUG_ON(MAX_BPF_REG + 1 != MAX_BPF_JIT_REG);
@@ -1418,6 +1418,8 @@ static int bpf_jit_blind_insn(const struct bpf_insn *from,
 		off = from->off;
 		if (off < 0)
 			off -= 2;
+		if (off < S16_MIN)
+			return -ERANGE;
 		*to++ = BPF_ALU64_IMM(BPF_MOV, BPF_REG_AX, imm_rnd ^ from->imm);
 		*to++ = BPF_ALU64_IMM(BPF_XOR, BPF_REG_AX, imm_rnd);
 		*to++ = BPF_JMP_REG(from->code, from->dst_reg, BPF_REG_AX, off);
@@ -1438,6 +1440,8 @@ static int bpf_jit_blind_insn(const struct bpf_insn *from,
 		off = from->off;
 		if (off < 0)
 			off -= 2;
+		if (off < S16_MIN)
+			return -ERANGE;
 		*to++ = BPF_ALU32_IMM(BPF_MOV, BPF_REG_AX, imm_rnd ^ from->imm);
 		*to++ = BPF_ALU32_IMM(BPF_XOR, BPF_REG_AX, imm_rnd);
 		*to++ = BPF_JMP32_REG(from->code, from->dst_reg, BPF_REG_AX,
@@ -1577,7 +1581,10 @@ struct bpf_prog *bpf_jit_blind_constants(struct bpf_prog *prog)
 		if (!rewritten)
 			continue;
 
-		tmp = bpf_patch_insn_single(clone, i, insn_buff, rewritten);
+		if (rewritten < 0)
+			tmp = ERR_PTR(rewritten);
+		else
+			tmp = bpf_patch_insn_single(clone, i, insn_buff, rewritten);
 		if (IS_ERR(tmp)) {
 			/* Patching may have repointed aux->prog during
 			 * realloc from the original one, so we need to
-- 
2.53.0



