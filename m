Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797444128;
	b=bkDLxhbdSYdiuN1+f1nen2TvPHpWnO0blYSqpEcbQd/aKyqEMTPo/9O6m+ivYCp8DxXl
	 r6ai4i7SIJCzjcymkYCF0RG0WPiI4nQ/2ECUmJuIJqOmtgvIG3CTRLPUNDSPnhbvotCCB
	 WfmdYrlCwUbaCBB02FWmxPtvAOlXK1t5vn7UJcEshSk4T95oitjdzkCrPPwc3sLZ1sA3a
	 NTSRW3+al8C7zHEZBF4ccgSkwyYwLTyCHS5uK3ptlBwDlRhdQAlBw71pGD4931HC2wZUS
	 KBHS/g68X9y/aj4PsPSsx+8USzZ6/gUn1rBG5GUgDpUns8JhI3XDy/UUMbcopnyoxaA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797444128;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Bp+kyyW94MlO8e5+R8aULHxpkeWARr69TS5uyDCxpso=;
	b=OpsZnyuqnhfteRw/HhVK/GnAK7VKpDqHrekheSu/FwuLS6Qvog6oUX5pGrbYuLcPIjFR
	 wu6x14djIsiAwSLkmrjZYaWXP42SWIuEW6phTgqQFbnWLwxANbBlngpiPi7JkORXmvhXe
	 pMxYP1ojjBG3LCj/1qwLjlu10xrf07Fg8Chr+bCa369tVstLWLVtmIZ1ZcpUNPrZlusqz
	 WJCFE5EnwDxtn9E8Z5qxz/KR1qba9ecRxiX5cyjngqV2mTVEMARphG+/QyOk/5jvm1Z65
	 j1Nh5Hyp0iBgfN1S9MAiwk6tPBFnxJw/L62l1yz46m1XWuRFLsmQFaypbooVN7KP+YQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=OmVTV9Sz;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C4097606A320;
	Wed, 16 Dec 2026 18:02:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=OmVTV9Sz
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C3DFD1F00936;
	Wed, 16 Dec 2026 18:02:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797444128;
	bh=Bp+kyyW94MlO8e5+R8aULHxpkeWARr69TS5uyDCxpso=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=OmVTV9SzLwG3kMGMQnOQqowyPZ6xv7hLNfS9AyihaTAHxi/eKERcfghmI+jt6sp5z
	 BZrFDXTOsveuRZicu0fkg/00vTcI+lfEJ17q0V2blLdNyq65iLAtH0nrhVza5/Uegq
	 71K3mBZRSe8kZa9zBEymCVoOkw1O0uSHyIT+Ty+o=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Yiyang Chen <chenyy23@mails.tsinghua.edu.cn>,
	Shung-Hsi Yu <shung-hsi.yu@suse.com>,
	Eduard Zingerman <eddyz87@gmail.com>
Subject: [PATCH 6.6 631/631] bpf: Simplify sanitize_err() signature
Date: Wed, 16 Dec 2026 15:53:27 +0100
Message-ID: <20261216145311.114460016@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145253.832805489@linuxfoundation.org>
References: <20261216145253.832805489@linuxfoundation.org>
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
@@ -12631,23 +12631,21 @@ static void sanitize_mark_insn_seen(stru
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
@@ -12833,7 +12831,7 @@ static int adjust_ptr_min_max_vals(struc
 		ret = sanitize_ptr_alu(env, insn, ptr_reg, off_reg, dst_reg,
 				       &info, false);
 		if (ret < 0)
-			return sanitize_err(env, insn, ret, off_reg, dst_reg);
+			return sanitize_err(env, insn, ret);
 	}
 
 	switch (opcode) {
@@ -12970,7 +12968,7 @@ static int adjust_ptr_min_max_vals(struc
 		ret = sanitize_ptr_alu(env, insn, dst_reg, off_reg, dst_reg,
 				       &info, true);
 		if (ret < 0)
-			return sanitize_err(env, insn, ret, off_reg, dst_reg);
+			return sanitize_err(env, insn, ret);
 	}
 
 	return 0;
@@ -13602,7 +13600,7 @@ static int adjust_scalar_min_max_vals(st
 	if (sanitize_needed(opcode)) {
 		ret = sanitize_val_alu(env, insn);
 		if (ret < 0)
-			return sanitize_err(env, insn, ret, NULL, NULL);
+			return sanitize_err(env, insn, ret);
 	}
 
 	/* Calculate sign/unsigned bounds and tnum for alu32 and alu64 bit ops.


