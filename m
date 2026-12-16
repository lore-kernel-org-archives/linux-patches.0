Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797440341;
	b=InyzQEd7zuHZE9Gk1IxfcFGpGK2SXcV3zHaskZbTyrvT2iJHxqkj38Z6BSmztsgp9SPA
	 9swuR3YaAFdUt1Svs5gvJs3aWyiuxCiDEjHzp+LmOUIHmtPnDcy51nvkwkEwJnzQUwuKh
	 rfq2YC/argah3STuqJhLY+MCZETjV/DcypqkwG5u/kTJ7WqDbrjp6kE/IQNGJshEgi+BW
	 k/PS7QCwPYF2hEjrX0vmmw+mp6VL1jtYhpqvRlOmSD+tY5WSyOT8jdZNg4rRsPSwCeACA
	 wAW06QkGH3oUmBoAZDYXl1o94gU2ysdd7XS1rX+O2/1PCkJXDK0D+YXnmIrEPZQyk7Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797440341;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=XHvBwDlurzvHSTg3O5NlqA7IAi4PTwttIDs4Nd7Q6H4=;
	b=jX0QihXI6LfLkLUMeuewO5Q7mtO6grMq+wNLzaibdxyF2lWjULtrk6ppeYHlP7zfTk1+
	 0zSr5OTd4QUfjWJJWAW13+dw4TwIMn35vjUFAkbbA0aIMxQYoaUNxN8UrLZtFgkJNzsGY
	 MLdgbcIgSC+pNgLyJE8yUhyj9Db+gZkpprtu4qA3/rfKMWQZrPAcEQSDCe8iupqbYE9Bc
	 S6Pfba1PFPOx1oU/V+9tA+LyGunyW2G2Pd10/6ACIu8h/B+AVId6clCvMMCYv5QBQ6/Qn
	 cSR4K/J9HJfgruovf4kiANkmjswO0OabILaCnpcePa7y8M/e+eb6pZ+qjlOZGzR59MA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="mk9W/jgw";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 86EDF606A333;
	Wed, 16 Dec 2026 16:59:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=mk9W/jgw
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D39A51F01567;
	Wed, 16 Dec 2026 16:59:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797440341;
	bh=XHvBwDlurzvHSTg3O5NlqA7IAi4PTwttIDs4Nd7Q6H4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=mk9W/jgwHLLg2MdlYKBo4KJ+zHmK8xBfUI/9OvmUV4w0omK2o8APrXXYheb5RIhCj
	 MR4mm1nTeMOVtchVjHULaF4TMic2QstfgIB9qJ6v71cIMAqMm5kTsIvaAdZFb3T8Zk
	 o+LgPOD7kD325dbpgbe6K8V2I+6gQa8oUceEOS0U=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	"Christian Brauner (Amutable)" <brauner@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12 034/747] fhandle: only warn about disconnected directories
Date: Wed, 16 Dec 2026 15:41:44 +0100
Message-ID: <20261216145306.472693050@linuxfoundation.org>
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

From: Christian Brauner <brauner@kernel.org>

[ Upstream commit 7d7a30aa59b5815446466dfaa61145dfc68e12e8 ]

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
[ sashal: Adjusted context in vfs_dentry_acceptable() for a single-line warning that lacked the upstream comment and EXPORT_FH_DIR_ONLY guard. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 fs/fhandle.c | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/fs/fhandle.c b/fs/fhandle.c
index 28d8393f76995..c07c9345a88eb 100644
--- a/fs/fhandle.c
+++ b/fs/fhandle.c
@@ -215,7 +215,14 @@ static int vfs_dentry_acceptable(void *context, struct dentry *dentry)
 
 	if (!(ctx->flags & HANDLE_CHECK_SUBTREE) || d == root)
 		retval = 1;
-	WARN_ON_ONCE(d != root && d != root->d_sb->s_root);
+	/*
+	 * exportfs_decode_fh_raw() does not call acceptable() callback with
+	 * a disconnected directory dentry, so we should have reached either
+	 * mount fd directory or a root that isn't disconnected. That's the sb
+	 * root or another root from d_obtain_root().
+	 */
+	if (ctx->fh_flags & EXPORT_FH_DIR_ONLY)
+		WARN_ON_ONCE(d != root && (d->d_flags & DCACHE_DISCONNECTED));
 	dput(d);
 	return retval;
 }
-- 
2.53.0



