Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796385147;
	b=vkYZmWt2WII2JeXlP+S1dSjr//5NiSvtYyfIJmu9x3rgPqptiAx5qpYizaENtoZchMRs
	 EEZSHNXm0EbKqoRhzAN7V/kaysa5enes2+XAGfGiSIZY1jTRwsjqFRyB8k+p9XPt5Nule
	 aooNONnBt0q5xnJOFpb+Nj6gxEkalIj6RD9J2pO1qv5aksSUQsxK4BljaE7A1bVuqJj7J
	 ew+YV/BTt1xuRSZj03SkxkBoUmOjqW2Gz0RcV22ne9b5LWjHVqCSfZhUJyRT4QkxTgWcb
	 dnfX0AbLTbDSRGoO9b1mVFKK3zoNXpeyRexzK9scdIdIYchzCeGmyIbM+t2/SmMex/g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796385147;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=jlemEY1HptE+MpgsGsed6mwd9F3Pcc9HpyUgs/BQXXM=;
	b=a2tdp7ouUG4jHfVtBTxyNNZeVv+gdmIvFFM7MvwD0EA7G86l1ZuRNjRUPj3qNEge/WvB
	 obSrjVlPCzyNNlNdsedSF8FdvNDKPOL7I7oCzJtZ2YqnSRhcDAIf6J9s1f2eypaQC/Gh8
	 RCcei39Uv1gRMnN8F/b6LtigKi34PnjyytaQuElOuE94Dmp1CkrrcSDzN4GQdeblTj4gJ
	 ARRWZRskrtNHCVID/mB/zB3F3SJEC17flvSLXBzxllVegn4lD46cK86d/YlyDDVI/9hV/
	 YYUD+QsYJx5qjkQLQzVBgUtDWFv8KnX8ja0rG4R+GSCsosikHixWN5bXMKLt4bAtQ6g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=1SEFxn9C;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DFE30606A32D;
	Fri,  4 Dec 2026 11:52:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=1SEFxn9C
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 59A841F000C2;
	Fri,  4 Dec 2026 11:52:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796385146;
	bh=jlemEY1HptE+MpgsGsed6mwd9F3Pcc9HpyUgs/BQXXM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=1SEFxn9CPjNxpOSeuVqAksRBXnSxNh3MHKtlt/SZqFE9h20cNquzV5sUvUIoRcNRU
	 Gxwr+W5SR9Wfr44m8w/2MwkA8THzbXifBP0H7Eagicq486DPsTABu6uVeSbfRmsD8M
	 yVLvlYisfRTutNxih8ZzxGRdgc6KpE8nNx7ETOnQ=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Woojin Ji <random6.xyz@gmail.com>,
	Alexei Starovoitov <ast@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6 0437/1167] bpf: Zero-extend the index in inlined bpf_get_func_arg()
Date: Fri,  4 Dec 2026 18:57:44 +0900
Message-ID: <20261204100713.399386771@linuxfoundation.org>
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

From: Woojin Ji <random6.xyz@gmail.com>

[ Upstream commit 1c1dda9ba9f3af9cd511a197dcc86de2465d8fe5 ]

bpf_get_func_arg() takes a u32 index, but the inlined expansion compared
only the low 32 bits of R2 with the argument count and then shifted the
full 64-bit register to compute the context address. R2 is ARG_ANYTHING,
so nothing guarantees that its upper bits are zero: an index of
1ULL << 32 passes the bounds check as index zero while the load is
performed at ctx + (1ULL << 35).

Shift the index as a 32-bit value. When the 32-bit bounds check passes,
the low 32 bits of R2 are below R0, and R0 is at most 255: the trampoline
arm masks the argument count with 0xFF and the raw_tp arm uses the BTF
argument count minus one, which the verifier caps at MAX_BPF_FUNC_ARGS.
The 3-bit shift therefore cannot overflow and it clears the upper bits of
the register. Widening the comparison instead would reject indices whose
low 32 bits are valid. The check itself is unchanged, so this cannot
change which programs are accepted, only the address that is computed.

Fixes: f92c1e183604 ("bpf: Add get_func_[arg|ret|arg_cnt] helpers")
Signed-off-by: Woojin Ji <random6.xyz@gmail.com>
Signed-off-by: Alexei Starovoitov <ast@kernel.org>
Link: https://patch.msgid.link/20261018-get-func-arg-v2-1-048848b3eddf@gmail.com
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 kernel/bpf/verifier.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/kernel/bpf/verifier.c b/kernel/bpf/verifier.c
index e39b28012a44f..8db60a01b5415 100644
--- a/kernel/bpf/verifier.c
+++ b/kernel/bpf/verifier.c
@@ -19802,7 +19802,7 @@ static int do_misc_fixups(struct bpf_verifier_env *env)
 			/* Load nr_args from ctx - 8 */
 			insn_buf[0] = BPF_LDX_MEM(BPF_DW, BPF_REG_0, BPF_REG_1, -8);
 			insn_buf[1] = BPF_JMP32_REG(BPF_JGE, BPF_REG_2, BPF_REG_0, 6);
-			insn_buf[2] = BPF_ALU64_IMM(BPF_LSH, BPF_REG_2, 3);
+			insn_buf[2] = BPF_ALU32_IMM(BPF_LSH, BPF_REG_2, 3);
 			insn_buf[3] = BPF_ALU64_REG(BPF_ADD, BPF_REG_2, BPF_REG_1);
 			insn_buf[4] = BPF_LDX_MEM(BPF_DW, BPF_REG_0, BPF_REG_2, 0);
 			insn_buf[5] = BPF_STX_MEM(BPF_DW, BPF_REG_3, BPF_REG_0, 0);
-- 
2.53.0



