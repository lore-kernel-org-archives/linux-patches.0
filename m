Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796913178;
	b=HtJZWKH20OMAiw7/TtmtBAgGXNAxpy2bBFLt1aMRRkMQD59IpaN9xR+2EuYqhcEsmkxZ
	 VuhwII3J8EcNDEGLD0UBByZSZ6vaAE8ZumM+DVbOVnufBq3+8Ak+hns7erL0rW91zGUi4
	 gXdy32nlRmJw8D22huJcKn1Hnud5E7B4jZbYNCrJPkdKYO+Vr/R2TI1oKGvHQy2phaDkJ
	 ViuZ63PM/3Uiv9eqMolD0SqVDCpOfQYGq7AwszVnrzGnUxgmeF2Tq/2EWpd169UrWF5yk
	 EvUBUzJmPylHIPYFwUgnvSlAj9kdYEJq5BbwtXTLbWGG0X3tBywrEodej/K0b2e0r1Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796913178;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=sBPR5E/UvsAfUWzAl8ALl/iKEQD9rPNhIgnJaCT2/bg=;
	b=E2sRuO+xk6etsOPW04JxdLteedbzHvdnyS3fs13mlDshIDML9IVoV4tSOyLlACMq5aCs
	 9vp3hrqyURNZtCJL9YZahzCZoblITkez75yqoPy4gUaPOHkawaaThpQMITrChgXQ9RFuJ
	 YNw8d/hvRBdXws0IMbsENekechLUnx6nLQJHkWFL/3UKKHCwd9RQlk/QWQlFqnVC5lYmD
	 qRtcddtt0rUgWpfNTCvQzx5Ui8uGMh8UYo6Mu4ckVBSxgxFryw3hadFTgq3zrwN+8bi5P
	 JBoqO+9GIH0qf3DalALSWL/Z0rGGahTalLHXaHckkDQf0qAi1E0l9oHHgfyaroY3SoA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="Jj7T/PN3";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 08BCD606A32E;
	Thu, 10 Dec 2026 14:32:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Jj7T/PN3
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5D25D1F00A06;
	Thu, 10 Dec 2026 14:32:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796913177;
	bh=sBPR5E/UvsAfUWzAl8ALl/iKEQD9rPNhIgnJaCT2/bg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Jj7T/PN3Le5/XuxWosN1W20QMmYpbmbtX9KyGBUWqE4RN4ftDXZB4rXqwYFVNhggm
	 32yJ7ppoo+BJ5RxCzt/JncEK4nDlu4gmyCm0HRjq9MgHaqlEzT/4X3C3pgE7Ao4z0u
	 WyTV4SAauAX8KX9dPP74OE7UTlqgJOQzvuKwa/+4=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Luis Gerhorst <luis.gerhorst@fau.de>,
	Alexei Starovoitov <ast@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 420/588] bpf: Emit nospec after calls and atomics that write to the stack
Date: Thu, 10 Dec 2026 14:38:12 +0100
Message-ID: <20261210134042.635108118@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134031.977578958@linuxfoundation.org>
References: <20261210134031.977578958@linuxfoundation.org>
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

[ Upstream commit 1879b5e505de97e250bb2d7e6914fbdf4032e15b ]

check_stack_write_fixed_off() sets nospec_result for BPF_ATOMIC insns
and for calls of helpers and kfuncs too. do_check() ends a speculative
path there, but bpf_convert_ctx_accesses() emits the nospec only after
BPF_MEM stores.

Later passes rewrite a call and need its aux data. Put the nospec in
front of the next insn.

Fixes: d6f1c85f2253 ("bpf: Fall back to nospec for Spectre v1")
Fixes: 880442305a39 ("bpf: Introduce load-acquire and store-release instructions")
Suggested-by: Luis Gerhorst <luis.gerhorst@fau.de>
Signed-off-by: Alexei Starovoitov <ast@kernel.org>
Acked-by: Luis Gerhorst <luis.gerhorst@fau.de>
Link: https://patch.msgid.link/20261126033816.4124847-5-alexei.starovoitov@gmail.com
[ sashal: Ported the three hunks from bpf_convert_ctx_accesses() in fixups.c to convert_ctx_accesses() in verifier.c, and dropped the ptr_type context line that this tree's loop doesn't have. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 kernel/bpf/verifier.c | 11 +++++++++--
 1 file changed, 9 insertions(+), 2 deletions(-)

diff --git a/kernel/bpf/verifier.c b/kernel/bpf/verifier.c
index fb24eb21526bd..77ea753482b36 100644
--- a/kernel/bpf/verifier.c
+++ b/kernel/bpf/verifier.c
@@ -22010,6 +22010,7 @@ static int convert_ctx_accesses(struct bpf_verifier_env *env)
 	const int insn_cnt = env->prog->len;
 	struct bpf_insn *epilogue_buf = env->epilogue_buf;
 	struct bpf_insn *insn_buf = env->insn_buf;
+	bool nospec, nospec_next = false;
 	struct bpf_insn *insn;
 	u32 target_size, size_default, off;
 	struct bpf_prog *new_prog;
@@ -22078,8 +22079,13 @@ static int convert_ctx_accesses(struct bpf_verifier_env *env)
 		bpf_convert_ctx_access_t convert_ctx_access;
 		u8 mode;
 
-		if (env->insn_aux_data[i + delta].nospec) {
-			WARN_ON_ONCE(env->insn_aux_data[i + delta].alu_state);
+		/* A call or an atomic gets its nospec in front of the next insn */
+		nospec = env->insn_aux_data[i + delta].nospec;
+		WARN_ON_ONCE(nospec && env->insn_aux_data[i + delta].alu_state);
+		nospec |= nospec_next;
+		nospec_next = env->insn_aux_data[i + delta].nospec_result;
+
+		if (nospec) {
 			struct bpf_insn *patch = insn_buf;
 
 			*patch++ = BPF_ST_NOSPEC();
@@ -22171,6 +22177,7 @@ static int convert_ctx_accesses(struct bpf_verifier_env *env)
 			delta    += cnt - 1;
 			env->prog = new_prog;
 			insn      = new_prog->insnsi + i + delta;
+			nospec_next = false;
 			continue;
 		}
 
-- 
2.53.0



