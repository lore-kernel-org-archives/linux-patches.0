Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797442318;
	b=OIDrgCCORzLrtdfmpodXL5g6Z58RDqJYNLVl+dVJweh3Dbhm3LLjl1HAqSsa/lYaGgcr
	 9E7y6vQjNQPkpurIsyLN+sqArOPvi8/OM9wKmh15YhYIvbbju21UXOgGLH2VggEvcbeAg
	 Y6MIymMi5+ci3/gJQkqRHXozxAvkxwM3+P9GojyvmAwAsIMxR+O6287YjKLAJv+7o8JvQ
	 ORIKnq+xkq2X64DnGOwnEJeM50jWmi/1c7t4Wx3v1DUWnqETVGUroeVc6IQxs/Y2PgLr4
	 Tm65APZzupdAAZm2xZ/je1dmxz75R+v0c5YXW+lNk4Fnf+s9WAoMaMGMI959oyVYG4Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797442318;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=md1oVKNTBGdW94R/lo0xeSiq6lTjYEs6anhuUOLlRKI=;
	b=mZLxs5uznf9vpm7wLMvTHjfxKLLX9dOGl+N/PkPoSQbdfZLapWs5OeSQXgOqsmxvs0Cx
	 J/ALCDSD1JqGjuBloK1hdGUo4+qMhGKNrD/m9+2nAdPoO+uF3ouMJ8mT8ELsa2hjjvsvG
	 mYbbe/4QrV7xJ+LYYcULBJuyuKc9QQJUh1CBfWsvDErnBN0uMxrhIynVLfXJOxr0ewlRa
	 /pS44ouO4GPjhOi0ZkAeoYELgU5JwPaLxHuM6bAbk1/LFNoK0dif1S9P5WVPZU2OLjhLD
	 /g9QTMijrztPHYWB2KChmxYHlj1wGKv2FsCcY6kCaqS+r0+g0wvajCVzocFpqT7l9XA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Wf7LhUe0;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 33266606A31D;
	Wed, 16 Dec 2026 17:31:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Wf7LhUe0
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6B7A41F00936;
	Wed, 16 Dec 2026 17:31:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797442317;
	bh=md1oVKNTBGdW94R/lo0xeSiq6lTjYEs6anhuUOLlRKI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Wf7LhUe0rLjXR7tq/CElt7S02+hndg2MpZRxjE2wRRblv91e++Ff4BcPjlwChmk+O
	 8/9ehWPsEsqAMePmgkYevFyDiZCdkSkz4FmmLVxNnfRGbdeusXj9Y7NdFMjbOxsFgu
	 U6Z4TGxknRbn/PX5IprHA0NgENPbN9Ja1FShwNV0=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	koraynilay <koray.fra@gmail.com>,
	Ian Bridges <icb@fastmail.org>,
	Namjae Jeon <linkinjeon@kernel.org>
Subject: [PATCH 6.12 738/747] ksmbd: set create_time to btime in ksmbd_vfs_fill_dentry_attrs()
Date: Wed, 16 Dec 2026 15:53:28 +0100
Message-ID: <20261216145325.049758991@linuxfoundation.org>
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

From: koraynilay <koray.fra@gmail.com>

commit 953e4f5a168238731a1ccf7c7631c83e19dbd7fd upstream.

ksmbd_vfs_fill_dentry_attrs() queries vfs_getattr() with STATX_BTIME,
but discards ksmbd_kstat->kstat->btime and unconditionally initializes
ksmbd_kstat->create_time to ksmbd_kstat->kstat->ctime.

Check ksmbd_kstat->kstat->result_mask for STATX_BTIME and set
ksmbd_kstat->create_time to ksmbd_kstat->kstat->btime, only falling back
to ctime if btime isn't returned, matching the existing behavior in
smb2_open().

Fixes: 5614c8c487f6 ("ksmbd: replace generic_fillattr with vfs_getattr")
Cc: stable@vger.kernel.org
Assisted-by: Gemini:3.8-flash-high antigravity-cli-1.5.3
Signed-off-by: koraynilay <koray.fra@gmail.com>
Reviewed-by: Ian Bridges <icb@fastmail.org>
Tested-by: Ian Bridges <icb@fastmail.org>
Signed-off-by: Namjae Jeon <linkinjeon@kernel.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 fs/smb/server/vfs.c |    5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

--- a/fs/smb/server/vfs.c
+++ b/fs/smb/server/vfs.c
@@ -1842,7 +1842,10 @@ int ksmbd_vfs_fill_dentry_attrs(struct k
 	if (rc)
 		return rc;
 
-	time = ksmbd_UnixTimeToNT(ksmbd_kstat->kstat->ctime);
+	if (ksmbd_kstat->kstat->result_mask & STATX_BTIME)
+		time = ksmbd_UnixTimeToNT(ksmbd_kstat->kstat->btime);
+	else
+		time = ksmbd_UnixTimeToNT(ksmbd_kstat->kstat->ctime);
 	ksmbd_kstat->create_time = time;
 
 	/*


