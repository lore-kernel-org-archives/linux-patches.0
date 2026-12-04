Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796383144;
	b=nJF5y4DIZoxFVmzltBu7oU21CrP2A49XKa7uwoE3i4kwg3LLtqrhdus8+T2ixd1kIJ9Z
	 erhi0gZ711sxoXh8GSS9tqigw49rtDDoLI19rNe3NCSTlgpxKyucmbH68gIsCxalYnAsG
	 Zch0d7iUQAG9uS0RvC1fJW6bPWBJZqZsoCIlM+n0e7ckfxbCY9uQUhcPPxPa+dNxBQyMM
	 EERA7B25DR4CdEhAONATpCRXTIrYECtFv1obHJLd10s9W2FleXho6V7c6pRJjUdAuKKCC
	 bXnFcbrNr2Ry+0OJafty7P5uPl9h0Dcz0PF/RluY1PxnCgTFV5hBAQ/K2DAaCPWt/5Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796383144;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=FdklYo9Siy3pgQGQLpNYbguwiRYDMsN6mk8P3Zrv/FU=;
	b=YgIcva7q5Ey4kSuZqYzcJWHC/lcA7HNI5rNRpUVK/WiXCcYtXEa2lBMP41VXwC0RV6+4
	 HJodemzsPUAdUX4iAU8scyoB15UD3Bkk7FmHLsCbQJeclbYG9oyZkDe9fwp20f+IsIMBo
	 RBiTn5L2zfRQDTumIo6zUNVTp4eLdnJnJIt5hpVN+QTfA5o5xO37WYR+iW/XFfQNOdOlT
	 MXUu89RAZ1Of20CYRn9Dd9+nJPT/KwjOCYH1BvCls2CdwCYlbvMXHv3hnOutXgTJ0PG3k
	 IhfWv8tVGtK4kO2kHNORoptvH+TF7ztaK8Ner9WDjfn1tn9wOlGGNIzyUTYWh5gS6Sw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=jgExwKt2;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 56950606A337;
	Fri,  4 Dec 2026 11:19:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=jgExwKt2
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 85F071F00897;
	Fri,  4 Dec 2026 11:19:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796383144;
	bh=FdklYo9Siy3pgQGQLpNYbguwiRYDMsN6mk8P3Zrv/FU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=jgExwKt2RuE/5Ro+4hIAmOPSDqVtuDqLl71e5bCKADIzsfg/5EFuMawiUGgHsiKmA
	 HwmMU5KJE8w38/RbEN5G+qxBvn/cOoz3fyBvfhMVGB5L1NuUR4AiLA6dwyGlVfrL17
	 eVcEegj5J1Iy1yCJHMXL/2fiKrwDXmaFO1l0+RPs=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Dan Carpenter <dan.carpenter@linaro.org>,
	Bharath SM <bharathsm@microsoft.com>,
	Steve French <stfrench@microsoft.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12 102/555] smb/client: Prevent error pointer dereference
Date: Fri,  4 Dec 2026 19:02:25 +0900
Message-ID: <20261204100611.305882999@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100603.988357525@linuxfoundation.org>
References: <20261204100603.988357525@linuxfoundation.org>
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

From: Dan Carpenter <dan.carpenter@linaro.org>

[ Upstream commit 7a2158b73c36903e8822dae5442c27d6d0e1014b ]

The cifs_sb_tlink() function can return error pointers, but this code
dereferences it before checking for error pointers.  Re-order the code
to fix that.

Fixes: 0f9b6b045bb2 ("fs/smb/client: implement chmod() for SMB3 POSIX Extensions")
Signed-off-by: Dan Carpenter <dan.carpenter@linaro.org>
Reviewed-by: Bharath SM <bharathsm@microsoft.com>
Signed-off-by: Steve French <stfrench@microsoft.com>
Stable-dep-of: ffb59029c0d5 ("smb: client: validate descriptor headers before query result allocation")
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 fs/smb/client/cifsacl.c | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/fs/smb/client/cifsacl.c b/fs/smb/client/cifsacl.c
index eace735190c63..49ef75c4d35a5 100644
--- a/fs/smb/client/cifsacl.c
+++ b/fs/smb/client/cifsacl.c
@@ -1734,14 +1734,16 @@ id_mode_to_cifs_acl(struct inode *inode, const char *path, __u64 *pnmode,
 	struct smb_ntsd *pntsd = NULL; /* acl obtained from server */
 	struct smb_ntsd *pnntsd = NULL; /* modified acl to be sent to server */
 	struct cifs_sb_info *cifs_sb = CIFS_SB(inode->i_sb);
-	struct tcon_link *tlink = cifs_sb_tlink(cifs_sb);
+	struct tcon_link *tlink;
 	struct smb_version_operations *ops;
 	bool mode_from_sid, id_from_sid;
-	bool posix = tlink_tcon(tlink)->posix_extensions;
 	const u32 info = 0;
+	bool posix;
 
+	tlink = cifs_sb_tlink(cifs_sb);
 	if (IS_ERR(tlink))
 		return PTR_ERR(tlink);
+	posix = tlink_tcon(tlink)->posix_extensions;
 
 	ops = tlink_tcon(tlink)->ses->server->ops;
 
-- 
2.53.0



