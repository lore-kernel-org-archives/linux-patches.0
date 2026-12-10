Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796916437;
	b=fi036PrqkbTk6x+mlNJs6uBkVPhlZjc0dlOcvQ8Hhhf2qH4FtN076jpwA7uMm45PKLq5
	 ICuvV4/uH8lJdmE8RpuTrcmjylR11NIp1tCTSWoudsPFdHhs49hhl6IrQl2FecXvMiN6C
	 KXjta1WpZomNu0DdNjJp8rjSQjP5T58XFFLFXCKroKOZctIglK3MerYOAEMHqHZznM6Ke
	 QMoNaUOVfQeOnaIiP6FkgvEDd/WEbhwgUQPfuod3dW0sKz7UWY+1+HYvXZvvCrX0Ra9EH
	 lCCWsf9qI3f9ANdLImCLVMCZ83u97MgI5E/Vtg8TdOfFvHw8mxKUKhOItdEnDzmHkMA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796916437;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=IXg3PL32tw52nQADmqGi1FZTICTWPGL/yoL3jMG5TZY=;
	b=pIfhSMFI4+aAbDxb248qQfBPi042Q/hJGFzkPI3KOYnGIIvwM6Xjd+1+3868rBIIHEXb
	 YOZevHgXT/O7mYmzjbH4l4J5ZTzanldN9EMfmaQ4UeA4pT/cM4gbqrZJk2kpP/pOiSack
	 Cv9LrA/PrWNcfCLJezDeFxcwMaS0mQLENHMirc8Rju+92Bd/MjojV7Yr65EmlUM70yVBE
	 7/jIudpAFpas2GZf7hMcadT4hHHDSNr19pFojQdnfpvwgfOpbUiF7ADT2VnV8GkgFl2Yy
	 Ygzmr9w+WzwCzPA+YAt+y4GDv7Xs8ny4VsajJPkiA4Gl9HZu3YaxzxdimMgtc8NU5Yg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=SLu6sCb2;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8570A606A31A;
	Thu, 10 Dec 2026 15:27:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=SLu6sCb2
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D55ED1F0092B;
	Thu, 10 Dec 2026 15:27:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796916437;
	bh=IXg3PL32tw52nQADmqGi1FZTICTWPGL/yoL3jMG5TZY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=SLu6sCb2hZYqxvidqCkFvExp4gHZRIVHVIrdRgQOVBcxZePA7jOgwEv/K+AhGwgF0
	 qndTBt0jn3RoNdhP3qVAqHxnnXOGzg7jotLEeiumhOkX3l+febh/3E1SYUhZgYEbQg
	 SjPXZ0u+hC4p/WKF2Ih5cTHPmLP4v3iwcSw0iAVU=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Alexei Starovoitov <ast@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6 375/502] bpf: Take the attach type of the target for tail calls of an extension
Date: Thu, 10 Dec 2026 14:38:43 +0100
Message-ID: <20261210134033.108040352@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134023.102649807@linuxfoundation.org>
References: <20261210134023.102649807@linuxfoundation.org>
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

From: Alexei Starovoitov <ast@kernel.org>

[ Upstream commit 3d6d222bb9794a054188e9304b5c5f0c30a83063 ]

A prog array compares expected_attach_type. It is 0 for an extension at
the time of the check, so the extension can call programs that were
checked for another attach type, and cannot share an array with its
target. Take the attach type of the target.

Fixes: 4540aed51b12 ("bpf: Enforce expected_attach_type for tailcall compatibility")
Signed-off-by: Alexei Starovoitov <ast@kernel.org>
Link: https://patch.msgid.link/20261125032938.670542-7-alexei.starovoitov@gmail.com
[ sashal: Adjusted the hunk context in __bpf_prog_map_compatible() because the adjacent sleepable checks are absent. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 kernel/bpf/core.c | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/kernel/bpf/core.c b/kernel/bpf/core.c
index 87ce54a81dceb..908e81b077771 100644
--- a/kernel/bpf/core.c
+++ b/kernel/bpf/core.c
@@ -2327,6 +2327,7 @@ static unsigned int __bpf_prog_ret0_warn(const void *ctx,
 static bool __bpf_prog_map_compatible(struct bpf_map *map,
 				      const struct bpf_prog *fp)
 {
+	enum bpf_attach_type attach_type = fp->expected_attach_type;
 	enum bpf_prog_type prog_type = resolve_prog_type(fp);
 	struct bpf_prog_aux *aux = fp->aux;
 	enum bpf_cgroup_storage_type i;
@@ -2336,6 +2337,9 @@ static bool __bpf_prog_map_compatible(struct bpf_map *map,
 	if (fp->kprobe_override)
 		return ret;
 
+	if (fp->type == BPF_PROG_TYPE_EXT)
+		attach_type = aux->saved_dst_attach_type;
+
 	spin_lock(&map->owner_lock);
 	/* There's no owner yet where we could check for compatibility. */
 	if (!map->owner) {
@@ -2345,7 +2349,7 @@ static bool __bpf_prog_map_compatible(struct bpf_map *map,
 		map->owner->type  = prog_type;
 		map->owner->jited = fp->jited;
 		map->owner->xdp_has_frags = aux->xdp_has_frags;
-		map->owner->expected_attach_type = fp->expected_attach_type;
+		map->owner->expected_attach_type = attach_type;
 		map->owner->attach_func_proto = aux->attach_func_proto;
 		for_each_cgroup_storage_type(i) {
 			map->owner->storage_cookie[i] =
@@ -2359,7 +2363,7 @@ static bool __bpf_prog_map_compatible(struct bpf_map *map,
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



