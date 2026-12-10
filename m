Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796917702;
	b=R7+ov1CMj5/+by0j+FtZfzD3Ty1ooKlJpkqASXDLVOO68xnZZg9CKkNq9qHMv3sQsaGC
	 OCmSHBB/IRrmEZUkdKbzFO3+gGx1uMGa5EMW3BgkexTTTe/ult4B/129YyJpPTXSl061o
	 m0uFjfNRb023hf/ZgEDJmme422ohGaMOCP5/Q4hZPdrLVfh0eae2GORzxZo7eCT8guQNp
	 HCL/AQpUADWutvYCisKkmYcQhKrIY2roa+GEIe+eg2y4cVd/+BmmpGWQ2EYnoBwh8PNeP
	 cd7P2QPEBBpwJS223HmsEb5kG8n7aH6c5A53s0TIJjOlqn4kbpL6P2u5vDv8Wc06WhQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796917702;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=HyUM8wa4ehKNl7yGrLIUQd3MIFOdfW/ud5AKTTAQ/k8=;
	b=01SQf46hY3ro/ylt0WSgBn7cme277yPND5vRKIxMtHX06QotM9471aBfK59bS7VQmKGR
	 Wl45av2tujNUrBnAHHx6dsvLIGKVXLuaFVWxJAOohvifTCY/uwRKfVIpNSc+6Pb2SMw12
	 tfvDQT31D6pjj9oV2fhTwlKWIMYTWdFkMSyRZcJyheHnOMjEmVk8/mXeBKyEhYVmXU/Hx
	 HwHK4IUQwKKPwLX6T6dwYwTEKsbIsuMsTEc3+baB+93N1buHYHmngubiF1BM0vqylHOvM
	 vEEx81UJseU8N9cQJ9+0FED6AK/g9t9DzaJvtwLHw4Yr1eLD3imVRoCVEJtIH6y/uFw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=ahaMjrUH;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E87FB606A31A;
	Thu, 10 Dec 2026 15:48:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=ahaMjrUH
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 463531F00936;
	Thu, 10 Dec 2026 15:48:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796917701;
	bh=HyUM8wa4ehKNl7yGrLIUQd3MIFOdfW/ud5AKTTAQ/k8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=ahaMjrUH6WST424mgdzRG1XcgqCM7A6+j+v3s+9d5UvOVVlLsn174CsEwiv7g/H3E
	 Zg/A4qd3bX3erHc/yu6GN6+j7oGngKFbLW0whJYdzH6/7o1fhZC5zF616PbmixMYGh
	 VUYtfaqTFkiPGpZ0JjXyjwOI51RNSF0LanH8SOSU=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Alexei Starovoitov <ast@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1 324/443] bpf: Take the attach type of the target for tail calls of an extension
Date: Thu, 10 Dec 2026 14:38:47 +0100
Message-ID: <20261210134028.720867823@linuxfoundation.org>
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

[ Upstream commit 3d6d222bb9794a054188e9304b5c5f0c30a83063 ]

A prog array compares expected_attach_type. It is 0 for an extension at
the time of the check, so the extension can call programs that were
checked for another attach type, and cannot share an array with its
target. Take the attach type of the target.

Fixes: 4540aed51b12 ("bpf: Enforce expected_attach_type for tailcall compatibility")
Signed-off-by: Alexei Starovoitov <ast@kernel.org>
Link: https://patch.msgid.link/20261125032938.670542-7-alexei.starovoitov@gmail.com
[ sashal: Added a local attach_type variable (overridden by saved_dst_attach_type for EXT progs) in bpf_prog_map_compatible(), whose older name and missing sleepable context differ from upstream. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 kernel/bpf/core.c | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/kernel/bpf/core.c b/kernel/bpf/core.c
index 3470ec89042eb..2db67625234cc 100644
--- a/kernel/bpf/core.c
+++ b/kernel/bpf/core.c
@@ -2178,6 +2178,7 @@ static unsigned int __bpf_prog_ret0_warn(const void *ctx,
 bool bpf_prog_map_compatible(struct bpf_map *map,
 			     const struct bpf_prog *fp)
 {
+	enum bpf_attach_type attach_type = fp->expected_attach_type;
 	enum bpf_prog_type prog_type = resolve_prog_type(fp);
 	struct bpf_prog_aux *aux = fp->aux;
 	enum bpf_cgroup_storage_type i;
@@ -2187,6 +2188,9 @@ bool bpf_prog_map_compatible(struct bpf_map *map,
 	if (fp->kprobe_override)
 		return ret;
 
+	if (fp->type == BPF_PROG_TYPE_EXT)
+		attach_type = aux->saved_dst_attach_type;
+
 	spin_lock(&map->owner_lock);
 	/* There's no owner yet where we could check for compatibility. */
 	if (!map->owner) {
@@ -2196,7 +2200,7 @@ bool bpf_prog_map_compatible(struct bpf_map *map,
 		map->owner->type  = prog_type;
 		map->owner->jited = fp->jited;
 		map->owner->xdp_has_frags = aux->xdp_has_frags;
-		map->owner->expected_attach_type = fp->expected_attach_type;
+		map->owner->expected_attach_type = attach_type;
 		map->owner->attach_func_proto = aux->attach_func_proto;
 		for_each_cgroup_storage_type(i) {
 			map->owner->storage_cookie[i] =
@@ -2210,7 +2214,7 @@ bool bpf_prog_map_compatible(struct bpf_map *map,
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



