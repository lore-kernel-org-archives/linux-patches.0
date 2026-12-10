Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796913139;
	b=CiYYJLAI7YiaN/5Bm/tSUxj/hRAWz8WPP3z240rj81x5TYMNmIKRVgjNXsoct/Dnsu6c
	 ws+XNjoPjxJyAwklIxGsVJmFPIclTYmsbftp3Gl1JuzzTwVxqGmdtiHLeg3PXAdyk+B3z
	 Ds6H4v2Ef7lHDPsEZ10IPWxN3i3lEse00fHpKWuRBfRXlmZqucscaPErzbJul5hezjN8Z
	 VRFnvEChtmS1y9xZLtlFAh1pWpH3JquRzLTTb2BQdlFr3dnN+lheDHN1H7mfaoeWMNDPU
	 Hba/IvzkRrTVrbyf1/CMeoWwjRrZLPE2Y0NCDHCatNvTqKQjH74zebekT4ZQc6ZGVBQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796913139;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Yy05qGE1IGQfutO785o2H7WBAxMXhUcAHN7/cTqp6tI=;
	b=EyaY9kQLaZJellsumfPx3gyXsUKy1hQ5H3/skwj0iOyoAPgHXyFj0pQq5crDjOS9k5e4
	 /oLrQUHLv7pa7Dhkp1D5kVcAcaUmgJfDKjmarADts4bKGWLqXpeanAjlGJbIzjQsBa6zL
	 L13u7wI6uR0vt5KX1YNzcHMO9iR+2N6YDFbLRJv78gDoCGPwwVYo17pkTjnL/nMasn5NW
	 fPx2lf4GJgDV14+rv9xSjfGxQ10m5RYHieMLR/HpQGC5F6ayZFCUsc25K0QZbi6WOjaAt
	 eTSYMFCPiegf2CUuZRgJAXP176W997fRFncwHEh6G72GOLchk5qEJgv7RZ4loQ+0X6A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=2bYS3wgR;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 17F51606A325;
	Thu, 10 Dec 2026 14:32:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=2bYS3wgR
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2033A1F00936;
	Thu, 10 Dec 2026 14:32:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796913138;
	bh=Yy05qGE1IGQfutO785o2H7WBAxMXhUcAHN7/cTqp6tI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=2bYS3wgRVPW6jHymjUrTvE5Tzxm2BBeK3ms/l/O23jDrmP6d5lNIaM4oaWoxjQBOZ
	 ZZkwbJLMUQQVyOgnYgTbpGPU3C2VuI2ouI0KZDG78OPb/RKjtC9mejj33i684iNWzC
	 RsfCT9lmjsV4Jjv0/lTpwJ51Yx/6xpXSVfxhl5qc=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Alexei Starovoitov <ast@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 408/588] bpf: Compare what a hook tells next to its prototype at tail calls
Date: Thu, 10 Dec 2026 14:38:00 +0100
Message-ID: <20261210134042.346665346@linuxfoundation.org>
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

[ Upstream commit 98ff9cff0b94050d0404e1c5bee717ab3423a2d4 ]

Hooks of one prototype differ in what the verifier assumes:

- struct_ops: two structs can have the same index and prototype of
  a member. Nullable and referenced arguments, filters of kfuncs and
  the prologue belong to the struct.
- tp_btf: which arguments can be NULL.
- LSM and iterators: what is trusted, helpers, kfuncs, return values.
- A tracer of a program: the context of the target.

Compare that. Tracepoints that agree, and tracers of kernel functions,
share a prog array as before. Two LSM hooks cannot.

