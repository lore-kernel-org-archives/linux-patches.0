Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796914940;
	b=wPgTb2SJ64hG04xW0CagJb/fHLvQT0Yi8ucdhFCEs0gxRDS4a1Gf7AuoHarLlxJGIWQ0
	 3yFnHYP4ql2TLQAYinb4LRWkwQaA8d2ClVsKUd9aXkYWr6tqVr1dG7B9cdKck1jNcMjYp
	 Tr45J7JkrEUXrL41n0Ac5vVr1G8pOsgiEFObpFGPybfL+2WCIl35iS3SCuGQEH2Ergx0D
	 th64aSYv1XUlBEnLbJt+/AwraUSWew3NpQygMOnMVjx4rDGCtzKB7ScCtAwYRJBv8/ym4
	 69wEmSotvvc3cKN5zsNpZNgBxaEIC0dfXTW2UkqCwc9u0bRkpmbyNAkcOzXzaAMZo6g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796914940;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=b1m1JJowzyUuTywymbuO6al7gC4bOoJWu5lT13XJSE4=;
	b=ME6DLj7zn52yGXl2Va+P32yC710X832/eEOplq0tcpTunZX0vGmcxwqYLrpn4DLrjg2I
	 BAhB/wNXPujkkZCtHyhO0f2i/SRhqmk6mToU0LtGjSVpw0sJW58H0ANiRnKlf9fDZ8AdH
	 RXM76YGD8X7EWFTO/xwfjBAwGso5nt7VCBywCdeOXEWe5xf1woCPebMnEUHFrBsEW8O6L
	 VMJb69xe/kvHZ6hIQhZCTdaSC0hOxulgDOQY+O8MrWNSOIqUHzhslB/Q9QAj97wNPT94R
	 ILORJRI3wJtZwWgBNt6QS8w8eef9pTh6Fc1eDaZnT1cQ/VhWiogXpFn9/fgSEiaIhfw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=QgK0Otup;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 50952606A330;
	Thu, 10 Dec 2026 15:02:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=QgK0Otup
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9AB881F00936;
	Thu, 10 Dec 2026 15:02:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796914940;
	bh=b1m1JJowzyUuTywymbuO6al7gC4bOoJWu5lT13XJSE4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=QgK0OtupmwqD2RnzFwaNwHEKrQAyKT8PJIvXhe2WFJHM5TevFKQadpkdLUZl7dhNy
	 kqQjIDvKCeFCy48888MnZn7J7d6eaH7ZuIJLPyitqCLqn2STXHS6boM5VJtXC6qt+T
	 KPNsQr93RZ+hbjaa/CoQ2DmmnQQDWqRphs/WZoEU=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Alexei Starovoitov <ast@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12 447/592] bpf: Compare what a hook tells next to its prototype at tail calls
