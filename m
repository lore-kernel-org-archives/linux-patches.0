Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796915669;
	b=mOhDACc13Mgg6anOs2kH0hQxNFsSyKs1RkTk5soVMF8/OEmTh6SE1jFXup3lXot/Ogqj
	 HXnM1GJ4D+epumVSwUBT4oS4t3WXm5C72I60u2wNEauTomve8JAnM1gJjoeAdnlgn/hVt
	 l+NT2GoQzmTdzHrxuF/dxzXBA5QxRL90xAihoBN/icpfeiWCgmKewxUBn++oLK+7PQB4S
	 q8DY8VW93frK0cT5tJbKKXEebjr+HU0ucGvWWuG4+4xjEVQKM9uKj68ANG52lg5Y2RO37
	 wycRUxNeq+KGr21jPALxhDwR7ta9z74nq/8EuViMDbaZriKjrjbF/8FLQ9yqVCjAfZg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796915669;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=CXKAOGrCkfVPATrS88LEHWo/NN/XdaasvsEZSEbz9Fo=;
	b=qd7EmQW2IjF76i6+342mTWycRkcfKN8CwpvCxuzBnC02tKu1naYfFuxyVyfZsOmUKQV/
	 hrzLGp3RE4TcZ5sh9QBlc60SxxMXcINoE4vxY7z75YfxgeXip4Nm1mxfrdojJP8bB4a//
	 c7x/szVIegJ4N2ofwVClMdHnPvHcxrmjWGQBvuNXOceEt3QGN4zQp7flEELiV5YjiDyrN
	 pK89f8Oehx3tmz59WUkI3UYyZfpliFkUtcS6RzY4Sgc/JYb7aIqGweZOAikwrlDnNrtIs
	 U7f6BdHjbJX88Dl1iWPu/kZFwKK4+RP9bBak4W1JbeZA9Qn2pnZP1N8fTbqHIxTXaDA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=yizpOahs;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9AFA4606A330;
	Thu, 10 Dec 2026 15:14:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=yizpOahs
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BE1C91F00936;
	Thu, 10 Dec 2026 15:14:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796915669;
	bh=CXKAOGrCkfVPATrS88LEHWo/NN/XdaasvsEZSEbz9Fo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=yizpOahsSw11vP6Ih8WyV9PNzyj6X0DU+bee9wYOlY7IKyWhD/i5K11RRSAsYeov0
	 WBdGUuq9IzvRoM1AcKOvDUiZT1MEOg6w8ycLfkk0mLKo5CNgZnlmMwe72fNfzoWKez
	 iBynN/Ia6Ahi3qYiQO9lK9X+XW3pbvcQ0iZLBP9g=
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
Subject: [PATCH 6.6 116/502] ocfs2: dont free a NULL chunk in ocfs2_local_quota_add_chunk()
Date: Thu, 10 Dec 2026 14:34:24 +0100
Message-ID: <20261210134026.283628441@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134023.102649807@linuxfoundation.org>
References: <20261210134023.102649807@linuxfoundation.org>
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
@@ -996,6 +996,13 @@ static struct ocfs2_quota_chunk *ocfs2_l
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
@@ -1011,12 +1018,6 @@ static struct ocfs2_quota_chunk *ocfs2_l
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


