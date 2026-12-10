Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796910572;
	b=tuZzRQEMcPi4v8hsd5l0mNvTpdC7r4ZPZkBEoXnjL3m7bJIpn68Kv+IydoMszMhnAgMv
	 fPI0OZbdyrSf+DB3B46aiHsveY0Cxpj1e7qsXmtQXx8ZzUmpg2zMO68+zfXrxnGgRmIhh
	 Dax67UPZ2eiWAxE1PATtqR9ctPzj00nldsvw8/hsAsxzkhjsgXxE9xUr5dMhLzC0zLNSD
	 IxfFqLVDDaw42cm7H0Z6ZajrfTliK+JFjAJg7fwUsX4UnLmpMZ1RJtNGH7lj/ilKb/i4R
	 1OedUcqmAX/fDTxPHV/EDEYSZfVTxeeEG69zu9yCxBU9qQoLXuyEjKUzw3lIdjyKlXg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796910572;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=n05qNYtEQJpwR42JuzkV4OcX3C4fz3kYHlwx9HO4SAg=;
	b=5JV/SWzqUVVFkhJe7QKMBOO2qN9gBlBDvmSJB35MfjPwXd5LNtBBV/2m5eiXI5I8N75L
	 xWadisB9HfmzI0WQesaH3u+8NoXD1DHeUK5G12pmR78jmqRC7i/7Me8nGgC2vhQEreW86
	 x60ral8FEdvclYm0S9uP51CUphXvbAHN3ZnHUyLI4/zRoU5N8YHI80A//J8Nq/l9bws+K
	 6ekBpOjGodk9bN9fF222MmvvjlbfW4LR2+uEqAspYR0ySu7odilbe/t+Vume10q189EIv
	 kgt5aeddohpy8p1vyNKrjt0RSZskkz/049et1ykNH1gAar+2nSkP4Jd4e/YZRm32IzQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=npFICerC;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 32931606A31D;
	Thu, 10 Dec 2026 13:49:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=npFICerC
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 856871F00A04;
	Thu, 10 Dec 2026 13:49:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796910572;
	bh=n05qNYtEQJpwR42JuzkV4OcX3C4fz3kYHlwx9HO4SAg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=npFICerCaPcaf4mSAQvxEWe4YMnmX30neadi9QL2QFRMnkJtukNXsevCQAyL+4rns
	 VT306TQw/6D5vQyqLTsIa2fcI2m8Jvr1XKKFFf3urCIDOtEY2X4y29OpDjMBaXqQqx
	 Ez0A902khbNmPJOJxfZUjXZjKzX4BU+kO4ehDlWo=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	"Christian Brauner (Amutable)" <brauner@kernel.org>
Subject: [PATCH 7.3 122/509] fhandle: only warn about disconnected directories
Date: Thu, 10 Dec 2026 14:34:29 +0100
Message-ID: <20261210134026.602232173@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134023.226654407@linuxfoundation.org>
References: <20261210134023.226654407@linuxfoundation.org>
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
@@ -254,10 +254,11 @@ static int vfs_dentry_acceptable(void *c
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


