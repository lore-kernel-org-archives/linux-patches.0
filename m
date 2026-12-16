Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797439925;
	b=4p9ZYflfQolzrP8sR5uAW81QyUIdIxe8m3DCIjmySyxViKslEZiIUwYxo/FR6+NXxU0k
	 hMa6xhQF7TH5BSNhg+SzU7tQQmTCCf+NM2Uh3q57E+3cvManGhFM71XeLBeuBmhfN7F+H
	 kyjMzhksvIlDfjiGXoYYvFYyek6EI+RSscsiCCRgBRYHWkmDuQ6UbE0GQcXrIRJEfn+Hg
	 296j+X3teNAejq817MnhLtXPHquBrh+vj58EfKOIfzGz84zD2TCfxi9VtHGNOxiQqlzYY
	 sID4k3E92LaNuCr0iW1LiUm5eIUTVqMvVd3xF8aPxhi7i0doeqS9qBtAy9l/NV7TkjQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797439925;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=/HFFbxSx9wcUvb7yK0K+eY8SaAjTSnMCBwLYIT1XYNE=;
	b=McWeRTZSYgBUu1DtApoeUZsz/jndKpxr5gEOiPO6Eil5hazDpEWjYthcqxR1nE0ofD9Q
	 Bp/+7Mlvjwo3gq/lSzHWXno2LwTXLqQ5hOzuAAHgRNIDz22jB/xsTgVU8gFf4XbG8Wsjq
	 5WuqTHSh2zuK8L7TUVNdNDmAGSvUJtx8obpDRFe+b02JLTcb5sQ4gALQ3oJo292d2o8Ta
	 lDnwGcjbcZgZDPeO18mLo3Yvq1Rjqdw7s+XB3/9dA2T/UBY8IKUvEIfQY/mkrnv+xdj4H
	 xxOZ6IT7fCwZq4xXhxAs2uxUv68z1xAIPweMNd43mX+w4J4dL67rw+iTad7RXN1IAwA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=ZPILMD+r;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E06CA606A31D;
	Wed, 16 Dec 2026 16:52:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=ZPILMD+r
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 414841F00936;
	Wed, 16 Dec 2026 16:52:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797439924;
	bh=/HFFbxSx9wcUvb7yK0K+eY8SaAjTSnMCBwLYIT1XYNE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=ZPILMD+rb96lqb0EaZQ7p1Kz4hY26RZtrNsGE2K/LhWAxnU3tGSFELhRW1UVCywvM
	 AT+CJKBMtVI3abQHMYvSLl4h/IyQkIV11C3ClOdq8Yxwo0uoS4QvQOdBCE3dMhY65h
	 oPgDqu7tgp/b6tV01xomTy+kb2nxgEbgj0VYRVK4=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Yiyang Chen <chenyy23@mails.tsinghua.edu.cn>,
	Shung-Hsi Yu <shung-hsi.yu@suse.com>,
	Eduard Zingerman <eddyz87@gmail.com>
Subject: [PATCH 6.18 869/986] bpf: Simplify sanitize_err() signature
Date: Wed, 16 Dec 2026 15:52:08 +0100
Message-ID: <20261216145349.755085296@linuxfoundation.org>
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

From: Eduard Zingerman <eddyz87@gmail.com>

commit a15970d916b39acc7c60a0a99c27a6e378690aa9 upstream.

The sanitize_err() function is called when:
- ptr += scalar
- scalar += ptr
- scalar += scalar
ALU operations are processed.

This commit drops offset and pointer registers parameters from its
signature to simplify the follow-up changes for 'scalar += ptr' case.
regs[src].type is safe to access, as it is not mutated by the callers.

