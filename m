Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796917724;
	b=Ssp+CzUMnTkGe3zjXzS9j5VmMVKvprvjTUYvhFot3pdFbqd8Tb4QuhPT8Li+DvRrBFsP
	 97MWQ/H5alpec2ea845jh+KSEDIu+36aItxfFSbWZMAPAFF0/ZI7xrEhdQH9WBdpvm8Zs
	 RQ04BEZRBIBz46aGhsRysusLrTmZ7k1UwiLtYaj9AAnnwFfUxe0BSEgq4+ehD2EI88GNz
	 KxLkXFqbsEda7u7rAaA0/CAcoyAT2iVjzzCxMseuGtprC0v/7omxICP7edIldY2iKvJLx
	 cxHI0O3Pcx4ydpCJwJblEi/Ahjj0dXif4vtwT0gyCXrZKGAhpqipAooV9B39KdhcqRA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796917724;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=8Ck/ARRwaOTAWxIAbRBH48HZsn2ovsJFFCf9ZLfJX90=;
	b=bBmMd+7kVyoMyfLaxN2b4k5GUbBUV1pQEvz+4DddH8kiTG/WtYv4YuNGfwhN8+7Mp+Ac
	 l0B/vvr7nAkUqKDZe+PijnH2PVaMIB3jFc/f0Xarf8OLezNUDo3wzgna7sX7drHYIu2NS
	 Ai0/EMTMK+FpupRP59lscI+xbtStN1ZOP0NVIBUcP+bCH973hVRoTaYoWttvAmUKYm8Hc
	 5sbPHMpVAGTzCS+iIWu+VBgK/sMhC1DU+cHu0kR2V04RhEYDwwVDXXNSbYTSFkrvg5pSa
	 7W7HqWa08132ga3Owmp39LdkEbm1gR+GmwZa9+dmnzmKIHzCXYKeK7/mdb9aZlzKMKw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=mzPSPPIa;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 52A35606A31D;
	Thu, 10 Dec 2026 15:48:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=mzPSPPIa
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A160E1F00A04;
	Thu, 10 Dec 2026 15:48:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796917724;
	bh=8Ck/ARRwaOTAWxIAbRBH48HZsn2ovsJFFCf9ZLfJX90=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=mzPSPPIawsZZaxVeTgkMHnzLr+vWs6X/iKKPsR72ylXs5rDqnkwbpadSss8iCQ+MC
	 Krm+vNAyzPPx/vOz4v9OPNf3lkYY6NJZQZnbJxDte8gvcODv3XPKj42noNI6xJhqpD
	 qds7vai3m9zmyWlcyIOhes0DYb8rNvwIiaKzBKf4=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>,
	Dominique Martinet <asmadeus@codewreck.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1 331/443] 9p: do not store the create fid on special files
Date: Thu, 10 Dec 2026 14:38:54 +0100
Message-ID: <20261210134028.906707971@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134019.829754986@linuxfoundation.org>
References: <20261210134019.829754986@linuxfoundation.org>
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

From: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>

[ Upstream commit 56894cadf21c34abbba7f74b8f5d78dabf69dd39 ]

v9fs_vfs_atomic_open_dotl() always stores the create fid in
file->private_data after finish_open().  FIFO and device inodes
already have type-specific file_operations that own that field.
Overwriting it with the fid makes later read/write/close treat the
p9_fid as a pipe_inode_info, which corrupts the fid and can use it
after it has been clunked.  The non-dotl atomic_open path does not
assign the fid this way.

Only attach the fid for regular files and directories.  Special
files do not need the create fid; leave it for the existing
p9_fid_put() on the out path so it is clunked before return.

KASAN report, linux-stable 4982d3552a3b:

BUG: KASAN: slab-use-after-free in anon_pipe_prefill_and_lock+0x376/0x3f0
Read of size 4 at addr ffff88800ab30538 by task repro/1

Call Trace:
 <TASK>
 anon_pipe_prefill_and_lock+0x376/0x3f0
 anon_pipe_write+0x127/0x1600
 fifo_pipe_write+0x24/0x300
 vfs_write+0x659/0xd00
 ksys_write+0x10f/0x200
 do_syscall_64+0xdd/0x4a0
 </TASK>

Fixes: 30d904947459 ("kill struct opendata")
Signed-off-by: Yuanfu Xie <yuanfuxie@stu.pku.edu.cn>
Message-ID: <92377346-29E9-46D3-96F5-AABA8A64CD57@stu.pku.edu.cn>
Signed-off-by: Dominique Martinet <asmadeus@codewreck.org>
[ sashal: Retained the existing CACHE_LOOSE and CACHE_FSCACHE equality checks in the guarded block, which lacks the v9fs_fid_add_modes() helper. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 fs/9p/vfs_inode_dotl.c | 18 +++++++++++++-----
 1 file changed, 13 insertions(+), 5 deletions(-)

diff --git a/fs/9p/vfs_inode_dotl.c b/fs/9p/vfs_inode_dotl.c
index e8721650e39a1..faba91e06e6ac 100644
--- a/fs/9p/vfs_inode_dotl.c
+++ b/fs/9p/vfs_inode_dotl.c
@@ -352,11 +352,19 @@ v9fs_vfs_atomic_open_dotl(struct inode *dir, struct dentry *dentry,
 	err = finish_open(file, dentry, generic_file_open);
 	if (err)
 		goto out;
-	file->private_data = ofid;
-	if (v9ses->cache == CACHE_LOOSE || v9ses->cache == CACHE_FSCACHE)
-		fscache_use_cookie(v9fs_inode_cookie(v9inode),
-				   file->f_mode & FMODE_WRITE);
-	v9fs_open_fid_add(inode, &ofid);
+	/*
+	 * Special files have type-specific fops that own
+	 * file->private_data.  The create fid is unused
+	 * there: leave it for p9_fid_put() on the out
+	 * path so it is clunked before we return.
+	 */
+	if (S_ISREG(inode->i_mode) || S_ISDIR(inode->i_mode)) {
+		file->private_data = ofid;
+		if (v9ses->cache == CACHE_LOOSE || v9ses->cache == CACHE_FSCACHE)
+			fscache_use_cookie(v9fs_inode_cookie(v9inode),
+					   file->f_mode & FMODE_WRITE);
+		v9fs_open_fid_add(inode, &ofid);
+	}
 	file->f_mode |= FMODE_CREATED;
 out:
 	p9_fid_put(dfid);
-- 
2.53.0