Date: Thu, 10 Dec 2026 14:38:38 +0100
Message-ID: <20261210134043.595605215@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134032.263532301@linuxfoundation.org>
References: <20261210134032.263532301@linuxfoundation.org>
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
[ sashal: Placed the st_ops and hook_key comparisons after xdp_has_frags because the sleepable comparison was absent. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 include/linux/bpf.h   |  4 ++++
 include/linux/btf.h   |  1 +
 kernel/bpf/btf.c      | 10 ++++++++++
 kernel/bpf/core.c     | 20 ++++++++++++++++++--
 kernel/bpf/verifier.c |  2 ++
 5 files changed, 35 insertions(+), 2 deletions(-)

diff --git a/include/linux/bpf.h b/include/linux/bpf.h
index bdb15adc7d9c8..34a0e4c0ec60d 100644
--- a/include/linux/bpf.h
+++ b/include/linux/bpf.h
@@ -281,7 +281,9 @@ struct bpf_map_owner {
 	bool xdp_has_frags;
 	u64 storage_cookie[MAX_BPF_CGROUP_STORAGE_TYPE];
 	const struct btf_type *attach_func_proto;
+	const struct bpf_struct_ops *st_ops;
 	enum bpf_attach_type expected_attach_type;
+	u64 hook_key;
 };
 
 struct bpf_map {
@@ -1508,6 +1510,7 @@ struct bpf_prog_aux {
 	struct mutex dst_mutex; /* protects dst_* pointers below, *after* prog becomes visible */
 	struct bpf_prog *dst_prog;
 	struct bpf_trampoline *dst_trampoline;
+	enum bpf_prog_type saved_dst_ctx_type;
 	enum bpf_prog_type saved_dst_prog_type;
 	enum bpf_attach_type saved_dst_attach_type;
 	bool verifier_zext; /* Zero extensions has been inserted by verifier. */
@@ -1540,6 +1543,7 @@ struct bpf_prog_aux {
 #endif
 	struct bpf_ksym ksym;
 	const struct bpf_prog_ops *ops;
+	const struct bpf_struct_ops *st_ops;
 	struct bpf_map **used_maps;
 	struct mutex used_maps_mutex; /* mutex for used_maps and used_map_cnt */
 	struct btf_mod_pair *used_btfs;
diff --git a/include/linux/btf.h b/include/linux/btf.h
index e473bbfe41286..435efcd2f703f 100644
--- a/include/linux/btf.h
+++ b/include/linux/btf.h
@@ -138,6 +138,7 @@ struct btf_struct_metas {
 extern const struct file_operations btf_fops;
 
 const char *btf_get_name(const struct btf *btf);
+u64 btf_raw_tp_null_mask(const struct bpf_prog *prog);
 void btf_get(struct btf *btf);
 void btf_put(struct btf *btf);
 const struct btf_header *btf_header(const struct btf *btf);
diff --git a/kernel/bpf/btf.c b/kernel/bpf/btf.c
index 12354e9a66456..414b91fd1c75a 100644
--- a/kernel/bpf/btf.c
+++ b/kernel/bpf/btf.c
@@ -6620,6 +6620,16 @@ static const struct bpf_raw_tp_null_args raw_tp_null_args[] = {
 	{ "bpf_testmod_test_read", 0x0 },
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
index f8290f914390b..f51f5fb88f93d 100644
--- a/kernel/bpf/core.c
+++ b/kernel/bpf/core.c
@@ -2396,6 +2396,18 @@ static unsigned int __bpf_prog_ret0_warn(const void *ctx,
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
@@ -2403,8 +2415,8 @@ static bool __bpf_prog_map_compatible(struct bpf_map *map,
 	enum bpf_prog_type prog_type = resolve_prog_type(fp);
 	struct bpf_prog_aux *aux = fp->aux;
 	enum bpf_cgroup_storage_type i;
+	u64 cookie, hook_key = bpf_prog_hook_key(fp);
 	bool ret = false;
-	u64 cookie;
 
 	if (fp->kprobe_override)
 		return ret;
@@ -2423,6 +2435,8 @@ static bool __bpf_prog_map_compatible(struct bpf_map *map,
 		map->owner->xdp_has_frags = aux->xdp_has_frags;
 		map->owner->expected_attach_type = attach_type;
 		map->owner->attach_func_proto = aux->attach_func_proto;
+		map->owner->st_ops = aux->st_ops;
+		map->owner->hook_key = hook_key;
 		for_each_cgroup_storage_type(i) {
 			map->owner->storage_cookie[i] =
 				aux->cgroup_storage[i] ?
@@ -2432,7 +2446,9 @@ static bool __bpf_prog_map_compatible(struct bpf_map *map,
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
index 80fbe48502587..dc682c80346a5 100644
--- a/kernel/bpf/verifier.c
+++ b/kernel/bpf/verifier.c
@@ -22634,6 +22634,7 @@ static int check_struct_ops_btf_id(struct bpf_verifier_env *env)
 	prog->aux->ctx_arg_info_size =
 		st_ops_desc->arg_info[member_idx].cnt;
 
+	prog->aux->st_ops = st_ops;
 	prog->aux->attach_func_proto = func_proto;
 	prog->aux->attach_func_name = mname;
 	env->ops = st_ops->verifier_ops;
@@ -23150,6 +23151,7 @@ static int check_attach_btf_id(struct bpf_verifier_env *env)
 	prog->aux->mod = tgt_info.tgt_mod;
 
 	if (tgt_prog) {
+		prog->aux->saved_dst_ctx_type = resolve_prog_type(tgt_prog);
 		prog->aux->saved_dst_prog_type = tgt_prog->type;
 		prog->aux->saved_dst_attach_type = tgt_prog->expected_attach_type;
 	}
-- 
2.53.0



