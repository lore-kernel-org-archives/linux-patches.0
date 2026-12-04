Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796379910;
	b=kagVrkNBemaMWYUX3DqejQQGf9Hmr5wQDhG5EjyqPaNgrsshM4kt+oW9YWk2CacrA9u4
	 B2gmHW0krz5d+aMuxfNmHWUHrROJQvNVoCREXFjp5D0/qssdI/6d/unrDXsbDYE6c0toK
	 5oaflQ/5V3djYs8kkPnL4uqYG/8S7PyXq1noNm9PZw/Y2gce2vhRceqZj/yUxA9BpPXsV
	 l/rSodEpXz16XJPeLiMVRA7mOQM0j0nX4s5tXqXg0gda0cqBFm8RQzqTMHHTAsTMlVnvu
	 Em+N1R+s8vIYcj8ZKS7WDQQzJSSoRZl11YmUMUokYAw4pYdlNni233hidcvgCfCpl0A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796379910;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=sDCFyMeTPjTjh+rjgDvUoNKa1TWQx0AiZVmtw126Lac=;
	b=vQIwgYDqrM3gifJcDYorl/xSrkPvPvXE3LyXFRFzqGeX1/cR1TRAXvfdEmD6dBkf8klf
	 PKk7CBbPeVnEmjfoaqVQF6LueN7xzVl39hKYj5TRTM8UQk+7WM6lUWoR+eivjOSTQFcQ9
	 piATgm+OiHI0fAE5jXw2UMdemjIewWpVoS+z0N+v/VRBffc9E45eBEtRSG5lwPt/qHI4r
	 xrUfna8SzyfN8R6UHJYfS4+9lVeDwc+vOmvmaHBxc3xfshj7JVcBVFYtgDlpKNA4ueFDQ
	 ZjTyVTPa9rfyzIjWc6NJCsEcorLCVbGUvHz5fV7v/ZzyXDlXkVXzGiSI4iadSxx9h6w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=uN2IjgjS;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 60773606A322;
	Fri,  4 Dec 2026 10:25:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=uN2IjgjS
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CD2D11F000CE;
	Fri,  4 Dec 2026 10:25:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796379910;
	bh=sDCFyMeTPjTjh+rjgDvUoNKa1TWQx0AiZVmtw126Lac=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=uN2IjgjSX51tH8PFjkt0My8I01sccBW9Fr90QT44ty6bj3pXnKmPBL2yLSt2c/Adh
	 80G3t84vvHCaOPdEWC9EKk3fvb1klG2uuQ5eHlKU3+zsOWwPuVjCmhf5T4Ac3d1t73
	 l68jkg8QM7iN15ZdjSH6c7yt4p50QOF/M9naysUs=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Ian Bridges <icb@fastmail.org>,
	Namjae Jeon <linkinjeon@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 029/742] ksmbd: skip metadata-only stream opens in the delete check
Date: Fri,  4 Dec 2026 18:58:13 +0900
Message-ID: <20261204100635.829359532@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100635.034361255@linuxfoundation.org>
References: <20261204100635.034361255@linuxfoundation.org>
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

From: Ian Bridges <icb@fastmail.org>

[ Upstream commit 2f14fe2d589583ce649b2bf1b449cc9839abda8b ]

A metadata-only named-stream open without FILE_SHARE_DELETE blocks a
later DELETE open of the file. It also blocks setting the file delete
pending.

Ignore a stream open unless its effective access includes data, execute
or delete access. Reuse the sharing-access helper so overwriting a
stream, or creating one on an existing file, still counts as
FILE_WRITE_DATA. The Time Machine AFP_AfpInfo synthesis keeps only its
requested access.

Fixes: 19043971c947 ("ksmbd: honor stream delete sharing for base file")
Cc: stable@vger.kernel.org
Signed-off-by: Ian Bridges <icb@fastmail.org>
Signed-off-by: Namjae Jeon <linkinjeon@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 fs/smb/server/vfs_cache.c | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/fs/smb/server/vfs_cache.c b/fs/smb/server/vfs_cache.c
index c6999ed4e6d67..e0b78623d7b62 100644
--- a/fs/smb/server/vfs_cache.c
+++ b/fs/smb/server/vfs_cache.c
@@ -344,7 +344,12 @@ bool ksmbd_has_stream_without_delete_share(struct ksmbd_file *fp)
 		if (file_inode(fp->filp) != file_inode(prev_fp->filp))
 			continue;
 
-		if (!(prev_fp->saccess & FILE_SHARE_DELETE_LE)) {
+		/*
+		 * A stream open with no right in FILE_SHARE_CHECKED_ACCESS_LE,
+		 * implied writes included, never conflicts.
+		 */
+		if (!(prev_fp->saccess & FILE_SHARE_DELETE_LE) &&
+		    ksmbd_sharing_daccess(prev_fp) & FILE_SHARE_CHECKED_ACCESS_LE) {
 			ret = true;
 			break;
 		}
-- 
2.53.0



