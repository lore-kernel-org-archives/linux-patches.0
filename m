Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796917699;
	b=a2HVCV74N/AojFLw7YKvUKjDaHIq6bdoPBptLtLYNmoOFPXV+ZzIDWDfD2RyohEs96GP
	 eDLqf6os2zlX47wAR0y1DVi9KX8Je86plXo3XNTP5KOypEi7f+UvalzHFxKR+O7ayFNUA
	 VTNS4wNNfG/mHOKFjlmqFbxXcgLoYJgHZ/PAey08r29UfTwo63SyoBlXBuLY5+w2ssT76
	 +VkhjjfiofPj2U+f8qSXk0nc03ar2k3JXEN0RxoodEKdQ+PnJtI/vh+UR7z04aQgGV3iG
	 c/s4YCZq8X76hpi5Qa9b7Xu2VHDl8SgkZawvL6RBzdLimY4/5o8Tc+MaPULGgqzbGUA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796917699;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=MVCHXiE4yDyOMeOZVvyog0+qThf6AjWh0+ZsnMaB+co=;
	b=Jtzn4omLcwZM934ceSkFOP2mhFlxVKz/2DaFywy8oYh7poKL9Ei/ygDTyDXRZVjXz/Ls
	 Vc24YB41mwKAhNxPkVpgedwSm7YKwY4xpemq3VrWPMuQntLCpBQ+uSLCXs1LOm7UNq1cQ
	 PDiXhh/xSVGdTHNiuZbGt890EDAb0LPhea14wtad36DOfcRQeAZkeNmrzjlWjyRE4yen0
	 z8jDYHfmovPQf6MFpSbpxbm9u8aOVTdabtUfseTcb3zPXjRdpjhHl11wxYkSWNvMt1itM
	 xWMZ4Sdb5jFT2f4SctYoxoGRzxOlMXh2UzjfBh7Ire6ecbX5Rob79gyFRSKUmW8J80g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=K44ky642;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5B56F606A31D;
	Thu, 10 Dec 2026 15:48:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=K44ky642
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6CAE71F0092B;
	Thu, 10 Dec 2026 15:48:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796917699;
	bh=MVCHXiE4yDyOMeOZVvyog0+qThf6AjWh0+ZsnMaB+co=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=K44ky6422upyO4ZN1OCC68ajrt2blIf0GbtPtgvm/zNbMGzgjlzI3YSeyKvPMZpM5
	 7pxETh/vf7nwbw0bLTBii/byFpKVTqEdBNHIxwKm6h/nBUI0oqlJg0XkW0ZEdqia59
	 ykTWiUDcRKy8pa0Cw8iJ8kT3k7xHRUt9KZzRk+MM=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Alexei Starovoitov <ast@kernel.org>,
	Anton Protopopov <a.s.protopopov@gmail.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1 323/443] bpf: Check that an extension fits the hook of its target
Date: Thu, 10 Dec 2026 14:38:46 +0100
Message-ID: <20261210134028.693350681@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134019.829754986@linuxfoundation.org>
References: <20261210134019.829754986@linuxfoundation.org>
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

6.1-stable review patch.  If anyone has any objections, please let me know.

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
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 kernel/bpf/syscall.c  | 30 ++++++++++++++++++++++++++++++
 kernel/bpf/verifier.c | 34 +++++++++++++++++++++++++---------
 2 files changed, 55 insertions(+), 9 deletions(-)

diff --git a/kernel/bpf/syscall.c b/kernel/bpf/syscall.c
index 05b7f13e57e5b..11e43fdd81b8a 100644
--- a/kernel/bpf/syscall.c
+++ b/kernel/bpf/syscall.c
@@ -3053,6 +3053,7 @@ static int bpf_tracing_prog_attach(struct bpf_prog *prog,
 	struct bpf_prog *tgt_prog = NULL;
 	struct bpf_trampoline *tr = NULL;
 	struct bpf_tracing_link *link;
+	enum bpf_cgroup_storage_type stype;
 	u64 key = 0;
 	int err;
 
@@ -3188,6 +3189,35 @@ static int bpf_tracing_prog_attach(struct bpf_prog *prog,
 		tr = prog->aux->dst_trampoline;
 		tgt_prog = prog->aux->dst_prog;
 	}
+	/* bpf_get_local_storage() returns the storage of the target */
+	if (prog->type == BPF_PROG_TYPE_EXT) {
+		for_each_cgroup_storage_type(stype) {
+			struct bpf_map *storage = prog->aux->cgroup_storage[stype];
+
+			if (storage && storage != tgt_prog->aux->cgroup_storage[stype]) {
+				err = -EINVAL;
+				goto out_unlock;
+			}
+		}
+	}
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
index 423f8134cd502..3194b8f67c691 100644
--- a/kernel/bpf/verifier.c
+++ b/kernel/bpf/verifier.c
@@ -15209,6 +15209,7 @@ int bpf_check_attach_target(struct bpf_verifier_log *log,
 	}
 	if (tgt_prog) {
 		struct bpf_prog_aux *aux = tgt_prog->aux;
+		enum bpf_cgroup_storage_type stype;
 
 		for (i = 0; i < aux->func_info_cnt; i++)
 			if (aux->func_info[i].type_id == btf_id) {
@@ -15231,6 +15232,16 @@ int bpf_check_attach_target(struct bpf_verifier_log *log,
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
@@ -15253,12 +15264,14 @@ int bpf_check_attach_target(struct bpf_verifier_log *log,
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
 			 * type except themselves. When extension program is
@@ -15272,7 +15285,7 @@ int bpf_check_attach_target(struct bpf_verifier_log *log,
 			 * reasonable stack size. Hence extending fentry is not
 			 * allowed.
 			 */
-			bpf_log(log, "Cannot extend fentry/fexit\n");
+			bpf_log(log, "Cannot extend tracing, LSM and struct_ops programs\n");
 			return -EINVAL;
 		}
 	} else {
@@ -15491,10 +15504,13 @@ static int check_attach_btf_id(struct bpf_verifier_env *env)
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
 		if (!bpf_iter_prog_supported(prog))
 			return -EINVAL;
 		return 0;
-- 
2.53.0



