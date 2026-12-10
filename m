Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796913127;
	b=d4x9giIYeFxJRug7WYEV3AQjb/6j6MFKRACxiT65DVNSe5ToPPEsFuxOlGTm4yZPD8Rm
	 jxP2uJ1MvoaBFB1GGBvCQO5UwDXwqYcb0cT9lUJ4IZcJbGS19/fSrSapGLIYAe0yTN6lq
	 WSMvXopb7ihyjYaWLPADdlSSMGh51+2I1Wb+amntH0YiKwhOcnaJl7oacklTfQn4CqIiE
	 +YzBmPvdCkQrjZJ9I2IPJqmHVOlhavgLJ8+SMgwU26rc+WJAuOMkJis19zpe6D7oNVfoJ
	 LbyZ0t97c9dPRv31VRWQPE/UciZGZQaWfStY03UrnDYOVUmU5AdwvQUOFDE0coVlzrg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796913127;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=4vX6I82eiuZ3nx5HC0Kkk9Pv6zYv7XsArH9lOw3zTH0=;
	b=T7yQsXAjybomqNAc+jsTe11d7A8UaygHXzfDQwnpySJqoSgnamuYOaMyNDnn3RXDa6f2
	 VIhT4czBGpEOvL6yu2FyXgnOFQ/vsfv3KtKJTs5Fm0UL1z05v1mVRvI7Q6WI52bQWGZHY
	 CGDLJ1F96STJ/S9c+cEbfpJku93mZub/XFQK+laXqLPc4i6ER7XXBJrvhNwDZUloo5ZRi
	 Ru/MCO82MqD4ozRkXaikdx0bML3IQTxAIlfBw/MHpEff59jArA0WRN8gx3CUHR4eMaCuf
	 n5jNBntTXkGbY+TjjTJIABJ6Hr58ByHXda5Xx02rYHRtq/taHOJh6yNiZ650FGYvWAQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=h9AiItDn;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 53F84606A31A;
	Thu, 10 Dec 2026 14:32:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=h9AiItDn
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A9B061F0092B;
	Thu, 10 Dec 2026 14:32:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796913127;
	bh=4vX6I82eiuZ3nx5HC0Kkk9Pv6zYv7XsArH9lOw3zTH0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=h9AiItDngBHLbzOWEQmUUb9hkgqMqyn4t+ADULq/laPiKUbl1OZdsQVFzpEN5MaHT
	 7ffZLlWzc5kNGnV1tRL/A8RoeSpB97Sr1wgSRr3+2pVXi+5rXmBVPf1Pv3gmZoHaFh
	 4zfsVi/qY+TzJNDmy5pkwwxls6oiAgd2HeXfaLLc=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Anton Protopopov <a.s.protopopov@gmail.com>,
	Eduard Zingerman <eddyz87@gmail.com>,
	Alexei Starovoitov <ast@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 404/588] bpf: save the start of functions in bpf_prog_aux
Date: Thu, 10 Dec 2026 14:37:56 +0100
Message-ID: <20261210134042.254179679@linuxfoundation.org>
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

From: Anton Protopopov <a.s.protopopov@gmail.com>

[ Upstream commit f7d72d0b3f438b881dba16c7c00493f16e41a821 ]

Introduce a new subprog_start field in bpf_prog_aux. This field may
be used by JIT compilers wanting to know the real absolute xlated
offset of the function being jitted. The func_info[func_id] may have
served this purpose, but func_info may be NULL, so JIT compilers
can't rely on it.

Signed-off-by: Anton Protopopov <a.s.protopopov@gmail.com>
Acked-by: Eduard Zingerman <eddyz87@gmail.com>
Link: https://lore.kernel.org/r/20251019202145.3944697-3-a.s.protopopov@gmail.com
Signed-off-by: Alexei Starovoitov <ast@kernel.org>
Stable-dep-of: 3d6d222bb979 ("bpf: Take the attach type of the target for tail calls of an extension")
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 include/linux/bpf.h   | 1 +
 kernel/bpf/verifier.c | 1 +
 2 files changed, 2 insertions(+)

diff --git a/include/linux/bpf.h b/include/linux/bpf.h
index ca45adf8ddd8e..d5b8d5c8de432 100644
--- a/include/linux/bpf.h
+++ b/include/linux/bpf.h
@@ -1613,6 +1613,7 @@ struct bpf_prog_aux {
 	u32 ctx_arg_info_size;
 	u32 max_rdonly_access;
 	u32 max_rdwr_access;
+	u32 subprog_start;
 	struct btf *attach_btf;
 	struct bpf_ctx_arg_aux *ctx_arg_info;
 	void __percpu *priv_stack_ptr;
diff --git a/kernel/bpf/verifier.c b/kernel/bpf/verifier.c
index 54c8ca1ae52ee..172558dd3c28a 100644
--- a/kernel/bpf/verifier.c
+++ b/kernel/bpf/verifier.c
@@ -22359,6 +22359,7 @@ static int jit_subprogs(struct bpf_verifier_env *env)
 		func[i]->aux->func_idx = i;
 		/* Below members will be freed only at prog->aux */
 		func[i]->aux->btf = prog->aux->btf;
+		func[i]->aux->subprog_start = subprog_start;
 		func[i]->aux->func_info = prog->aux->func_info;
 		func[i]->aux->func_info_cnt = prog->aux->func_info_cnt;
 		func[i]->aux->poke_tab = prog->aux->poke_tab;
-- 
2.53.0



