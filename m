Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797440965;
	b=dSCwWnZNqKyfMtHcv0U/S7OHg3KoddwNy/3npMv7vlS7TQXVtdeey1H16xxucQsS3RYF
	 VJ48kuQWf87v9wV0W03qOVfy3cHSu1WdZ+vIb05DypLtyuZ9bvbD2uQDyvItPZnVwklin
	 kO3n2CVgixnjEVPqnNv3AgPv5Ww+FduZl2PYkJCgDOW1pUcAhSGoSA/tpdaGgMvusUcIb
	 bpqqd5XWpaGIJXqaTgNx4nepRUKQNseF7EpsZ8eUnwOmQ+zQ4oLu5n+ZT9C4dm7jFN3Kn
	 i1vg/xljg4/pBCJmwwo04sOXPmOCjJkse+3CLHt/B4jAwaAXK9QFIRMbzyAPit+OCsg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797440965;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=c4FTmqOVZ1Z0Jx4ynLLw5axiMzIbvjRjRv130eVmN9w=;
	b=hCkOz327Nwv+Aoyyw4qoCMaSf8lXzrHGX9D4RwBm0drRG6BdgF39L66n4ybh1FSsZh/H
	 N4NCovwkiSF6bAQtUMdcXPXNSiC0C2MQjDQvA7JGWZttmpaN4Jk62/e7bHj6Jgk60UIVL
	 +EKZVr8xsddx/NBsdXJkRNKEujCwVpJ06BUPN9+8HrXRoe3mN6XcQzGsMbAIENELORuco
	 9lPn2+PENy/YY2s0geNyJ7H+ItY8sTiu1wYnKAZvzB1UB1kVQYy215/npNqflbUCfGHc9
	 PeKk26acHv6m1GiYXeZ8SViTOTQg3Z1hQ/soabE+Ud9gb3HJPMszM8p+zgBqupCm30g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="kDyCtSm/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A8AA5606A322;
	Wed, 16 Dec 2026 17:09:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=kDyCtSm/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 088671F00936;
	Wed, 16 Dec 2026 17:09:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797440965;
	bh=c4FTmqOVZ1Z0Jx4ynLLw5axiMzIbvjRjRv130eVmN9w=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=kDyCtSm/Sl5Ec5hgFRq/xE0NsuqeH8/KJRcK/M5l0oq2KkveW8pOJq7CRZUEu6Ykk
	 o5OfVG7YSe//oN3ngndO4b7pvoiQIeMUJ2DkS0ItAhb8Jpz+Ip2ixIjYvkFA91VQks
	 xL+5MD4jLudQOMG1v/knrJ0enaNLCamFpkGxWx+0=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Sergei Nizovtsev <snizovtsev@cloudlinux.com>,
	Alexei Starovoitov <ast@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12 255/747] bpf, lsm: Mark backing_file_alloc/free LSM hooks as untrusted
Date: Wed, 16 Dec 2026 15:45:25 +0100
Message-ID: <20261216145312.749495013@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145305.510565757@linuxfoundation.org>
References: <20261216145305.510565757@linuxfoundation.org>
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

From: Sergei Nizovtsev <snizovtsev@cloudlinux.com>

[ Upstream commit ab86b62012b9e046b9b7d7f4b637e31eab273549 ]

The backing_file_alloc and backing_file_free LSM hooks get the backing
file as "struct file *backing_file", but its f_path is not populated
while they run:

 - security_backing_file_alloc() is called from init_backing_file() in
   alloc_empty_backing_file(), before vfs_open() sets f_path, so
   backing_file->f_path.dentry is NULL;
 - security_backing_file_free() can run for a backing file whose open
   failed and whose f_path was already cleared.

Neither hook is listed in untrusted_lsm_hooks, so bpf_lsm_is_trusted()
lets BPF LSM programs use the argument as a trusted pointer.  A program
attached to lsm/backing_file_alloc can pass &backing_file->f_path to the
trusted-args kfunc bpf_path_d_path(), and d_path() dereferences the NULL
dentry on the first open of a file on overlayfs.

Add both hooks to untrusted_lsm_hooks, next to file_alloc_security and
file_free_security, which are listed there for the same reason.  The
program above is then rejected at load time with "R1 must be referenced
or trusted".

Fixes: 6af36aeb147a ("lsm: add backing_file LSM hooks")
Signed-off-by: Sergei Nizovtsev <snizovtsev@cloudlinux.com>
Signed-off-by: Alexei Starovoitov <ast@kernel.org>
Link: https://patch.msgid.link/20261111203614.1221188-1-snizovtsev@cloudlinux.com
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 kernel/bpf/bpf_lsm.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/kernel/bpf/bpf_lsm.c b/kernel/bpf/bpf_lsm.c
index 64d1769fd1584..ddca9bf64aef6 100644
--- a/kernel/bpf/bpf_lsm.c
+++ b/kernel/bpf/bpf_lsm.c
@@ -387,6 +387,8 @@ BTF_ID(func, bpf_lsm_bpf_map_free)
 BTF_ID(func, bpf_lsm_bpf_prog_free)
 BTF_ID(func, bpf_lsm_file_alloc_security)
 BTF_ID(func, bpf_lsm_file_free_security)
+BTF_ID(func, bpf_lsm_backing_file_alloc)
+BTF_ID(func, bpf_lsm_backing_file_free)
 #ifdef CONFIG_SECURITY_NETWORK
 BTF_ID(func, bpf_lsm_sk_alloc_security)
 BTF_ID(func, bpf_lsm_sk_free_security)
-- 
2.53.0



