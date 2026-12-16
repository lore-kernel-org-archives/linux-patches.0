Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797442943;
	b=TlVmjn8qkKqN9QrBiu2MDQdT0og0KnB2d0BUm9HZEBSAu/CzFeR3sm9Ipe0o1rcLLD5v
	 KeaBQV3k72J/yz/0Raatfs+MGYh0EuFZpkeRpf2cvpYA9UlS+zFX210LmvzF6rq71LX63
	 wk3p0dA5HmjxtyeyDegxh8p4nClfvJ/w9yU/f8mX9cxyGz6zhZnI2BdbQjolmarmR/8ac
	 fwF9K0Tgcpi+SsG6NoJetGpsK1qUsfglX4VcBgC9Rn0Q8qJsCrBCbSAy6Ny6IE4O1Sbhq
	 JnSdWMsgwEHPWpjPRG8jYR5aYyOYzZFdMiogCHvXVDLmJVCIjp5kZ3yavn4mrJlncyQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797442943;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=15gfCsLX61lBhrKnq40pa5wY6mMm4qQFHPjBvv7Zro0=;
	b=FBY1RsCXSHT9IRqnAzt/Nb38gzCciZm6k8ZyUBG7/d7L0uk75TXU1zBruqqy2uxLx5Q/
	 TvMm6ViFiQeJLnDcl4g5XmfSqG0+C1gPiiHBpFgMDAEkVskI+1KvNlf9OnSJTKr+2GkUV
	 9ZNTbh7A0vJSquXQ0qLCxEX4tCo+g4yvWrKBr4Ri+ts/Xi8kd6z/wGCM3XlTPwuBySACd
	 xc37w2LcoZ3quf6R++vj4HW1500RvscPKCyHZmPclVuQWr20yaSPuPsokLExKGcbCtTnq
	 cD94ivS0EKawDCeyef3kibwxn513QvrHbIIW9077qJ0tArI/K3M3jFmUCWxyFt8soGQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=fEWqYV2n;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 96B41606A31D;
	Wed, 16 Dec 2026 17:42:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=fEWqYV2n
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A41A51F00936;
	Wed, 16 Dec 2026 17:42:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797442943;
	bh=15gfCsLX61lBhrKnq40pa5wY6mMm4qQFHPjBvv7Zro0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=fEWqYV2nNoKsVz6IcPHxnC8ajbO4NVHNx3NYvY2/YlFajVyV7VOTpkcZ3intq2oho
	 JRxjGcEXfu7Hox1PIfZRE4HAmY+qIZYQWnC7umMYjGqAbRdY5jqz9vV69deXxUXaU1
	 nNkJjxbVYuZMV2y0ODaV31zYqcFIK3Pi84BtWB5w=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	zeroday zhao <zerodayzhao@tencent.com>,
	Henry Martin <bsdhenrymartin@gmail.com>,
	Alexei Starovoitov <ast@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6 199/631] bpf: Fix verifier model mismatch on __sk_buff.remote_port narrow read
Date: Wed, 16 Dec 2026 15:46:15 +0100
Message-ID: <20261216145259.432099077@linuxfoundation.org>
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
index 2052cb58dd2d0..ff75aace30218 100644
--- a/net/core/filter.c
+++ b/net/core/filter.c
@@ -9979,13 +9979,19 @@ static u32 bpf_convert_ctx_access(enum bpf_access_type type,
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