Signed-off-by: Yiyang Chen <chenyy23@mails.tsinghua.edu.cn>
Acked-by: Shung-Hsi Yu <shung-hsi.yu@suse.com>
Link: https://patch.msgid.link/20260729-c3-035-public-bpf-v4-v4-1-8ee297e2346b@mails.tsinghua.edu.cn
Signed-off-by: Eduard Zingerman <eddyz87@gmail.com>
Stable-dep-of: a4c6f804b44c ("bpf: Preserve pointer state for commuted arithmetic")
[ With upstream commit a4c6f804b44c ("bpf: Preserve pointer state for commuted
  arithmetic"), the 'scalar += pointer' case now passes a stack copy of dst_reg
  as off_reg, so the 'off_reg == dst_reg' comparison in sanitize_err() can no
  longer be true, and printing the wrong register name.
  This causes BPF selftests' verifier_bounds_deduction and verifier_map_ptr to
  fail, e.g.
    2: (1f) r0 -= r1
    R0 has pointer with unsupported alu operation, ...
    EXPECTED MSG: 'R1 has pointer with unsupported alu operation' ]
Signed-off-by: Shung-Hsi Yu <shung-hsi.yu@suse.com>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 kernel/bpf/verifier.c |   16 +++++++---------
 1 file changed, 7 insertions(+), 9 deletions(-)

--- a/kernel/bpf/verifier.c
+++ b/kernel/bpf/verifier.c
@@ -14845,23 +14845,21 @@ static void sanitize_mark_insn_seen(stru
 		env->insn_aux_data[env->insn_idx].seen = env->pass_cnt;
 }
 
-static int sanitize_err(struct bpf_verifier_env *env,
-			const struct bpf_insn *insn, int reason,
-			const struct bpf_reg_state *off_reg,
-			const struct bpf_reg_state *dst_reg)
+static int sanitize_err(struct bpf_verifier_env *env, const struct bpf_insn *insn, int reason)
 {
 	static const char *err = "pointer arithmetic with it prohibited for !root";
 	const char *op = BPF_OP(insn->code) == BPF_ADD ? "add" : "sub";
 	u32 dst = insn->dst_reg, src = insn->src_reg;
+	struct bpf_reg_state *regs = cur_regs(env);
 
 	switch (reason) {
 	case REASON_BOUNDS:
 		verbose(env, "R%d has unknown scalar with mixed signed bounds, %s\n",
-			off_reg == dst_reg ? dst : src, err);
+			regs[src].type == SCALAR_VALUE ? src : dst, err);
 		break;
 	case REASON_TYPE:
 		verbose(env, "R%d has pointer with unsupported alu operation, %s\n",
-			off_reg == dst_reg ? src : dst, err);
+			regs[src].type == SCALAR_VALUE ? dst : src, err);
 		break;
 	case REASON_PATHS:
 		verbose(env, "R%d tried to %s from different maps, paths or scalars, %s\n",
@@ -15053,7 +15051,7 @@ static int adjust_ptr_min_max_vals(struc
 		ret = sanitize_ptr_alu(env, insn, ptr_reg, off_reg, dst_reg,
 				       &info, false);
 		if (ret < 0)
-			return sanitize_err(env, insn, ret, off_reg, dst_reg);
+			return sanitize_err(env, insn, ret);
 	}
 
 	/*
@@ -15197,7 +15195,7 @@ static int adjust_ptr_min_max_vals(struc
 			return -EFAULT;
 		}
 		if (ret < 0)
-			return sanitize_err(env, insn, ret, off_reg, dst_reg);
+			return sanitize_err(env, insn, ret);
 	}
 
 	return 0;
@@ -15903,7 +15901,7 @@ static int adjust_scalar_min_max_vals(st
 	if (sanitize_needed(opcode)) {
 		ret = sanitize_val_alu(env, insn);
 		if (ret < 0)
-			return sanitize_err(env, insn, ret, NULL, NULL);
+			return sanitize_err(env, insn, ret);
 	}
 
 	/* Calculate sign/unsigned bounds and tnum for alu32 and alu64 bit ops.


