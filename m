Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796384597;
	b=cFpuP3Dz/y2TkeB+gtzs/5to9tLp/O7SHf1xjKCWURW5OXIjFlpCwWPjqnkDyqW0Gknq
	 hCku3XG/YWhY8HR4MyvuWDHhNknWBOz3+g+ehoh9Fpx2XKiwUSCghN1yRtYRgJ9AvVjgZ
	 HAMh1AExzEplwVnpUpxJqiz8csd/54VhjRCdUtHYz12MoanQERg7M2C4nOzi+lv2rODEt
	 1XFoSdhM9zNfnjvaS9UoegaclsJ128G8doU0DGJU26iNKHLgj+hXrpfjHpqag2XiHUmoM
	 x8PnLFMvPug4cNGbLDabwCTwhzSAwZbzOzG+Pd3TvmWm3MfJygyLBuXOwl4TpnbfMHA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796384597;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=M38fXWSRuzOzPj9WTzaJpyQKV77SazwVTe/261Qgk/I=;
	b=tlks710piOLYSiq1OBVKr2y9N2atIi5OIWgzzBKPkaHJpO/wusXxn66kZTqAiz3opVcE
	 /NKYwrMOTP5S6ILPzjr5u5mW0VPBbOUCJL+0e7Zqac/3f889W+Iw8Ey9jhlipltt0k2z7
	 n/+SvyphfmhsyFXtO+ILBDmPdvxLmQbyYlcXjXE2ceAeoHhrGMh8hmdU0rCwLGbX3wcSr
	 yMfZfc+RAMDuAAeY+FqnWuXvLKp3l2gytXllgTcOMg/UM207VdRxJ9lECFyWvrLKQQawl
	 2D3CZzzy/Qxm/iVv2p6v0MA7nkb7HdJCh3skrcvYIzMgFHwvHx/1YJdoGlw3lmu6YpA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=hFoGaj+X;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8406D606A322;
	Fri,  4 Dec 2026 11:43:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=hFoGaj+X
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 00FFC1F0092C;
	Fri,  4 Dec 2026 11:43:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796384597;
	bh=M38fXWSRuzOzPj9WTzaJpyQKV77SazwVTe/261Qgk/I=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=hFoGaj+XezjoTbM7XxClOHCpXz0He7JBHURXUWX5Z1p7Tn9eFZftoW5UqDxJ2XRoe
	 jVwdB3BNx/n+1o9OFsC4fLeHP3c85ANuU4rn+UHXfd7inrITXSgwk3no5oPRh/iSjw
	 QhO5Xp1SBhlJvHAyMlvNbZTJdQLxIm45GXW6iOK4=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Avi Weiss <thnkslprpt@gmail.com>,
	Anna Schumaker <anna.schumaker@hammerspace.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6 0217/1167] NFS: Fix inverted cross-directory rename check
Date: Fri,  4 Dec 2026 18:54:04 +0900
Message-ID: <20261204100707.722684697@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100702.047403948@linuxfoundation.org>
References: <20261204100702.047403948@linuxfoundation.org>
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
index 9a718b8bf4b34..b51424a12a5ce 100644
--- a/fs/nfs/dir.c
+++ b/fs/nfs/dir.c
@@ -2645,7 +2645,7 @@ static bool nfs_rename_is_unsafe_cross_dir(struct dentry *old_dentry,
 {
 	struct nfs_server *server = NFS_SB(old_dentry->d_sb);
 
-	if (old_dentry->d_parent != new_dentry->d_parent)
+	if (old_dentry->d_parent == new_dentry->d_parent)
 		return false;
 	if (server->fh_expire_type & NFS_FH_RENAME_UNSAFE)
 		return !(server->fh_expire_type & NFS_FH_NOEXPIRE_WITH_OPEN);
-- 
2.53.0



