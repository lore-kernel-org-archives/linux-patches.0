Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796911766;
	b=IJOw9sXz94+Q/co4WCDtzHAto03LDubOtBEH0zA53OqQievwBvRLjtUtz1gruhu3EK5X
	 pTqGuSPLvDMLp3v9ncP+Btm+1wOGzjQzPP8iCcPdplwtMBqHu5kqhbY17kTSDgtW+16AV
	 lxwx7ke5ezX+kmZGtYY2dk6G5k0B65R8b4eMW9rpR2fkV6eXIKRdlQWMFIMvLWNa41tKX
	 2EblY2Nx/HFBg8WM0y2N7O9floXV+M0Jxb+Ow6WaAAHVVIb1XKn6Dmp5rigiJF+vC8MKA
	 evVnoQbKAtn2x02ByKSp3Qq6Ll6WFjalVKvqRhXRWDxTb5E31tgl5zJo/87kIpAkgHQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796911766;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=bIzgCL7j9GiSwVqqDZI/hzXbdQRNI66/Rg/8mwmKhPU=;
	b=5IwjVzqjw/flDNa1KDCZMkaIqjOWtabQh7nAUvXLJOgZ9dRoQz4qU5X+uDbIVL3IJtsy
	 s2pHm9ry9+Yzb/X82gsqmQB/7h8vWZ5RPyVeZn+KuwfzudIKOjjv4hG8Q4uyBG5K1IWbM
	 BmA9uP4B/iVeEUZ5xAtGmgQBtNCZxIv+3lycy74qt3qMlGCPuf5mCsryR4byOeOtlrELZ
	 qokoavXD8BOGQJaeTYE/8Jkhql5+7KbOpSNL9LpPr3utMu7kABOkmDr92AFknWXfSJMkQ
	 bU4Y0cudjGjx4n9iBjB8TqafmvcMcyGp4+EGak9wNJNGvNxHH8diZtLtHMlNfXzRsUg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=xfoZD5qy;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4F0A0606A32F;
	Thu, 10 Dec 2026 14:09:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=xfoZD5qy
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A5C211F00936;
	Thu, 10 Dec 2026 14:09:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796911766;
	bh=bIzgCL7j9GiSwVqqDZI/hzXbdQRNI66/Rg/8mwmKhPU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=xfoZD5qyi4AIJHlQFNvpHTz1f6+BLDd1RrMmgx4Zz+uv6dII0BHg5FDH3SkpSLG8T
	 iIg6X28vYm2JlgFl3QW0TkCP5xlf2dypK4h1EBVuSTBulv/SIGJLnXFXENcYFk97B7
	 b11sZCXcNuEwlDJJvsjk3BwiMEcZzZIQtdiCK/ho=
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
Subject: [PATCH 6.18 076/588] ocfs2: dont free a NULL chunk in ocfs2_local_quota_add_chunk()
Date: Thu, 10 Dec 2026 14:32:28 +0100
Message-ID: <20261210134034.015084416@linuxfoundation.org>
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


