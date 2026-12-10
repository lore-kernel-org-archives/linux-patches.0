Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796913124;
	b=Z/I+1sm0dqgu24cDChbZxkwnQ+jaEeZxPM8lb7ky49NBh09uxiYjRvYJrazdM3Y56N1f
	 cdshqS3Uc/oYt9DbehICu2eIWmlJjekQ7crInOf+4BxuiP2pTFskXMXDv2e7Jv6TKcF1/
	 8FLRrC8ev2N2N4NUypjXfooyTxLtVYJHbf/wNS2OiqvfRGO+mSNsPaHnu8xogDMaD07FG
	 qRRTCGJ8kjVv+aANdkNVX0VbgCSqTBVC5Wdyft7IElfcD3oyIwvHcsbgZI1KoJmWlOZg7
	 gk1poR14qRVIFg/38B8ZYNRqfn9bhvC1CNWnIc+4eqyVggMwljk5CZCTzPaKc+5iP8g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796913124;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=G7BJzv5I3/TBK7BI4wbiqquS3VDuIYNypxRWMl4N4Pw=;
	b=vDI4x8v2zUPmSWL5r50ZkCx1JLoAOnSglLaR4xnHMPv97eZmd4V13kMYV/5zt5NvYjCo
	 JPJ3OrjavPSK02vR4iZM8cju403lBeAV23hQGSGBiOkHbRb56EAw8pgs8FbCD350vrTC/
	 rhwL01x+eflLvfSje8zl8t2Pn/31HXGnw5afYRDmgHUzScvWKxYkg+PvF3bIlh3fYWxkc
	 pTHE7pl/nLgb3WOQLi+2r56Uacetb3/0NY/P5SZNPomcS/uIU1c/WJTs3WBH8KoyNdgYx
	 5ZYfAyHw1GM0DIztaFhEgYuDZwytKPl5ULYTSRqp7Y3gy+1j/qyAf01O9HjEV39luxA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=hc0ig3Vw;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 97AA7606A31A;
	Thu, 10 Dec 2026 14:32:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=hc0ig3Vw
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EAE161F0092B;
	Thu, 10 Dec 2026 14:32:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796913124;
	bh=G7BJzv5I3/TBK7BI4wbiqquS3VDuIYNypxRWMl4N4Pw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=hc0ig3Vw6+48CHJshftZ+Vk+m3N6p3tSChUDCArQSCWftyYa/NgHLBlcYFFj6/qHb
	 eDD6ZbHafET2lhlKV683Y1BZ7AchnUgka3ukhFhqpXXxRwDPOOKAwdQLhO85dWgZhU
	 kPvbcQR1hJWmOS3SqXX/u/ZuZV3Gim50SLPzG40g=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Alexei Starovoitov <ast@kernel.org>,
	Anton Protopopov <a.s.protopopov@gmail.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 403/588] bpf: Check that an extension fits the hook of its target
Date: Thu, 10 Dec 2026 14:37:55 +0100
Message-ID: <20261210134042.230062487@linuxfoundation.org>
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

[ Upstream commit f44d0e6a1d684167d4fc58d313077ba21ad6f301 ]

An extension runs in the hook of its target, and the checks for the hook
do not see it.

Tracing, LSM and struct_ops programs are checked against the BTF of
their hook. An extension takes the type of its target, but it has no
attach_btf and no st_ops, and attach_btf_id and the prototype are those
of the function that it replaces:

- tp_btf: it can read more arguments than the tracepoint has.
- LSM: the range of bpf_get_retval() and bpf_set_retval(), and the
  helpers that only some hooks have, are looked up by a wrong id.
- tp_btf and struct_ops: the load can oops.

fentry, fexit, fsession and iterators cannot be extended already. Refuse
the rest. freplace of global functions of tp_btf, fmod_ret and LSM
programs goes away. Targets of other types load with any
expected_attach_type. Do not take their extension for tp_btf or for an
iterator.

Some properties of a program are looked at when it is attached or run.
Nobody looks at those of an extension:

- bpf_get_local_storage() returns the storage of the attached program,
  the extension is verified against its own map.
- bpf_override_return() needs a function that allows error injection.
- skb->cb is saved, cleared and restored only for programs that access
  it.

Ask for the storage map of the target, at load and at attach. Refuse the
attach when the target does not call bpf_override_return() itself, or
does not access skb->cb. A tail call counts as an access to skb->cb.

