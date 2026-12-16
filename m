Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797439897;
	b=Lc8QgEY5y8EnGNrJIR/UEgVnWt71IuSKWNxy7GptgwcqAbIXLbL1QiTJnu8UVoXso/NP
	 OG+xMNv+qkysbfrbvKzNUDICyGTcamGQ0FsKnxB9q2zsiT1vcSrV4zzEm2HqI0C7y8rXQ
	 zzQzFQeuCFezYtKF53kDBI7dT4i7OuPzvMFEMF05G7qteNhny01vpQcMgzXNKU0V9FfSt
	 YbPFEVHBt6WTp1wXpdt4wcLHuuaQO9mmb8ZJb5raMJYffQyv1E5w8azsI6rtK0oHAaQBT
	 XBqe5xZRQusVXst1wffawBih6ibEhKf8ADqsLISnl7MHIAUEkkYi7S/X/dOhIRcLSfA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797439897;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ob3+hNpvvaib/1DqRWs/a7y0+73zjB+bLUDSV/Y9VrM=;
	b=w3ydyK1fSBrPU4+TFmQMhgw9cSajdZpsDj+rK24AUIhAIrvYdrzor+5lnsUIuvMC4oyP
	 tPiyStaZXW0QmO0EFbGypOSmCKFt24y1yZoBhUGEEfGM030XZ972iL82NGpEKmWRxBUmu
	 pN3ezjTSPc7d9vnXbFl0Hlbk7i++zkDXO6hQ4PS9VlF/GyrquRPIGObayw5kZIGlVDI6H
	 kTH01wx6AuJLK+RyHObO//WrjDNQN0Uxv5tIR7VN4LiqtEl+ITxBSdmAmFQSG0kb4Yksk
	 1pUNGW6mJX9fKaG6TtsvPPdOuLRwQDSnocrdPjgJ6YbmeKYwpddoB2G/GdDMZive1sQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="YnTWFnZ/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5807E606A31D;
	Wed, 16 Dec 2026 16:51:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=YnTWFnZ/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6877D1F01562;
	Wed, 16 Dec 2026 16:51:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797439896;
	bh=ob3+hNpvvaib/1DqRWs/a7y0+73zjB+bLUDSV/Y9VrM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=YnTWFnZ/T3+jdb9pfVcCBbecM9gc/Z56gCO5/+9lyluno3b3do11+LOD65BxU6jF7
	 8HSCu87uN3+BxqoOmU2grUbyfmRSWsX1KTzufrLJQw7RqBrdBGL4FDuH1zuCr+imP8
	 VMA2mDcXyOqEBSwVjV0ECLsvbk3joQfay72F8ny0=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	koraynilay <koray.fra@gmail.com>,
	Ian Bridges <icb@fastmail.org>,
	Namjae Jeon <linkinjeon@kernel.org>
Subject: [PATCH 6.18 860/986] ksmbd: set create_time to btime in ksmbd_vfs_fill_dentry_attrs()
Date: Wed, 16 Dec 2026 15:51:59 +0100
Message-ID: <20261216145349.539064082@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145329.350441726@linuxfoundation.org>
References: <20261216145329.350441726@linuxfoundation.org>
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
@@ -1847,7 +1847,10 @@ int ksmbd_vfs_fill_dentry_attrs(struct k
 	if (rc)
 		return rc;
 
-	time = ksmbd_UnixTimeToNT(ksmbd_kstat->kstat->ctime);
+	if (ksmbd_kstat->kstat->result_mask & STATX_BTIME)
+		time = ksmbd_UnixTimeToNT(ksmbd_kstat->kstat->btime);
+	else
+		time = ksmbd_UnixTimeToNT(ksmbd_kstat->kstat->ctime);
 	ksmbd_kstat->create_time = time;
 
 	/*


