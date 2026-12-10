Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796912259;
	b=PYp2gArQzL1Wg/1Gjd4qSAi065qOueJ9ZBRE+eaD0RJC8CdeVY8xAA7pIXUAxVUUDJwb
	 GMGToc7idHs6/MOTq6sDYioSSsZfC11MyNDgeXtTqryYWi37wTxEjKdEdLeVAwOGcFqm0
	 gX/aOvJN1ElGJmUP/6Mf5kXhhBsx7xJLGAecjSv2bV1xRecMEY9rrlGswdJk1RM/J+0dX
	 VpOyl4GascJEhHCKzl7i/jiUxwS2htn9NK4zn1MWisoOMWZ673olE4ZL9W+Vk7UkrPMV/
	 W1BJquouZ5wP1aoi4z3zS3kYS6GBzIOvSRCK7YB2UPDwWszgqbfbEppM1IOQIRBtulw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796912259;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=eu2VrF6avjbLlAvwPcSTwIIsXyr+wcQVRPV3sCND3Q4=;
	b=Ut3RrfXqus2REMjztjuyIoXWOm9rK81b/z7T+/ojsd8dOx/1EI4nyPhg/6cd51LNINFV
	 odBk8OfjK9hUBLzN8/pdBjTKJMTs3IB9EbZaL+9ubBW5DYfeYEBBi1v5wOx4/39rWrOFV
	 uPEsKHr09rRUxR1BnuQQLn9x6LSGPmJDu/jqI9yrXN26syby4AY4EMCj3bx8sJSyuZBLO
	 J64DpXQnZjwKMhrXAdd5mzZ4FrQPqb/iJhMatrDHIe+H9SYmcbCUtOBthwDJBfpC9C1OK
	 1Piws3X2/t2fQXi5OCNdQ/djEA5aI+HCa0mFQ6fz8mahQxyGow5dclCqXX+Wfj92SfQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=lw7un5kh;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8D78E606A31A;
	Thu, 10 Dec 2026 14:17:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=lw7un5kh
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DFBFA1F0092B;
	Thu, 10 Dec 2026 14:17:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796912259;
	bh=eu2VrF6avjbLlAvwPcSTwIIsXyr+wcQVRPV3sCND3Q4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=lw7un5khVsSuBqduEQ1ntqsXARPlKX91RqEF57iDWOhanzcFPtf1VqaE4EMCGMTYF
	 rWS9L4fS9BBBrazji5rzPXsFbVUupbrh5DbjPNdQarrx99He92gPiLs1/2M4CAoHFK
	 a+Jsvstl8jldcNPvFu84F9JmYR0H/mP3t8GB+V30=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Avi Weiss <thnkslprpt@gmail.com>,
	Alexei Starovoitov <ast@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 251/588] bpf: Prevent reopening BPF token inodes
Date: Thu, 10 Dec 2026 14:35:23 +0100
Message-ID: <20261210134038.538040950@linuxfoundation.org>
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

From: Avi Weiss <thnkslprpt@gmail.com>

[ Upstream commit 290165095b08c2245d751f9d4a188b5e602c2bb2 ]

bpf_token_create() assigns bpf_token_fops to the inode,
but initializes private_data only on the original token
file. Reopening the token through /proc/self/fd/N creates
another file with the same operations and NULL
private_data. Reading its fdinfo or using it as a BPF
token can dereference the NULL pointer.

Keep the inode's default file operations so fresh opens
fail with -ENXIO. The original token file continues to use
bpf_token_fops, while duplicated and transferred token
descriptors remain valid.

Reproduced on x86-64 using virtme-ng. The fresh open
succeeded before the change and returned -ENXIO afterward.
Also tested all three ordinary open modes, O_PATH,
dup(), SCM_RIGHTS and token FD lifetime.

Fixes: 35f96de04127 ("bpf: Introduce BPF token object")
Signed-off-by: Avi Weiss <thnkslprpt@gmail.com>
Signed-off-by: Alexei Starovoitov <ast@kernel.org>
Link: https://patch.msgid.link/20261115082641.131459-1-thnkslprpt@gmail.com
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 kernel/bpf/token.c | 1 -
 1 file changed, 1 deletion(-)

diff --git a/kernel/bpf/token.c b/kernel/bpf/token.c
index 0bbe412f854e9..6e385e893d665 100644
--- a/kernel/bpf/token.c
+++ b/kernel/bpf/token.c
@@ -163,7 +163,6 @@ int bpf_token_create(union bpf_attr *attr)
 		return PTR_ERR(inode);
 
 	inode->i_op = &bpf_token_iops;
-	inode->i_fop = &bpf_token_fops;
 	clear_nlink(inode); /* make sure it is unlinked */
 
 	file = alloc_file_pseudo(inode, path.mnt, BPF_TOKEN_INODE_NAME, O_RDWR, &bpf_token_fops);
-- 
2.53.0



