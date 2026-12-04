Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796379332;
	b=jTb6RgQ5pXuRa4vH6UHJenfE/vPXbdM+lloFzuBe8N7CgBUxbBPSbd3WWB9sIwIuSaPR
	 RlGgfM3zy7u9+qkeUDJuobZyU2MojGwoixbdhDJEVelEqEIZdpPNdRu36VBZtH282ra8Y
	 3Gt+zNUzsltj1Xg/zXeudd2dja8dDMXD0aJS+pUFdc3oK1dzVjbha+03/WTcsGeCRO842
	 lJaBp47h33/9DNgch9uT8ks5SR9T/8kJ0/HSMInb1hzwwyptVNASSOaa23TqpoLv/Gvc7
	 6k43bj5GiHKTJ8fG6aFN6GukfMjFpaOHSnE75I76X4raaFUI2Rx9qe96aF+RQxXQOHw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796379332;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=exFY+APR48ZxjAlW/uY1IPhcfmzszODismU0Ajeiawo=;
	b=gQmV1wRAfsdRyY61ws+hBu6eo6+GkK2kvIReobuNuzs+F+13PHZnyLV5aT7eUo9GGzXy
	 aAUA7qm8+di0DNiXJxdp0jsx9oBk29kLgTP4zZydJWVlQcNTVP88d8rsAiB+LtEVPe11M
	 Nu0Fft8T1qdqqN/vBTmLqcSO4UvfFUrphTArdDzN7M5DwlJB+TYHo5Am64b2lZUTIRSqp
	 j9XV0sbQd/N4KRVO1uEI0yJPnKShtH8+N4EKrn4oDPftncBdf9bH0zap9akTQMRYN5nQR
	 fQVBCWqIRNuLfnzYuXJ6XSOlRKFAHfleNSnhltW8FjYi53XTwYjs40k2+SO10a1MObA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=pSaEFDDb;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8DA2A606A322;
	Fri,  4 Dec 2026 10:15:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=pSaEFDDb
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 056EA1F000C2;
	Fri,  4 Dec 2026 10:15:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796379332;
	bh=exFY+APR48ZxjAlW/uY1IPhcfmzszODismU0Ajeiawo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=pSaEFDDb4MvuEgFUawi63daZxNwZ2kLNk0KT+rQKXoJjPIA/gflcabpE6QpC/yzm6
	 juoio4SVn2H5kxXccdNnferQLB4+vNp0LLjuiIorIcdTFesDqBNSJ2Bs6jCvSNA90f
	 ZuwFr6ffo27Tmsge+9ndlkCI3WOaBzPhV5qVuSME=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Leon Hwang <leon.hwang@linux.dev>,
	Kumar Kartikeya Dwivedi <memxor@gmail.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 016/703] bpf: Disallow interpreter fallback for arena-related insns
Date: Fri,  4 Dec 2026 18:58:35 +0900
Message-ID: <20261204100627.983554343@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100627.522266145@linuxfoundation.org>
References: <20261204100627.522266145@linuxfoundation.org>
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

From: Leon Hwang <leon.hwang@linux.dev>

[ Upstream commit 34746b5a84ec37c0ea2bf6808c65c5ed8790eb51 ]

Since the interpreter does not support the arena-related insns,
interpreter fallback should not be allowed for these insns in
core.c::__bpf_prog_select_runtime().

Currently, when the interpreter executes the arena ST/LDX/STX insns,
it would hit the BUG_ON() in ___bpf_prog_run() at run time.

[    2.579196] BPF interpreter: unknown opcode a2 (imm: 0x0)
[    2.579998] ------------[ cut here ]------------
[    2.580652] kernel BUG at kernel/bpf/core.c:2349!
[    2.581314] Oops: invalid opcode: 0000 [#1] SMP PTI

Set jit_required as true when arena map is used in the prog to disallow
interpreter fallback for arena-related insns.

Fixes: 6082b6c328b5 ("bpf: Recognize addr_space_cast instruction in the verifier.")
Signed-off-by: Leon Hwang <leon.hwang@linux.dev>
Link: https://lore.kernel.org/bpf/20260715141122.15783-2-leon.hwang@linux.dev
Signed-off-by: Kumar Kartikeya Dwivedi <memxor@gmail.com>
Signed-off-by: Leon Hwang <leon.hwang@linux.dev>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 kernel/bpf/verifier.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/kernel/bpf/verifier.c b/kernel/bpf/verifier.c
index d62d844ae3f86..ec862cd11942b 100644
--- a/kernel/bpf/verifier.c
+++ b/kernel/bpf/verifier.c
@@ -21172,6 +21172,7 @@ static int check_map_prog_compatibility(struct bpf_verifier_env *env,
 			return -EOPNOTSUPP;
 		}
 		env->prog->aux->arena = (void *)map;
+		env->prog->jit_required = true;
 		if (!bpf_arena_get_user_vm_start(env->prog->aux->arena)) {
 			verbose(env, "arena's user address must be set via map_extra or mmap()\n");
 			return -EINVAL;
-- 
2.53.0



