Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797868621;
	b=EHN5l5bWtVjr+kvUKFPl9JK+vsvPnl8gU0u3fojZBPk734QlT2qSKfhp3wsjnHdk9mTx
	 I0gRZxte4Un1ueNTUk7B5VoVnKy59DKkXjpWlNvOgJhC8AwnbsTYKFngKz9fuENxX2buE
	 8/4bS1L6eyv1h/EMQoIAEiGE5Gl0UDOKmHIC/QmmZ0TxAnaMjMa55moxCc9MXDK2/mIkS
	 SMKZStBXPyh52Yz8mYBgZBQGNdqvZ15p4rMVzqpGkZldK1wtnSZNQa9gskTbOgpqBENa5
	 1pIi8T4lnAUj7JZRTCl50jW86Wj2iJP5uJXy8V8c+iQWe1slFeVVfqTBCyqoNFvNjuw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797868621;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=iel+kltmN7WqNKF5uetbUEBZhpxevouE90bpC7na8qc=;
	b=HW+rWzm+7vK8B6Lzri7uBQblAnaFijHTwlz2EThyDGmTaGWVwQL+EOyG3YBrPf9QB703
	 q17nNUn1qVDwheQaVeAAoz1j9GHlI4vSdliUiq45GpEJU9j6saUPVg7jTInV/JLMrLz/N
	 xvFgFaiB7qBWoPsYE8FQM25PKukELPYcPuCtv0YgOXQQfL0mZGB/w5FlzTuXeeylvsAdC
	 hWrvvB0h9XS7fdZbrmCCU8YLFbnYMS4r6q2lISqE7o/mp+XG9BmqYt4yLPwBmxdlA+eYC
	 qbJCVTgfBy+NjiYGuYgDB6UuEfRSK7Va5xaWGKl5bGvoheIco+JFNKvTkZ+7lS84gfg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=eIxZhBNt;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6FD5C606A31A;
	Mon, 21 Dec 2026 15:57:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=eIxZhBNt
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D32B01F000D9;
	Mon, 21 Dec 2026 15:57:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797868621;
	bh=iel+kltmN7WqNKF5uetbUEBZhpxevouE90bpC7na8qc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=eIxZhBNtpClaDqFB9DuiQMByJu92Te+tA1iAiXwyTSYVvRRuJsiw8W2aOWfHRD6nH
	 dkG/I1HoVdozy8j4BjxXBvAbFdHV7O+A6bqp62VI/+ZMFrnBoxOhxfycRCuLuKweny
	 Rkff064Ju4v2xuShFmOPea18qGF2NhW925DBSRRQ=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Michael Greenberg <michael@greenberg.science>,
	"Christian Brauner (Amutable)" <brauner@kernel.org>
Subject: [PATCH 7.3 068/359] namei: dont count symlinks twice when a lookup restarts
Date: Mon, 21 Dec 2026 16:49:28 +0100
Message-ID: <20261221155107.590387313@linuxfoundation.org>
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
@@ -770,6 +770,11 @@ static void __set_nameidata(struct namei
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
@@ -2699,6 +2704,12 @@ static const char *path_init(struct name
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