Fixes: be8704ff07d2 ("bpf: Introduce dynamic program extensions")
Signed-off-by: Alexei Starovoitov <ast@kernel.org>
Acked-by: Anton Protopopov <a.s.protopopov@gmail.com>
Link: https://patch.msgid.link/20261125032938.670542-6-alexei.starovoitov@gmail.com
[ sashal: Resolved the conflict by dropping the tree's shorter FENTRY/FEXIT-only extension check in favor of upstream's TRACING/LSM/STRUCT_OPS rejection, since the multi and fsession attach types don't exist here. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 kernel/bpf/syscall.c  | 18 ++++++++++++++++++
 kernel/bpf/verifier.c | 34 +++++++++++++++++++++++++---------
 2 files changed, 43 insertions(+), 9 deletions(-)

diff --git a/kernel/bpf/syscall.c b/kernel/bpf/syscall.c
index c0901ade5b80c..61212c498f116 100644
--- a/kernel/bpf/syscall.c
+++ b/kernel/bpf/syscall.c
@@ -3741,6 +3741,24 @@ static int bpf_tracing_prog_attach(struct bpf_prog *prog,
 		err = -EINVAL;
 		goto out_unlock;
 	}
+	/* Where the return can be overridden is checked for the target only */
+	if (prog->type == BPF_PROG_TYPE_EXT &&
+	    prog->kprobe_override && !tgt_prog->kprobe_override) {
+		err = -EINVAL;
+		goto out_unlock;
+	}
+	/* bpf_prog_run_save_cb() and bpf_prog_run_clear_cb() look at the target only */
+	if (prog->type == BPF_PROG_TYPE_EXT &&
+	    (tgt_prog->type == BPF_PROG_TYPE_SOCKET_FILTER ||
+	     tgt_prog->type == BPF_PROG_TYPE_CGROUP_SKB ||
+	     tgt_prog->type == BPF_PROG_TYPE_LWT_IN ||
+	     tgt_prog->type == BPF_PROG_TYPE_LWT_OUT ||
+	     tgt_prog->type == BPF_PROG_TYPE_LWT_XMIT ||
+	     tgt_prog->type == BPF_PROG_TYPE_LWT_SEG6LOCAL) &&
+	    prog->cb_access && !tgt_prog->cb_access) {
+		err = -EINVAL;
+		goto out_unlock;
+	}
 	/*
 	 * The size of these contexts depends on what the program is attached
 	 * to, or run with. That is compared with max_ctx_offset of the program,
diff --git a/kernel/bpf/verifier.c b/kernel/bpf/verifier.c
index 60d998aa34366..54c8ca1ae52ee 100644
--- a/kernel/bpf/verifier.c
+++ b/kernel/bpf/verifier.c
@@ -24405,6 +24405,7 @@ int bpf_check_attach_target(struct bpf_verifier_log *log,
 	}
 	if (tgt_prog) {
 		struct bpf_prog_aux *aux = tgt_prog->aux;
+		enum bpf_cgroup_storage_type stype;
 		bool tgt_changes_pkt_data;
 		bool tgt_might_sleep;
 
@@ -24441,6 +24442,16 @@ int bpf_check_attach_target(struct bpf_verifier_log *log,
 					"Extension programs should be JITed\n");
 				return -EINVAL;
 			}
+			/* bpf_get_local_storage() returns the storage of the target */
+			for_each_cgroup_storage_type(stype) {
+				struct bpf_map *storage = prog->aux->cgroup_storage[stype];
+
+				if (storage && storage != aux->cgroup_storage[stype]) {
+					bpf_log(log,
+						"Extension program has another cgroup storage than original\n");
+					return -EINVAL;
+				}
+			}
 			/*
 			 * How much of the buffer of the tracepoint is used
 			 * is checked for the program that is attached to it.
@@ -24491,12 +24502,14 @@ int bpf_check_attach_target(struct bpf_verifier_log *log,
 			bpf_log(log, "Cannot recursively attach\n");
 			return -EINVAL;
 		}
-		if (tgt_prog->type == BPF_PROG_TYPE_TRACING &&
-		    prog_extension &&
-		    (tgt_prog->expected_attach_type == BPF_TRACE_FENTRY ||
-		     tgt_prog->expected_attach_type == BPF_TRACE_FEXIT)) {
-			/* Program extensions can extend all program types
-			 * except fentry/fexit. The reason is the following.
+		if (prog_extension &&
+		    (tgt_prog->type == BPF_PROG_TYPE_TRACING ||
+		     tgt_prog->type == BPF_PROG_TYPE_LSM ||
+		     tgt_prog->type == BPF_PROG_TYPE_STRUCT_OPS)) {
+			/*
+			 * These types are checked against the BTF of their hook,
+			 * and an extension has the BTF of its target instead.
+			 * There is one more reason for fentry/fexit.
 			 * The fentry/fexit programs are used for performance
 			 * analysis, stats and can be attached to any program
 			 * type. When extension program is replacing XDP function
@@ -24509,7 +24522,7 @@ int bpf_check_attach_target(struct bpf_verifier_log *log,
 			 * beyond reasonable stack size. Hence extending fentry
 			 * is not allowed.
 			 */
-			bpf_log(log, "Cannot extend fentry/fexit\n");
+			bpf_log(log, "Cannot extend tracing, LSM and struct_ops programs\n");
 			return -EINVAL;
 		}
 	} else {
@@ -24832,10 +24845,13 @@ static int check_attach_btf_id(struct bpf_verifier_env *env)
 		prog->aux->saved_dst_attach_type = tgt_prog->expected_attach_type;
 	}
 
-	if (prog->expected_attach_type == BPF_TRACE_RAW_TP) {
+	/* An extension has expected_attach_type of its target, it can be any value */
+	if (prog->type != BPF_PROG_TYPE_EXT &&
+	    prog->expected_attach_type == BPF_TRACE_RAW_TP) {
 		prog->aux->attach_btf_trace = true;
 		return 0;
-	} else if (prog->expected_attach_type == BPF_TRACE_ITER) {
+	} else if (prog->type != BPF_PROG_TYPE_EXT &&
+		   prog->expected_attach_type == BPF_TRACE_ITER) {
 		return bpf_iter_prog_supported(prog);
 	}
 
-- 
2.53.0



