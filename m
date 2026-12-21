Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797869473;
	b=LkuJxQTcytmpYLWeQ02RlK/3YhumuKicD6LSrjQoseCs6i91BuBu1hxht99AbY7nJBf6
	 BUauBHPr9cXc8Ca7jzlA4uN1tUmdzRi3XRO6OwrJEdPqRrkbzQg9PNBYsd0/JlDnDw0eI
	 7GTcfDaC209rWstUNuSO3fs2QLBkjXgnW6LLWavxJNLxjvxwSsqHyqGo725UltqaBtl9n
	 SaD8LQbX5kRJNnSZr2qGXBb/yC19WybqeIWawy7X9aVFQmIY0aUmduaO5xWQWsPTKj6Wf
	 mUY/9ntJMaVIHiOMv/cbETVnMRCdNxTPWJuxSbeaXW7oHuKyPwhE0ib0Xx3ENA4eTYw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797869473;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=4mbswj1dkEJoFL7b0ebTiPto0EXTCcvGmFKG+1f+d8s=;
	b=4DD2LCp0SqcR3bkTRPe+ebjHDQEJ5vuBKDbbaCZlyLHCssejjQ6lQn7/MtGSiBm69BSa
	 FjEiiGc27dWMfZgWQBk/114mTOkl82Lhwx6kcgL/GFjfu8HYfvEj4KiSN7isw0jAMHdWq
	 r0BWmD6IzUcFM3hCdEp1AbjCm/KxsHAuRpDJRj0POB6XoWTy3vP3XEWuRKApRha77mSOl
	 6rkWpvfwQG7GxNOr03V+1vljA9KVUUE0dFK/vfQYJqFFK0ATor4WUvhBi50EQiVV9A3DJ
	 17Hc+u0Owy49Q8zsQVu37NUcYkDjAiFgTQfhmfiNvF80NRR3kKDNfYCAss+RdGYuiZg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=k5HPXJoW;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 44E4C606A31A;
	Mon, 21 Dec 2026 16:11:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=k5HPXJoW
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A6DBE1F000D9;
	Mon, 21 Dec 2026 16:11:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797869473;
	bh=4mbswj1dkEJoFL7b0ebTiPto0EXTCcvGmFKG+1f+d8s=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=k5HPXJoWgMGSgxEu5exb3VagDZXj5zUBOkRI6pCjPbEN74bzzY07uOoGfCANjM8wt
	 gGLGpSYpDY4yiXiK3nL5qoSYseM/M0h+ib338/65b9ENfhi5RBqP1ZkXDTjcJXjgvV
	 PNwi/13I8AdVlTElMFSSLBcl9sJjH5PgV0cf680g=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Michael Greenberg <michael@greenberg.science>,
	"Christian Brauner (Amutable)" <brauner@kernel.org>
Subject: [PATCH 6.18 050/336] namei: dont count symlinks twice when a lookup restarts
Date: Mon, 21 Dec 2026 16:49:51 +0100
Message-ID: <20261221155104.490023658@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261221155103.306125005@linuxfoundation.org>
References: <20261221155103.306125005@linuxfoundation.org>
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

From: Michael Greenberg <michael@greenberg.science>

commit 3b70f8e60547eda8f6198f10525964834d4e0481 upstream.

Since commit 2788cc47f459 ("Don't reset ->total_link_count on nested
calls of vfs_path_lookup()"), only set_nameidata() sets
->total_link_count, once per lookup. When a walk in RCU mode fails
with -ECHILD, filename_lookup(), __filename_parentat(), do_file_open()
and do_file_open_root() retry it in ref-walk mode with the same
nameidata, and the retry re-counts every link the abandoned walk had
already followed. The LOOKUP_REVAL retry after -ESTALE does the same.

So a path that crosses n symlinks fails with -ELOOP if the RCU walk
got through more than MAXSYMLINKS - n of them before giving up, which
is possible for any n > MAXSYMLINKS / 2. A mount or umount anywhere
on the system can make an RCU walk give up, since it changes
mount_lock's sequence count, so whether such a lookup fails depends on
unrelated activity. Opening the first link of a chain for 3 s, in a
4-CPU KVM guest, while another process mounted and unmounted a tmpfs
in its own mount namespace:

         v7.4-rc4               with this patch
  links  opens      -ELOOP      opens      -ELOOP
  20     1,350,902  0           1,109,467  0
  21     1,352,363  259,737     1,036,744  0
  40       947,012  449,441       571,202  0
  41       973,308  973,308       852,776  852,776

Without the mount loop, a 40-link chain never failed: 0 of 1.1 million
openat2() calls on a v7.3 host. The reproducer is below.

The fix is simple: restart the count in path_init(), which begins
every attempt, at the value set_nameidata() saved, if such a value
exists. This avoids the DoS risk 2788cc47f459 fixed while fixing the
incorrect -ELOOP returns.

Fixes: 2788cc47f459 ("Don't reset ->total_link_count on nested calls of vfs_path_lookup()")
Cc: stable@vger.kernel.org
Link: https://github.com/rrnewton/hermit/issues/5045
Signed-off-by: Michael Greenberg <michael@greenberg.science>
Link: https://patch.msgid.link/87zeuz5o4j.fsf@hippogriff
[brauner: add comments to __set_nameidata() and path_init()]
Signed-off-by: Christian Brauner (Amutable) <brauner@kernel.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 fs/namei.c |   11 +++++++++++
 1 file changed, 11 insertions(+)

--- a/fs/namei.c
+++ b/fs/namei.c
@@ -668,6 +668,11 @@ static void __set_nameidata(struct namei
 	p->pathname = likely(name) ? name->name : "";
 	p->path.mnt = NULL;
 	p->path.dentry = NULL;
+	/*
+	 * path_init() resets this for every attempt but restore_nameidata()
+	 * copies it back to the outer lookup even if path_init() never ran,
+	 * e.g., when alloc_empty_file() fails in do_file_open().
+	 */
 	p->total_link_count = old ? old->total_link_count : 0;
 	p->saved = old;
 	current->nameidata = p;
@@ -2556,6 +2561,12 @@ static const char *path_init(struct name
 	nd->flags = flags;
 	nd->state |= ND_JUMPED;
 
+	/*
+	 * Restart the count for every attempt so that a retry after -ECHILD
+	 * or -ESTALE doesn't count the same links twice.
+	 */
+	nd->total_link_count = nd->saved ? nd->saved->total_link_count : 0;
+
 	nd->m_seq = __read_seqcount_begin(&mount_lock.seqcount);
 	nd->r_seq = __read_seqcount_begin(&rename_lock.seqcount);
 	smp_rmb();


