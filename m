Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797869997;
	b=zpVTAVSh7g9/55EvXxd3mM8KpGjVAFPtGGJH3qwQaTd5tJW68bcmLfH+vkAtb2jOioHZ
	 s28W1nLowp66XJyjR0OuxFmwALwqzBWiiUJWWYjWUEI+h6e4uIsLdEkymndWlS8DSlZ13
	 Mb5KlgG2vMAxo7offCAI1UfRZUT1tQIlPLQyleW49WhWmptSvfjuFWAQHvjcYHYYdGCiO
	 G7CgWmkZ6lnPtkA4ecbp0bV11gz271l4yS6yN7m3fZXAKwYlk/k71Ih9YvSkjbKR4zSuY
	 yjCvCW4K/CyyYkMhW4vwR/z+pR9rKoilr6x0UWBpzNel62PACo1ObkK12DZJauzahUQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797869997;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=lr9ET9SEmOyRWKRYH/Oem4O+yu3z+hUzWwxkRI2arzI=;
	b=v2Ip7Fifuq6TmvOhYX3yzz8psl9ZBlX7t77CeinDXlF9ocFy2oje6YS2gjjcmElv8AMT
	 /HJwzBfC0o5KBzcYwiSpXWLvKF7TJ/ar/OG/nbFcxiqInitnrEbmHG20SyzRw5c4YAKvB
	 FgycRlWiiFOtKKZPKkkqw+8JE6Jnr9jvV18FWlmmm8+EO7jRK8W5LbKq/BVh98y0a7x2v
	 oXaluws3E9inJ61FkuE1BLnZU5p/lwwE8YkIcXtzBytaE7TvXaKresLSKFYgXWXxYs9qH
	 5Ae+bojXcAERv/hUUIwcCCvxdrvDyuVnn7yWj2L9GYKIZUBzvGFnST15agYo9lrh3aw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=z11w4i1W;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9F4D4606A31A;
	Mon, 21 Dec 2026 16:19:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=z11w4i1W
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0CD021F000D9;
	Mon, 21 Dec 2026 16:19:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797869997;
	bh=lr9ET9SEmOyRWKRYH/Oem4O+yu3z+hUzWwxkRI2arzI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=z11w4i1WqXMamSxQE8PWMdt3mxAi9Pq+l2ufuszHYUBiMRPsvKL8MrxbI7kKruVs5
	 LBgYhT4DAor9T7bXOtE8MkDrz2ZcS6wGaLjhr905fa706RNRV2BiqSjDOL/Ovd3rto
	 EwgK+D2adai3sur6sBIpSsUPgPpreKp7q6vQfV+k=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Zhenwen Liang <zhenwenliang@google.com>,
	Jeff Layton <jlayton@kernel.org>,
	Mateusz Guzik <mjguzik@gmail.com>,
	"Christian Brauner (Amutable)" <brauner@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 259/336] fs: order the i_readcount increment before the break_lease() check
Date: Mon, 21 Dec 2026 16:53:20 +0100
Message-ID: <20261221155109.393752284@linuxfoundation.org>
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

From: Zhenwen Liang <zhenwenliang@google.com>

[ Upstream commit 8412bb8e2667d4d8a6d85331ea77beb38042582d ]

A read-only open increments i_readcount and then calls break_lease(),
which returns before its smp_mb() when the inode has no lock context;
that check is an acquire load, which orders only later accesses, not the
earlier increment. So on weakly ordered CPUs a racing
generic_add_lease() can miss the new reader while the opener misses the
new context: a write lease is granted although a read-only open is in
progress. The lease side is already ordered by its smp_mb().

The window is narrow: the first lease or lock on the inode, a read-only
open on a built-in filesystem, and no barrier from LSM or fanotify hooks
(not audited). Add smp_mb__after_atomic() after the increment.

The problem was found, and this patch prepared, with the help of a
formal analysis tool we are developing that uses AI assistance; I have
reviewed the analysis and the patch.

Fixes: 087adb4f0f91 ("vfs: dodge smp_mb in break_lease and break_deleg in the common case")
Signed-off-by: Zhenwen Liang <zhenwenliang@google.com>
Link: https://patch.msgid.link/20261208174049.1624612-1-zhenwenliang@google.com
Reviewed-by: Jeff Layton <jlayton@kernel.org>
Reviewed-by: Mateusz Guzik <mjguzik@gmail.com>
[brauner: only order the increment for regular files with CONFIG_FILE_LOCKING]
Signed-off-by: Christian Brauner (Amutable) <brauner@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 fs/locks.c | 3 +++
 fs/open.c  | 6 ++++++
 2 files changed, 9 insertions(+)

diff --git a/fs/locks.c b/fs/locks.c
index bf5e0d05a0269..739e20c027387 100644
--- a/fs/locks.c
+++ b/fs/locks.c
@@ -1861,6 +1861,9 @@ generic_add_lease(struct file *filp, int arg, struct file_lease **flp, void **pr
 	 *
 	 * We also add a barrier here to ensure that the insertion of the lock
 	 * precedes these checks.
+	 * Pairs with smp_mb__after_atomic() in do_dentry_open() for readers.
+	 * Writers need no barrier there: atomic_inc_unless_negative() in
+	 * get_write_access() is fully ordered on success.
 	 */
 	smp_mb();
 	error = check_conflicting_open(filp, arg, lease->c.flc_flags);
diff --git a/fs/open.c b/fs/open.c
index 3d5ff8f58d5c9..163d84eb89580 100644
--- a/fs/open.c
+++ b/fs/open.c
@@ -922,6 +922,12 @@ static int do_dentry_open(struct file *f,
 
 	if ((f->f_mode & (FMODE_READ | FMODE_WRITE)) == FMODE_READ) {
 		i_readcount_inc(inode);
+		/*
+		 * Order before break_lease(), pairs with generic_add_lease().
+		 * Only regular files can get a write lease.
+		 */
+		if (IS_ENABLED(CONFIG_FILE_LOCKING) && S_ISREG(inode->i_mode))
+			smp_mb__after_atomic();
 	} else if (f->f_mode & FMODE_WRITE && !special_file(inode->i_mode)) {
 		error = file_get_write_access(f);
 		if (unlikely(error))
-- 
2.53.0



