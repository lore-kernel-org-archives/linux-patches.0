Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796913136;
	b=018Msa1+OBBYj+L6NaNhQVKzc3EGlyUEdjmXGbT7/w4QettY0n2okWVgYiij/F/Ni/0l
	 bka35DbBF3QJg2cEC25mNL+Dc50Y9KV9o9MAWSk2hr1XjiXTtjDmAvsUlNA3QPZBfQE8w
	 UBmecIWGgI6l2C/BWkSBp5rI2PV9qxiKSHlGC4LFri9Cgj0U3iOIyW5ZW73p8aveYar04
	 pJOKlUc7RsBrMd7tAmUlrc2vsMtOBI1fPWExrRH8e1uBt9HSQH6awmlbSlRLMbWZM1kU1
	 LRe2a05bdeEsOiBseGQEInZrim4NcvkBcvZ4Nl8SK2kDkkLkjiqGdAkyfmLpqIj2/XA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796913136;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=jw4Y9UwxX88SZQuhM052dn6MsAs+1bLjAxJ9WkmmW9I=;
	b=VEv2rINN7zhDrqP3MoW7sZuDdRV1l/L+sTVtXLIlTN9stSjXXrXb/EaCVanR2rWf4hYJ
	 tpxNSlxxZWsYy//k62TSJHmFHeHRKJ0VsXiy7cpgEWvAlAybgwhSPBOALnGBMMhRYDd9w
	 888vD5UZrh4/VrpNXt1Q6jfsVHsjvCHzMDKIWYuKI7UDu6Xp9erwrzPn0jdltobGllNkt
	 pcd3u4guluBKSkdTnfjsuc2PaUPvzggIZKsEBubBWiyTZmRSk826fcxkPe+b6etw4eIvZ
	 zx1L5mx3YOH7WVCCWOXtAhp/V8nm7qkdamXE2HMHn9FyNNN98h+ZXrh01YByPqhs0lg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=GzJzzNtL;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E8C2B606A31D;
	Thu, 10 Dec 2026 14:32:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=GzJzzNtL
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 470861F00A1B;
	Thu, 10 Dec 2026 14:32:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796913135;
	bh=jw4Y9UwxX88SZQuhM052dn6MsAs+1bLjAxJ9WkmmW9I=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=GzJzzNtLU/DTNAifBNPYMdwGEVUMoP34fSXkeKnvotH12AhLEWEV0GRJ7NF9sgkZ3
	 cpAl56grwIXAdEp+Qj9EqNuben9MtEIDKHhzHZ983hO5jRZnZ48TiU/ttYO/z1NZWy
	 tUWidNWVeVw8C+AXYYz6uyn/6Ou0rJfG57HTfArg=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Alexei Starovoitov <ast@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 407/588] bpf: Take the attach type of the target for tail calls of an extension
Date: Thu, 10 Dec 2026 14:37:59 +0100
Message-ID: <20261210134042.322904555@linuxfoundation.org>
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

[ Upstream commit 3d6d222bb9794a054188e9304b5c5f0c30a83063 ]

A prog array compares expected_attach_type. It is 0 for an extension at
the time of the check, so the extension can call programs that were
checked for another attach type, and cannot share an array with its
target. Take the attach type of the target.

Fixes: 4540aed51b12 ("bpf: Enforce expected_attach_type for tailcall compatibility")
Signed-off-by: Alexei Starovoitov <ast@kernel.org>
Link: https://patch.msgid.link/20261125032938.670542-7-alexei.starovoitov@gmail.com
[ sashal: Dropped the context lines for the missing map->owner->sleepable assignment and comparison, which this tree lacks, and applied only the attach_type changes. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 kernel/bpf/core.c | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/kernel/bpf/core.c b/kernel/bpf/core.c
index f6caaa1014e3e..11b80b0d3aa8d 100644
--- a/kernel/bpf/core.c
+++ b/kernel/bpf/core.c
@@ -2434,6 +2434,7 @@ static unsigned int __bpf_prog_ret0_warn(const void *ctx,
 static bool __bpf_prog_map_compatible(struct bpf_map *map,
 				      const struct bpf_prog *fp)
 {
+	enum bpf_attach_type attach_type = fp->expected_attach_type;
 	enum bpf_prog_type prog_type = resolve_prog_type(fp);
 	struct bpf_prog_aux *aux = fp->aux;
 	enum bpf_cgroup_storage_type i;
@@ -2443,6 +2444,9 @@ static bool __bpf_prog_map_compatible(struct bpf_map *map,
 	if (fp->kprobe_override)
 		return ret;
 
+	if (fp->type == BPF_PROG_TYPE_EXT)
+		attach_type = aux->saved_dst_attach_type;
+
 	spin_lock(&map->owner_lock);
 	/* There's no owner yet where we could check for compatibility. */
 	if (!map->owner) {
@@ -2452,7 +2456,7 @@ static bool __bpf_prog_map_compatible(struct bpf_map *map,
 		map->owner->type  = prog_type;
 		map->owner->jited = fp->jited;
 		map->owner->xdp_has_frags = aux->xdp_has_frags;
-		map->owner->expected_attach_type = fp->expected_attach_type;
+		map->owner->expected_attach_type = attach_type;
 		map->owner->attach_func_proto = aux->attach_func_proto;
 		for_each_cgroup_storage_type(i) {
 			map->owner->storage_cookie[i] =
@@ -2466,7 +2470,7 @@ static bool __bpf_prog_map_compatible(struct bpf_map *map,
 		      map->owner->xdp_has_frags == aux->xdp_has_frags;
 		if (ret &&
 		    map->map_type == BPF_MAP_TYPE_PROG_ARRAY &&
-		    map->owner->expected_attach_type != fp->expected_attach_type)
+		    map->owner->expected_attach_type != attach_type)
 			ret = false;
 		for_each_cgroup_storage_type(i) {
 			if (!ret)
-- 
2.53.0