Fixes: 28ead3eaabc1 ("bpf: Prevent tail call between progs attached to different hooks")
Signed-off-by: Alexei Starovoitov <ast@kernel.org>
Link: https://patch.msgid.link/20261125032938.670542-8-alexei.starovoitov@gmail.com
[ sashal: Dropped the sleepable comparison and the syscall.c hunk, and set saved_dst_ctx_type in check_attach_btf_id() next to the other saved_dst_* fields. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 include/linux/bpf.h   |  3 +++
 include/linux/btf.h   |  1 +
 kernel/bpf/btf.c      | 10 ++++++++++
 kernel/bpf/core.c     | 20 ++++++++++++++++++--
 kernel/bpf/verifier.c |  1 +
 5 files changed, 33 insertions(+), 2 deletions(-)

diff --git a/include/linux/bpf.h b/include/linux/bpf.h
index 337f65a6473fe..551c36576ee9b 100644
--- a/include/linux/bpf.h
+++ b/include/linux/bpf.h
@@ -289,7 +289,9 @@ struct bpf_map_owner {
 	bool xdp_has_frags;
 	u64 storage_cookie[MAX_BPF_CGROUP_STORAGE_TYPE];
 	const struct btf_type *attach_func_proto;
+	const struct bpf_struct_ops *st_ops;
 	enum bpf_attach_type expected_attach_type;
+	u64 hook_key;
 };
 
 struct bpf_map {
@@ -1620,6 +1622,7 @@ struct bpf_prog_aux {
 	struct mutex dst_mutex; /* protects dst_* pointers below, *after* prog becomes visible */
 	struct bpf_prog *dst_prog;
 	struct bpf_trampoline *dst_trampoline;
+	enum bpf_prog_type saved_dst_ctx_type;
 	enum bpf_prog_type saved_dst_prog_type;
 	enum bpf_attach_type saved_dst_attach_type;
 	bool verifier_zext; /* Zero extensions has been inserted by verifier. */
diff --git a/include/linux/btf.h b/include/linux/btf.h
index f06976ffb63f9..e40ebfee13f10 100644
--- a/include/linux/btf.h
+++ b/include/linux/btf.h
@@ -142,6 +142,7 @@ struct btf_struct_metas {
 extern const struct file_operations btf_fops;
 
 const char *btf_get_name(const struct btf *btf);
+u64 btf_raw_tp_null_mask(const struct bpf_prog *prog);
 void btf_get(struct btf *btf);
 void btf_put(struct btf *btf);
 const struct btf_header *btf_header(const struct btf *btf);
diff --git a/kernel/bpf/btf.c b/kernel/bpf/btf.c
index 907e6388813e5..79212c0ddc082 100644
--- a/kernel/bpf/btf.c
+++ b/kernel/bpf/btf.c
@@ -6764,6 +6764,16 @@ static const struct bpf_raw_tp_null_args raw_tp_null_args[] = {
 	{ "amdtp_packet", 0x100 },
 };
 
+u64 btf_raw_tp_null_mask(const struct bpf_prog *prog)
+{
+	int i;
+
+	for (i = 0; i < ARRAY_SIZE(raw_tp_null_args); i++)
+		if (!strcmp(prog->aux->attach_func_name, raw_tp_null_args[i].func))
+			return raw_tp_null_args[i].mask;
+	return btf_is_module(prog->aux->attach_btf) ? U64_MAX : 0;
+}
+
 bool btf_ctx_access(int off, int size, enum bpf_access_type type,
 		    const struct bpf_prog *prog,
 		    struct bpf_insn_access_aux *info)
diff --git a/kernel/bpf/core.c b/kernel/bpf/core.c
index 11b80b0d3aa8d..6489b09e40710 100644
--- a/kernel/bpf/core.c
+++ b/kernel/bpf/core.c
@@ -2431,6 +2431,18 @@ static unsigned int __bpf_prog_ret0_warn(const void *ctx,
 	return 0;
 }
 
+/* What the verifier took from the hook, next to its prototype */
+static u64 bpf_prog_hook_key(const struct bpf_prog *fp)
+{
+	if (IS_ENABLED(CONFIG_BPF_SYSCALL) && fp->aux->attach_btf_trace)
+		return btf_raw_tp_null_mask(fp);
+	if (fp->type == BPF_PROG_TYPE_TRACING && fp->expected_attach_type != BPF_TRACE_ITER)
+		return fp->aux->saved_dst_ctx_type;
+	if (fp->type == BPF_PROG_TYPE_TRACING || fp->type == BPF_PROG_TYPE_LSM)
+		return fp->aux->attach_btf_id;
+	return 0;
+}
+
 static bool __bpf_prog_map_compatible(struct bpf_map *map,
 				      const struct bpf_prog *fp)
 {
@@ -2438,8 +2450,8 @@ static bool __bpf_prog_map_compatible(struct bpf_map *map,
 	enum bpf_prog_type prog_type = resolve_prog_type(fp);
 	struct bpf_prog_aux *aux = fp->aux;
 	enum bpf_cgroup_storage_type i;
+	u64 cookie, hook_key = bpf_prog_hook_key(fp);
 	bool ret = false;
-	u64 cookie;
 
 	if (fp->kprobe_override)
 		return ret;
@@ -2458,6 +2470,8 @@ static bool __bpf_prog_map_compatible(struct bpf_map *map,
 		map->owner->xdp_has_frags = aux->xdp_has_frags;
 		map->owner->expected_attach_type = attach_type;
 		map->owner->attach_func_proto = aux->attach_func_proto;
+		map->owner->st_ops = aux->st_ops;
+		map->owner->hook_key = hook_key;
 		for_each_cgroup_storage_type(i) {
 			map->owner->storage_cookie[i] =
 				aux->cgroup_storage[i] ?
@@ -2467,7 +2481,9 @@ static bool __bpf_prog_map_compatible(struct bpf_map *map,
 	} else {
 		ret = map->owner->type  == prog_type &&
 		      map->owner->jited == fp->jited &&
-		      map->owner->xdp_has_frags == aux->xdp_has_frags;
+		      map->owner->xdp_has_frags == aux->xdp_has_frags &&
+		      map->owner->st_ops == aux->st_ops &&
+		      map->owner->hook_key == hook_key;
 		if (ret &&
 		    map->map_type == BPF_MAP_TYPE_PROG_ARRAY &&
 		    map->owner->expected_attach_type != attach_type)
diff --git a/kernel/bpf/verifier.c b/kernel/bpf/verifier.c
index 9b077a48b332b..0d0c5a8e36d88 100644
--- a/kernel/bpf/verifier.c
+++ b/kernel/bpf/verifier.c
@@ -24859,6 +24859,7 @@ static int check_attach_btf_id(struct bpf_verifier_env *env)
 	prog->aux->mod = tgt_info.tgt_mod;
 
 	if (tgt_prog) {
+		prog->aux->saved_dst_ctx_type = resolve_prog_type(tgt_prog);
 		prog->aux->saved_dst_prog_type = tgt_prog->type;
 		prog->aux->saved_dst_attach_type = tgt_prog->expected_attach_type;
 	}
-- 
2.53.0



