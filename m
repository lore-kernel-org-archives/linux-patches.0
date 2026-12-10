Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796911889;
	b=zYqafe3PNLn/Gq5DQl3K6tsge3tosIgzk79nyfelKqo0MHM/8x2U9C0qdGrhenUwHu+m
	 MGuAi1iX1V6xAbJkueo2CAIg2a1ml1IFBF4OPIc84/08XXSUPKDdzJL0LTCu7bN/jIcp9
	 OxGyfxnkH8TGLchQ8OcqoEM52YcW7gHQ/ErJs249fsDoAGJ6QsUa/LN1PJaLwPe9TDddx
	 kiI4WAudrRQVI/B/hvDvTLIijny9rxLZWosp91CDexdCiMAjSFv6D6DxSpl06srf8RNaR
	 bsuxkxd0rvGYjHeYlOoq4QD+7WALxss8CbkH6+wu1PEk3/3CNS6mPrhN9cLhANZIOoQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796911889;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=n0dvtr0lrj9WmMFtTHr7j2XTqx4IBXdcixqMiCeBA20=;
	b=hSt6xRnjR4y3bW4c0yLN3vo4dDQSKRY80qP9KgajcCYDgHZ1d4bEeEx7RENXzkOFdJyH
	 6jMyQgNjXrgx39twUxJRt9t6fKatoriW4aP/VAmdGK8uzP6iiYWTXKFbM9RWxGekCLtB6
	 NajFGSuGCnG56m90h3YKo70s1gmOuuWCVDrIVH2gcChFansHSpD5Zol8rV72nBkU2tje+
	 2LEicQyfdU7zgip8Ksy+0ekrX6jDQyecMK0pjk2sKTVvhTam/beuoiVEMOGntjM7HXtHf
	 psEZc11V8g0QtkfLQqF1w4WeiTFka+I8ajbT3ZIgscaQZb7sCm6fY1fEy/JuKHcLPwQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Mjg0jfuu;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2B032606A31A;
	Thu, 10 Dec 2026 14:11:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Mjg0jfuu
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 824351F0092B;
	Thu, 10 Dec 2026 14:11:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796911889;
	bh=n0dvtr0lrj9WmMFtTHr7j2XTqx4IBXdcixqMiCeBA20=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Mjg0jfuuqhEGgffKEcOqe0Q7ET2l8WoZGHuGkvQ26bTdzdiRrOuwaX8sFA11XkPCE
	 A5tXz8CLS54ypc50pu4+xlYz4Tl98i4XCVwwOg4aw4S126pkIn7biac7u4cpoSU5SW
	 fv3fXr3orPscD2dMqqQw07cWhKNwu6zcV8CSWYv4=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	"Christian Brauner (Amutable)" <brauner@kernel.org>
Subject: [PATCH 6.18 119/588] fhandle: only warn about disconnected directories
Date: Thu, 10 Dec 2026 14:33:11 +0100
Message-ID: <20261210134035.120152340@linuxfoundation.org>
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

From: Christian Brauner <brauner@kernel.org>

commit 7d7a30aa59b5815446466dfaa61145dfc68e12e8 upstream.

When I relaxed the permission checks for open_by_handle_at() in
commit 620c266f3949 ("fhandle: relax open_by_handle_at() permission
checks") I added a warning for when walking up from a decoded directory
ends neither at the root of the mount fd nor at the root of the
superblock. But a superblock can have more than one root. nfs shares a
superblock between mounts of disjoint subtrees of the same server
filesystem and each of them has its own root dentry. If the decoded
directory lives below one of the other roots the walk ends there and we
warn.

Mount two subdirectories of the same export with vers=3, encode a
directory below the second mount with name_to_handle_at() and decode it
from a new user and mount namespace with open_by_handle_at() and the
first mount as the mount fd:

  WARNING: fs/fhandle.c:260 at vfs_dentry_acceptable+0x2e3/0x4b0
  Call Trace:
   <TASK>
   exportfs_decode_fh_raw+0x1de/0x840
   do_handle_open+0x46e/0xb20
   do_syscall_64+0x110/0x600
   entry_SYSCALL_64_after_hwframe+0x77/0x7f
   </TASK>

The handle is still refused because the directory isn't reachable from
the mount fd. But an unprivileged user can trigger the warning if the
directories involved belong to them, e.g. if their home directory is
one of the mounts.

nfs isn't the only filesystem with more than one root per superblock.
Every root that d_obtain_root() creates is IS_ROOT() without
DCACHE_DISCONNECTED. reconnect_path() stops there and so does our walk.
nilfs2 shares one superblock between the current tree and all read-only
snapshot mounts and the root of each snapshot comes from
d_obtain_root(). So decoding a directory handle from a snapshot with the
main mount as the mount fd warns the same way. ceph gives the snapdir of
a snapshotted directory whose head directory was unlinked a root from
d_obtain_root() too.

What the warning is supposed to catch is a walk that ends at a
disconnected dentry, i.e., exportfs_decode_fh_raw() handing us a
directory that reconnect_path() didn't connect. The root of the
superblock and every root from d_obtain_root() are fine. So only warn if
the walk ends at a dentry with DCACHE_DISCONNECTED.

Not warning for superblocks with SB_I_MULTIROOT would work for nfs but
nilfs2 and ceph would have to raise it as well and then path_connected()
would call is_subdir() for every ".." on them.

Fixes: 620c266f3949 ("fhandle: relax open_by_handle_at() permission checks")
Cc: stable@vger.kernel.org
Signed-off-by: Christian Brauner (Amutable) <brauner@kernel.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 fs/fhandle.c |    5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

--- a/fs/fhandle.c
+++ b/fs/fhandle.c
@@ -256,10 +256,11 @@ static int vfs_dentry_acceptable(void *c
 	/*
 	 * exportfs_decode_fh_raw() does not call acceptable() callback with
 	 * a disconnected directory dentry, so we should have reached either
-	 * mount fd directory or sb root.
+	 * mount fd directory or a root that isn't disconnected. That's the sb
+	 * root or another root from d_obtain_root().
 	 */
 	if (ctx->fh_flags & EXPORT_FH_DIR_ONLY)
-		WARN_ON_ONCE(d != root && d != root->d_sb->s_root);
+		WARN_ON_ONCE(d != root && (d->d_flags & DCACHE_DISCONNECTED));
 	dput(d);
 	return retval;
 }


