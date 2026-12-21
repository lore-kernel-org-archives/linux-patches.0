Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797869196;
	b=EirNAMIvVizo9rbAlQS95ZsYZCQGTxJsYI3JfEDGMCrFL0zoWUeW5adDCVR7wXiUlUSU
	 4tkwp0WFIkVDZ7c6DBzJhpTTV1uzS0f5B/mPDvuefziJluxsWKvq+WasDuUoAEYGFjAcl
	 7k7LMSE+yar3lLg6/q5H3oeciuNRfCnCM+6qMsQOTFair7OhKkO+Msdt+/MlMrDumV+KA
	 IlvcQC7P5QE1aE8RfMmV8QFMGeH4JS63liZaHmxwYBdvGhvTBj01DC5oPfqoYxonKpOh4
	 6I0d38MoUs3FeUSYbDO1JfRf712Th4T2vGCk99kCGKNdTHFUN1A7LWJxDVsuLeNUijw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797869196;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=X73nHUIHFcwLPBjxpmluHxDJ3lE6H+/WsMK5dh/xQ+Q=;
	b=oYHBqyJ7HlmmexjkZCcv6WQxYmhNu1a8k97Dq2TdRJic4Ic+QH8hkHq1oX1/d0S0e5LO
	 KvqpbEujgYvQncY2IgH/yH7bVPfzhLKKqK3AgqHj8HJXgtIEkxNDTQFFagp1xfYUo3GEY
	 upEhUJ08K5Z5HQFVrJ/lNo1ON4SIm96vBifcd91Nr1jSpNSOYeU3H04tqMbh4EhIu4FTp
	 vIv3krlaCVoKD08m/tGreKSqwrfHqg3kdvCR8DwNlT1ftg/v8nqB4heVAFQHC28H0B3iz
	 zf2QIX+BydKbfzCijX+7i/NSReiV64U5ykfbJcPPmSCo1QRYg79L4C4cX/CszdMBkNw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=VG5tjQWf;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 23285606A31A;
	Mon, 21 Dec 2026 16:06:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=VG5tjQWf
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7D6261F000D9;
	Mon, 21 Dec 2026 16:06:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797869196;
	bh=X73nHUIHFcwLPBjxpmluHxDJ3lE6H+/WsMK5dh/xQ+Q=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=VG5tjQWfMI75ud6wX8Bxa3+qsIU/Ya2CBBSSoZYANyjm6dV2+Q2U1Vc0RTY9padXr
	 6N1FzPjhxW3PZdOCd8ob47NKBJISPuV4KfW5wQB+XNIQt5Mj33PwlUsA7z8P2/P596
	 Ubo3Ib0Rl/WTIh+K1fuE0PYkRPL/jX5T5wGytSsA=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Zhenwen Liang <zhenwenliang@google.com>,
	Jeff Layton <jlayton@kernel.org>,
	Mateusz Guzik <mjguzik@gmail.com>,
	"Christian Brauner (Amutable)" <brauner@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 299/359] fs: order the i_readcount increment before the break_lease() check
Date: Mon, 21 Dec 2026 16:53:19 +0100
Message-ID: <20261221155112.987586464@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261221155105.993400613@linuxfoundation.org>
References: <20261221155105.993400613@linuxfoundation.org>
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
index 6e4ff7fcec053..9a32eecb5da51 100644
--- a/fs/locks.c
+++ b/fs/locks.c
@@ -1977,6 +1977,9 @@ generic_add_lease(struct file *filp, int arg, struct file_lease **flp, void **pr
 	 *
 	 * We also add a barrier here to ensure that the insertion of the lock
 	 * precedes these checks.
+	 * Pairs with smp_mb__after_atomic() in do_dentry_open() for readers.
+	 * Writers need no barrier there: atomic_inc_unless_negative() in
+	 * get_write_access() is fully ordered on success.
 	 */
 	smp_mb();
 	error = lease->fl_lmops->lm_open_conflict(filp, arg);
diff --git a/fs/open.c b/fs/open.c
index d7d9fcc666ab5..b9358f25ca6c5 100644
--- a/fs/open.c
+++ b/fs/open.c
@@ -953,6 +953,12 @@ static int do_dentry_open(struct file *f,
 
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



