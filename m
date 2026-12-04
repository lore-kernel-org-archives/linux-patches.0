Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796387246;
	b=nMFg6opd/jriIhgfvP9btKK/fS68EG/6/XY8mWm8HKPlSSRj+KfHuj1UMiNXSVHjC7W2
	 BOo3zMcx4HXfun60Yp50XHgfUYXJ5k+PNtKz3oFVqlgvtDkimBkut7HbS/Uue7EUzWIPA
	 UXUuHd7oTHH57WYwiYiT1/lAYpuqREQCesqDR/9+W4saFAh1FDdpyaemd/Ar3WXLNLUVs
	 /WlcVYKF1K49R63HO04WFgPVKNOd+Pvg+b8G7Oxd7zC2RvcEog54yad7PXaWpwCbeua18
	 xMSiaXelBNh9IBsHRu6VLohnoJIsqlqjjSGwxku4lzHXAFtgaVAdwELwwx0CQ6l6swA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796387246;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=BAUFjZ/M0qsthhhc/OXFax2DArWuJ8z3AD7B3z+/zzs=;
	b=nnyWXTt6tNBMBItZ2Zy6367QSG5QRQFkOUobslPG6F5K4GtcU5wUbtB4f1+MdNFY66cS
	 0vOuS/nuXBGXtEWmS6nVlPW3KNSIpiZOtILTCnNTP/l+4huNLiSUzeW5JALCXRFAJR/tC
	 AIiH8zFc+ew6qzkl/fD7+WR7v6t4rxnaQTkqcqQVWDGMBuHOQekwjqua/YQV2q/jAbbQ4
	 dMp8zF8EyDRiMz0B3dpc8rFvvqBM+blO6cJvhX7NK0Wp0ozNRb+KYZInkfoUGyOp4yBzb
	 P5LYieQxlZFrMoBaICXXClyGNsPgD6PL/ZX9m9hbITTzPsDN0OwdPhfo/wygJl0YHqg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=ddgEPXKy;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 57749606A32D;
	Fri,  4 Dec 2026 12:27:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=ddgEPXKy
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 821D51F000C2;
	Fri,  4 Dec 2026 12:27:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796387245;
	bh=BAUFjZ/M0qsthhhc/OXFax2DArWuJ8z3AD7B3z+/zzs=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=ddgEPXKyTsdQoUQYA54LC7hOgOk4QjTSLXfXlabL9G8LfIBbXoPKIiis/ZkgSv+7k
	 DZKXOz1r+d0McgDMWX5+dzzXYGoY+II1Qeqpn1hfeyeYJnTKbyP+SeTHAHMIZ+Yu8R
	 DfyxCQKdBLT8MMd4NekwGU0CXAO6rZLqSGLIVpbc=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Avi Weiss <thnkslprpt@gmail.com>,
	Anna Schumaker <anna.schumaker@hammerspace.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1 0164/1059] NFS: Fix inverted cross-directory rename check
Date: Fri,  4 Dec 2026 18:54:55 +0900
Message-ID: <20261204100648.477512820@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100643.980430235@linuxfoundation.org>
References: <20261204100643.980430235@linuxfoundation.org>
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

6.1-stable review patch.  If anyone has any objections, please let me know.

------------------

From: Avi Weiss <thnkslprpt@gmail.com>

[ Upstream commit b9d518902ff1969f93d2b4787951d98e50ab0181 ]

nfs_rename_is_unsafe_cross_dir() returns false for cross-directory
renames, causing nfs_rename() to skip nfs_sync_inode() even when
filehandles may expire on rename. Same-directory renames may instead
trigger unnecessary synchronization.

Current condition directly contradicts the function name/comments.

Return false for same-directory renames so cross-directory renames
reach the existing filehandle-volatility check. Keep the conservative
fallback unchanged..

Fixes: dcd21b609d4ab ("NFS: Avoid flushing data while holding directory locks in nfs_rename()")
Signed-off-by: Avi Weiss <thnkslprpt@gmail.com>
Signed-off-by: Anna Schumaker <anna.schumaker@hammerspace.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 fs/nfs/dir.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/fs/nfs/dir.c b/fs/nfs/dir.c
index be793e10da830..330d747856d10 100644
--- a/fs/nfs/dir.c
+++ b/fs/nfs/dir.c
@@ -2635,7 +2635,7 @@ static bool nfs_rename_is_unsafe_cross_dir(struct dentry *old_dentry,
 {
 	struct nfs_server *server = NFS_SB(old_dentry->d_sb);
 
-	if (old_dentry->d_parent != new_dentry->d_parent)
+	if (old_dentry->d_parent == new_dentry->d_parent)
 		return false;
 	if (server->fh_expire_type & NFS_FH_RENAME_UNSAFE)
 		return !(server->fh_expire_type & NFS_FH_NOEXPIRE_WITH_OPEN);
-- 
2.53.0



