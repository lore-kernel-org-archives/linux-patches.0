Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797442912;
	b=l6WnV51M5del+mywkgoR0+QIKc7LIoSvUg0gI0z0N+6Zr78+ErbL6lgEaO47Ie4SGpba
	 YyccW1qI8efKDMqCaKRcpXHlsNasUMB9uH6GoE0N11WKVev9wdJ7LqXR0viqkrGBpZi2O
	 JZuMM1Ab5rI+jXKB/qJZNxjLgGfnP4WbKfJuSCfCGcPr1TdvdoRY21xMb8A1Df7GYy20M
	 ssiwH84dqgd5yYdLVkfPyU6zx1bLLnJCPsmMubyI+BiHrZf40iaJF5E8+A9PPtRxFK38B
	 BCE1DmDBea9fu57YEYQNxYk2JzOe/886io9TbvYaDe7MXZUw050qJEr8R2CBEu/lpRg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797442912;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Vhna/U2pBepw5ejP07lrHufq0i37fAohLuFzB3QbrNc=;
	b=qCWesuUsBIvQyBhc7rXAfnUdlfd4WwGSbC2FuA/OVoqfdlgb9aDqdsqYfSPq3CtRDQW0
	 OUsVn9shBgJ44KbPCmomQz9Pmw82dBGxszK0/mWd9cYIRXig2nfbrQ5J+hsGb9dpCrUiQ
	 O5CIiS2fz5ZkjwyRW909yoGt/eTA4ODtRnEWXjo+5PYOdnF8ALOJZSH0kZdzStP9I4RmN
	 c9pWmdVOcSjVY3w6x5O8HNfpM9Xj4LL7rWIvhjuKVlL/UhwldRaxaqTyRDkzrrA7WZeHG
	 iMDPZVfAgANZdYh2QjAZdMjCRSSv9PBjxO0RfhyhLBEeyjDkwp3UuHmsWlymhuDyvuQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="Tt0SM/O1";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8FB4B606A336;
	Wed, 16 Dec 2026 17:41:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Tt0SM/O1
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 96B091F01809;
	Wed, 16 Dec 2026 17:41:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797442912;
	bh=Vhna/U2pBepw5ejP07lrHufq0i37fAohLuFzB3QbrNc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Tt0SM/O1b35VHUyzoX0GakepaMzIvT9My2m5ROXZr21DscV3ejDaIxZOljfNMkJMn
	 VcM/El7zWyBkt79fPhTQ9UVu4OUxbN6tgZOKecUHB4wWQvN4LIrb5FrW+E2e+chPSW
	 9iHEPs8uua22hotvDG4JlGspobtVszlQPeqodGRQ=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Sergei Nizovtsev <snizovtsev@cloudlinux.com>,
	Alexei Starovoitov <ast@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6 198/631] bpf, lsm: Mark backing_file_alloc/free LSM hooks as untrusted
Date: Wed, 16 Dec 2026 15:46:14 +0100
Message-ID: <20261216145259.406483730@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145253.832805489@linuxfoundation.org>
References: <20261216145253.832805489@linuxfoundation.org>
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
index 411622162659e..ee07e88008afb 100644
--- a/kernel/bpf/bpf_lsm.c
+++ b/kernel/bpf/bpf_lsm.c
@@ -374,6 +374,8 @@ BTF_ID(func, bpf_lsm_bpf_prog_alloc_security)
 BTF_ID(func, bpf_lsm_bpf_prog_free_security)
 BTF_ID(func, bpf_lsm_file_alloc_security)
 BTF_ID(func, bpf_lsm_file_free_security)
+BTF_ID(func, bpf_lsm_backing_file_alloc)
+BTF_ID(func, bpf_lsm_backing_file_free)
 #ifdef CONFIG_SECURITY_NETWORK
 BTF_ID(func, bpf_lsm_sk_alloc_security)
 BTF_ID(func, bpf_lsm_sk_free_security)
-- 
2.53.0



