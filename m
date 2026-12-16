Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797440968;
	b=crYZU1ruWnt/biZEqxmbzdAG46WdFUvhFamGvHl1J/LoOdmsTMwsbl+Qj6JpVOdChbPa
	 AfwmsSRJ2GuL0eMy6AKhZFoZJvVHtpCVqE3CdoGR/NdWYphoo/kuQMQbE5nGZiv+SxkGg
	 f3AGYNns89AybLIgkoXNytEZMC6uhH/BVhp5LUeaqusWlhcFzgr2X6vFgCEAAs35biHjJ
	 iWHkr7cYGaVST0hUHhcIIfvzCileIXDigV2XLZC0sWqpltblCxNI/wgWBYsequ8348Slv
	 H+VsP80nGK5wAia1IEcVUpdkCZ3HBRRXfpjBpXOn0JghGLRFug/kEcMTBJ/SHrIwIFg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797440968;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=r/CZr5+MJr2IBT69l4Oepvu71FWXFB10PoSg5jYids8=;
	b=aKM7lPE+PPNLaMUvlmbevHOxIEq7en10xrRjytCclYp9Thb+Aha07L1Foqn1yogytq3I
	 tX7fDi4nu69wS9pnh0mJlwOYi4je9ChImDL99xmHYm8jBvrLHBP1K1ub3fEU8vkcCspWy
	 T4iYrRU4mTWywCFfgUz9hh2O8WBW6/JTxePD7qRiLQl+0TR/IWkW9R7bfqJ8NREcJqN4W
	 bAIhqeSWy0vvnQ9jwu0bNcjxL6DtvQGPaa4MsR1VmkSnRHnZ860lpHjb5x/p4c1Smt9/I
	 tahc/KkUaP9MUNKC64IYpKZgpvvh+DEpr9pfR6A3e2G7rFcHgkPP1z9O6wnhxMOljkQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=j4cUel8w;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 792E6606A320;
	Wed, 16 Dec 2026 17:09:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=j4cUel8w
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C7B391F01562;
	Wed, 16 Dec 2026 17:09:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797440968;
	bh=r/CZr5+MJr2IBT69l4Oepvu71FWXFB10PoSg5jYids8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=j4cUel8wTy6UoJOJI405VQRmwsSkMYHipYvMQVteTDtZY0RfRSEOV1YpIFXbut/lS
	 NfdkINGku79GcjMr6k1ZYeDkhCpLsmpkXJbVXhb+CQaV/15OMQBxtBr1Iqi7pUqfG6
	 +LYAE3uFM5rGLREMpowYBg/gcFUrdNKm9iYbi/0A=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	zeroday zhao <zerodayzhao@tencent.com>,
	Henry Martin <bsdhenrymartin@gmail.com>,
	Alexei Starovoitov <ast@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12 256/747] bpf: Fix verifier model mismatch on __sk_buff.remote_port narrow read
Date: Wed, 16 Dec 2026 15:45:26 +0100
Message-ID: <20261216145312.776655615@linuxfoundation.org>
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

From: Henry Martin <bsdhenrymartin@gmail.com>

[ Upstream commit 4722bac72de6f220e3e89fad04588ce606d49e6e ]

On little endian, the ctx access conversion for __sk_buff.remote_port
loads the 16-bit skc_dport and shifts it left by 16, producing a
4-byte value of up to 0xffff0000.  It reports its width through
bpf_target_off() as 2, the member size.

A 2-byte read is a narrower load of this 4-byte ctx field, but the
fixup pass only masks the result when the access size is smaller
than the reported width, so the masking is skipped.  The verifier
models the register as [0, 0xffff] while the runtime value is
[0, 0xffff0000].  Arithmetic the verifier folds to a constant can
therefore take any 16-bit port value at runtime, enabling
out-of-bounds reads and writes relative to map values.

Report the real produced width (4) so the fixup pass applies the
usual RSH/AND masking to narrow reads.  Full 4-byte reads are
unaffected.

Fixes: 8a31db5615667 ("bpf: add access to sock fields and pkt data from sk_skb programs")
Reported-by: zeroday zhao <zerodayzhao@tencent.com>
Signed-off-by: Henry Martin <bsdhenrymartin@gmail.com>
Signed-off-by: Alexei Starovoitov <ast@kernel.org>
Link: https://patch.msgid.link/20261105060331.1912252-1-bsdhenrymartin@gmail.com
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 net/core/filter.c | 12 +++++++++---
 1 file changed, 9 insertions(+), 3 deletions(-)

diff --git a/net/core/filter.c b/net/core/filter.c
index 8d82e68b49bc3..6541fc7360a48 100644
--- a/net/core/filter.c
+++ b/net/core/filter.c
@@ -10049,13 +10049,19 @@ static u32 bpf_convert_ctx_access(enum bpf_access_type type,
 	case offsetof(struct __sk_buff, remote_port):
 		BUILD_BUG_ON(sizeof_field(struct sock_common, skc_dport) != 2);
 
+		/*
+		 * The converted value is 4 bytes wide, not 2: on little
+		 * endian the 16-bit port is shifted into the high half.
+		 * Don't use bpf_target_off() here, it would report the
+		 * member size and the narrow-load masking in the fixup
+		 * pass would be skipped.
+		 */
+		*target_size = 4;
 		*insn++ = BPF_LDX_MEM(BPF_FIELD_SIZEOF(struct sk_buff, sk),
 				      si->dst_reg, si->src_reg,
 				      offsetof(struct sk_buff, sk));
 		*insn++ = BPF_LDX_MEM(BPF_H, si->dst_reg, si->dst_reg,
-				      bpf_target_off(struct sock_common,
-						     skc_dport,
-						     2, target_size));
+				      offsetof(struct sock_common, skc_dport));
 #ifndef __BIG_ENDIAN_BITFIELD
 		*insn++ = BPF_ALU32_IMM(BPF_LSH, si->dst_reg, 16);
 #endif
-- 
2.53.0



