Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797442340;
	b=LS6jQTqbJGrV4p5dQBANZ4OhyD/ycXg2qQeYvphBy0vQdCqRUa9U1nK4rHiC07Rz12m4
	 nBDH1YPT/URlWFP83sZelX/MyAbfc/OGPnOA5vITpG38BMm+OmdNaOW6sjM20G4+sn2xx
	 cIn3Z14eyz2nrMXisfdiZ47CRNJayVCOUDSxftissM4mSUuS9O78m4jxy92XMQ/aAt/Y9
	 ep7UBkwJ8x4eLJ+sO8+FVwrcBXstU50Z0kQnfodZt2FWuMQwVqLlXSKcpkBTPUZugEsrV
	 M/MDz0Hx+n3RuD8XvfXH3u3iG0BkWSgu0VFOcXm9dkzLQCgtH1fhoj6a5Ji0CNWh0Ew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797442340;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=2JnI8ORCt9ioR8YbhxUriUL4VJohqn51mvq7SGEhJkc=;
	b=tBCyWaS0ylhwBzUX8TCOQS74T+Q8H3fqteKInHHkcWh3HMVx7up2TwzbQZQ0K85id9r+
	 CNh3EZ3MSh5UQkWdItO6CftR/A1FKBsZLvXmv0X+3toE/VcnAuKJ82I9uZAbTuoQiVwd0
	 vpfSIx07YsuGGPKvsCuH7eooV69RfM+sHxzL4bzaQTXMBJx6234UUAS/kaYl9USNWbD/Z
	 YeWDKd9aOu7aMik6286Se+t3i6liRVduIJiekrfXDyOpKq1vRF7R889I9p1UE+1juQ+ao
	 FanmzTxgocbmhAzCqYP9cxSlrCGYX8qQwtTA2x5QYmkuRKOCGTlPmLuJ2eK8Jkp03Qg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=NtBGUV23;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 66E5D606A31D;
	Wed, 16 Dec 2026 17:32:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=NtBGUV23
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BD65E1F00936;
	Wed, 16 Dec 2026 17:32:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797442340;
	bh=2JnI8ORCt9ioR8YbhxUriUL4VJohqn51mvq7SGEhJkc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=NtBGUV23ZnWjcgUxB1SHUNSxx/dekobpG06g6gm+VLgYBJIgu58GKwJw8aRVhvn9G
	 OFHdpfpNFaTKGf6s+R7TtJOZHmhExZd57PCIkmsPJZdciHRE43gYHG/mifyqtdSCH7
	 HClC36UBonJKkHWNFLnBT2DJIjeBAttCPZ5PKNfw=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Yiyang Chen <chenyy23@mails.tsinghua.edu.cn>,
	Shung-Hsi Yu <shung-hsi.yu@suse.com>,
	Eduard Zingerman <eddyz87@gmail.com>
Subject: [PATCH 6.12 745/747] bpf: Simplify sanitize_err() signature
Date: Wed, 16 Dec 2026 15:53:35 +0100
Message-ID: <20261216145325.217085032@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145305.510565757@linuxfoundation.org>
References: <20261216145305.510565757@linuxfoundation.org>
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
@@ -13631,23 +13631,21 @@ static void sanitize_mark_insn_seen(stru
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
@@ -13833,7 +13831,7 @@ static int adjust_ptr_min_max_vals(struc
 		ret = sanitize_ptr_alu(env, insn, ptr_reg, off_reg, dst_reg,
 				       &info, false);
 		if (ret < 0)
-			return sanitize_err(env, insn, ret, off_reg, dst_reg);
+			return sanitize_err(env, insn, ret);
 	}
 
 	/*
@@ -13969,7 +13967,7 @@ static int adjust_ptr_min_max_vals(struc
 		ret = sanitize_ptr_alu(env, insn, dst_reg, off_reg, dst_reg,
 				       &info, true);
 		if (ret < 0)
-			return sanitize_err(env, insn, ret, off_reg, dst_reg);
+			return sanitize_err(env, insn, ret);
 	}
 
 	return 0;
@@ -14596,7 +14594,7 @@ static int adjust_scalar_min_max_vals(st
 	if (sanitize_needed(opcode)) {
 		ret = sanitize_val_alu(env, insn);
 		if (ret < 0)
-			return sanitize_err(env, insn, ret, NULL, NULL);
+			return sanitize_err(env, insn, ret);
 	}
 
 	/* Calculate sign/unsigned bounds and tnum for alu32 and alu64 bit ops.


