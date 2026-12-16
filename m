Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797433602;
	b=pJSRWlLxZ51WFVzT77y8nuD9HDqyKBT9zgF6Ke+I1c23976KWZaNKeJCwbK4JeGnGscp
	 QiRHLHdcw0PJOiRWJEdZ0Zv2y4rRHrjN7zy/FLUPn3bQQtCH7SGg34ponSssMKJB7pNDK
	 1vZ1vXVSvG5z/uGljLypRuumdFFbDIb2sewB+rDn3uRqc638ZT2it74kZoUaewRNUB4xP
	 ip4sJb5LjF4gIhhlsRw4pTKliXVtrNhzN2zYgn+Sk0XlCrGwrTmMc0Uv10XOPHaBP2mlf
	 HP6FS5Vwju4JxZUKIvlfn/jXUyN7+EEAnCmLURwMf4tJ+24vHfryUyiSjqWZtFpySPQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797433602;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=hnumALW5LgfRBsHIKwiEOvkj0jmvNbQFzS5ktlJ6bho=;
	b=NhSZchFonm63cQ8JcwqFhKH3PT1m0dlQo5fjW0P5F/hLubFhKZhbNh5sA6BxGeEbnkoc
	 E1HQDXdg4VeYcFqrf6QvBByd+S5MwiPfyy9qWXZa7gPqlKk2ofrZ/iMJkyCh/9hUy8Nhv
	 hJC00K/jBuTmvYYyjMKaFAqKC2p/xRj67TGKnAA1VJ+4838WuyFNOrLOdgBllfKjtR6p5
	 VcYHjy5ZY/+X7r8dOTnjFEIvtOgQusZgvS+pPhw5rooQWms01MgJHGwT4AAVyPdmZtzMt
	 QXBE6JBQY1NQ4VTB+Wc1wPQF40kJMKIw7CrD9z3Jy5sys4OulddcVCW7rONOg7vpt4Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Q8oHY+LC;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EC810606A31D;
	Wed, 16 Dec 2026 15:06:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Q8oHY+LC
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4B6031F00936;
	Wed, 16 Dec 2026 15:06:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797433601;
	bh=hnumALW5LgfRBsHIKwiEOvkj0jmvNbQFzS5ktlJ6bho=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Q8oHY+LCSFZwC7fO4/vhl0xe6DgUawoCbAI8kS/JjKiS+qvXSszTRD0MfMxhxbIqc
	 nqvIjTcBAOt0vq6qdr818X7jUHW1s+zmZBtCKQCkA2tIW9TLmLQ6UJCAf1ftpL7XPK
	 XwKzO+W4GJ33xa/5Sw+8jH/l7gBhgSY9pRypOtLI=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Sergei Nizovtsev <snizovtsev@cloudlinux.com>,
	Alexei Starovoitov <ast@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 0263/1124] bpf, lsm: Mark backing_file_alloc/free LSM hooks as untrusted
Date: Wed, 16 Dec 2026 15:40:04 +0100
Message-ID: <20261216145349.056332708@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145342.712504757@linuxfoundation.org>
References: <20261216145342.712504757@linuxfoundation.org>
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

7.3-stable review patch.  If anyone has any objections, please let me know.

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
index 2660a89fc8d71..c2ac7f2665ee6 100644
--- a/kernel/bpf/bpf_lsm.c
+++ b/kernel/bpf/bpf_lsm.c
@@ -391,6 +391,8 @@ BTF_ID(func, bpf_lsm_bpf_map_free)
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



