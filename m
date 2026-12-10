Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796914937;
	b=N+CwnEBGxT5gQyPGEA5eq/sYwfAAeP6qPC+J+za2kVIVIx94nnZWDFICVgNgaIWR5+1r
	 mpVSduP43zouQl57ZkgseUJhV/JmEKJfMjIty3JTe0p/p0GIBQ4PpDA18DCfmKCLPDRhN
	 zqmQtzT6cRCgUmMoozoOvzFTPtBcCvxXwjYXgsDtTI3v/nNwSVRvA7PtADg7qgrVOjxNW
	 ppt6YlNxjbjUYf1qw4wlLIpXrnPNNrxJFUam83mFmg7UxUUuHW2oUdxqoEISG/lDZ2gyW
	 BSD4n+Jiftjd9fXHSmoFMalktTV/mVgYBxUbEKOU2pbRFGMKhVQAxK1v90SmQlhopPQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796914937;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=UOBO49scShe/XgindULxJKPWCXKym7touzIXsOscQEg=;
	b=FqORAtYZOuwqOIbBmQsTMyT+QguFo/7ww95NDvkNGzdzDR6BNApQDGCHl1UAW/tgPduZ
	 gpFyNTRPcfJ/ZjoBUeJWBZGU5JVNLYadT0+aBoQLtJTMXAJ4tXXCCFpyapYw3amkXQKu/
	 xv92fsbIAA5qcscLM4ATB7vdfeSdkRfr3j6XpgGByBWyoH4acv2HrcAZ1Xh6Y12c/nzP8
	 aF+qZ+ZKLSSmNzkfOXoYkrGx1La853xKBhUmFIu5nkU3y6g/0B1/WIjz2ILrudTst9P88
	 8HPva8Gtu/kYEJ7GfLYRvfIADU8lbUVWMBTkKZ6groWqNsxEzhJE9cNNOQV+1WuKAPg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=rjYRlAZs;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 83E8C606A69E;
	Thu, 10 Dec 2026 15:02:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=rjYRlAZs
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DA2DE1F00A12;
	Thu, 10 Dec 2026 15:02:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796914937;
	bh=UOBO49scShe/XgindULxJKPWCXKym7touzIXsOscQEg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=rjYRlAZsmRasijNmI8u3W8a3X4G/htdtp6CoMbRmQKg2ITYr5ts8L6kAgOFGu8Pk6
	 ERHX1sbC3jVk/0Qq6zPoNQufu5/0HWEZ4/GRZ/pxGmamKGhpaH8ZacHNjQu4vtKJ7K
	 9QWX0njZagpAWfBqaSrcn1MG2hDuED4Hw8qSMY/0=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Alexei Starovoitov <ast@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12 446/592] bpf: Take the attach type of the target for tail calls of an extension
Date: Thu, 10 Dec 2026 14:38:37 +0100
Message-ID: <20261210134043.567251701@linuxfoundation.org>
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

[ Upstream commit 3d6d222bb9794a054188e9304b5c5f0c30a83063 ]

A prog array compares expected_attach_type. It is 0 for an extension at
the time of the check, so the extension can call programs that were
checked for another attach type, and cannot share an array with its
target. Take the attach type of the target.

Fixes: 4540aed51b12 ("bpf: Enforce expected_attach_type for tailcall compatibility")
Signed-off-by: Alexei Starovoitov <ast@kernel.org>
Link: https://patch.msgid.link/20261125032938.670542-7-alexei.starovoitov@gmail.com
[ sashal: Adjusted the patch context in __bpf_prog_map_compatible() to account for missing sleepable bookkeeping. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 kernel/bpf/core.c | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/kernel/bpf/core.c b/kernel/bpf/core.c
index d478e8e298a29..f8290f914390b 100644
--- a/kernel/bpf/core.c
+++ b/kernel/bpf/core.c
@@ -2399,6 +2399,7 @@ static unsigned int __bpf_prog_ret0_warn(const void *ctx,
 static bool __bpf_prog_map_compatible(struct bpf_map *map,
 				      const struct bpf_prog *fp)
 {
+	enum bpf_attach_type attach_type = fp->expected_attach_type;
 	enum bpf_prog_type prog_type = resolve_prog_type(fp);
 	struct bpf_prog_aux *aux = fp->aux;
 	enum bpf_cgroup_storage_type i;
@@ -2408,6 +2409,9 @@ static bool __bpf_prog_map_compatible(struct bpf_map *map,
 	if (fp->kprobe_override)
 		return ret;
 
+	if (fp->type == BPF_PROG_TYPE_EXT)
+		attach_type = aux->saved_dst_attach_type;
+
 	spin_lock(&map->owner_lock);
 	/* There's no owner yet where we could check for compatibility. */
 	if (!map->owner) {
@@ -2417,7 +2421,7 @@ static bool __bpf_prog_map_compatible(struct bpf_map *map,
 		map->owner->type  = prog_type;
 		map->owner->jited = fp->jited;
 		map->owner->xdp_has_frags = aux->xdp_has_frags;
-		map->owner->expected_attach_type = fp->expected_attach_type;
+		map->owner->expected_attach_type = attach_type;
 		map->owner->attach_func_proto = aux->attach_func_proto;
 		for_each_cgroup_storage_type(i) {
 			map->owner->storage_cookie[i] =
@@ -2431,7 +2435,7 @@ static bool __bpf_prog_map_compatible(struct bpf_map *map,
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



