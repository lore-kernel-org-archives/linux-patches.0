Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796910290;
	b=Ey5dGEyi+wFAElFzfcXroYs+qW3qDwfN36LscNjcTbIORA4yGCOUJBS3yg8EqGRdEpdM
	 9pZFnTOZnlUNxRPHSTByUViw4Gae/aAVycpUEqJNMTAV4QAhZBjciuqIoF+4ZIe/SVzS0
	 7AfOarE+2MPWXv6A02ak43BL2Crw9/TKkNGGaCu16dhMZK7YhDpxxOcJwn/fiPYNAhZZZ
	 AgJ6G8ot2za9F9Wr63QtjSSApR6oqXOyRhRzv9M1bLJiBAHpP6cnFqxv2yf6Jo5b+x3DO
	 GlTBZh17sitcwZ/4pZ4HlxkDOttqxM+zJ8Dm5svl/vphdhJogAhDMIDgxodk2+jQNGQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796910290;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=5/dtw1qFSibgO6k2ZWK5PBnAAQTBj8QcJexvqneT22c=;
	b=XPvceGwnjWVnGMkH7k4Pcs7/bBWP0RvscMdMT78oUYniYU6iTflNMkdNNY4/V/ljqRGV
	 RHjUHln46Kl0EjA4gjf4a1Gm9oskoWiLyYGspvt5bY8CsCf/l9yaOfig4TyRquaJxD0E0
	 9aG0IQN+QtFxnTqGqZevCg9j5odBg3znCMmRreelccydnO4dzA3hTii6//2kJmUp81un1
	 qg4L7sb88tDgc5savwB4ogGwjpk+ORvlbY2SA8ndlgK6ZqhkchZH0l5MNy3ZzYTteFPDo
	 IYVY2txYuyJbBt5hnW6kxptlM3oiYpw6YOofJwo7ODGep5D92EQ6gKxBIuNqj6ezW/w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=hbYaVQjk;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B7167606A31A;
	Thu, 10 Dec 2026 13:44:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=hbYaVQjk
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1A7921F0092B;
	Thu, 10 Dec 2026 13:44:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796910290;
	bh=5/dtw1qFSibgO6k2ZWK5PBnAAQTBj8QcJexvqneT22c=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=hbYaVQjkTtKtFGwrCYCyCM9EA3JLCdh4GSL4UJJVKI8G9uWhdv4lbpGQRbTUOBrBA
	 JJ6NkNiy0dz4MHVrOvqf1+khrWc5uHU0FIBHMoMpU+VHBb3SsEfB3OEFgsgxlX4CID
	 fmlXN7hLUDp9dKp09HskUm8d0PORkMSXWxok4j3U=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Zijie Zhao <zzjas98@gmail.com>,
	Andrew Morton <akpm@linux-foundation.org>,
	Joseph Qi <joseph.qi@linux.alibaba.com>,
	Jan Kara <jack@suse.cz>,
	Mark Fasheh <mark@fasheh.com>,
	Joel Becker <jlbec@evilplan.org>,
	Heming Zhao <heming.zhao@suse.com>
Subject: [PATCH 7.3 060/509] ocfs2: dont free a NULL chunk in ocfs2_local_quota_add_chunk()
Date: Thu, 10 Dec 2026 14:33:27 +0100
Message-ID: <20261210134024.909371527@linuxfoundation.org>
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

From: Zijie Zhao <zzjas98@gmail.com>

commit f437c9599d6906fd54fd09be6baebd7c6ef03e99 upstream.

ocfs2_local_quota_add_chunk() allocates the in-memory chunk only after the
local quota file has been extended.  If ocfs2_extend_no_holes() or
ocfs2_simple_size_update() fails, for example with -ENOSPC on a full
filesystem, or if kmem_cache_alloc() fails, the function jumps to the out
label with chunk still NULL.  The out label then calls
kmem_cache_free(ocfs2_qf_chunk_cachep, NULL).

Unlike kfree(), kmem_cache_free() does not accept NULL.  It calls
virt_to_slab() on the pointer and reads the struct page derived from
address 0.  This can oops, or warn about freeing an object that is not
from a slab page.

Allocate the chunk before the file is extended and return right away if
the allocation fails.  Every jump to the out label then has a valid chunk
to free.  A failed allocation also no longer leaves the local quota file
grown by two unused blocks.

Found by a static analysis tool.

The fix and this changelog were drafted with AI assistance (Claude Code,
with a second review by OpenAI Codex), then reviewed by the submitter.

Link: https://patch.msgid.link/20261130-kbug-l1059-ocfs2-quota-v1-1-ea88bd28639b@gmail.com
Fixes: 9e33d69f553a ("ocfs2: Implementation of local and global quota file handling")
Signed-off-by: Zijie Zhao <zzjas98@gmail.com>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Reviewed-by: Joseph Qi <joseph.qi@linux.alibaba.com>
Reviewed-by: Jan Kara <jack@suse.cz>
Cc: Mark Fasheh <mark@fasheh.com>
Cc: Joel Becker <jlbec@evilplan.org>
Cc: Heming Zhao <heming.zhao@suse.com>
Cc: <stable@vger.kernel.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>

 fs/ocfs2/quota_local.c |   13 +++++++------
 1 file changed, 7 insertions(+), 6 deletions(-)
---
 fs/ocfs2/quota_local.c |   13 +++++++------
 1 file changed, 7 insertions(+), 6 deletions(-)

--- a/fs/ocfs2/quota_local.c
+++ b/fs/ocfs2/quota_local.c
@@ -999,6 +999,13 @@ static struct ocfs2_quota_chunk *ocfs2_l
 	struct buffer_head *bh = NULL, *dbh = NULL;
 	u64 p_blkno;
 
+	chunk = kmem_cache_alloc(ocfs2_qf_chunk_cachep, GFP_NOFS);
+	if (!chunk) {
+		status = -ENOMEM;
+		mlog_errno(status);
+		return ERR_PTR(status);
+	}
+
 	/* We are protected by dqio_sem so no locking needed */
 	status = ocfs2_extend_no_holes(lqinode, NULL,
 				       i_size_read(lqinode) + 2 * sb->s_blocksize,
@@ -1014,12 +1021,6 @@ static struct ocfs2_quota_chunk *ocfs2_l
 		goto out;
 	}
 
-	chunk = kmem_cache_alloc(ocfs2_qf_chunk_cachep, GFP_NOFS);
-	if (!chunk) {
-		status = -ENOMEM;
-		mlog_errno(status);
-		goto out;
-	}
 	/* Local quota info and two new blocks we initialize */
 	handle = ocfs2_start_trans(OCFS2_SB(sb),
 			OCFS2_LOCAL_QINFO_WRITE_CREDITS +


