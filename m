Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796914077;
	b=YsjTUfrWpKuil3rKAnYKMOxQd91PGfsUgbS4+GSJ6KHxGJbm4+5nXF1jqMNr5/mKxdpS
	 GN96eBji2paChLM2v9G5HMXs2CVXmvpl1WPq5CV1az9Wkb/6rnaMyEnwicjftIESI0aXi
	 2fjsbPDDTTxPP3NP6ISppPJlOrxr0VW/y+QakJAIWX6KGZDmiiH5mUWz9OH6C2UNacKqI
	 MzhkMtbqPQJXNeEj4xGAp6VHFCxFhhSUm4I/jiOhCpScpkR5jM/0shZyZAQgHY68n8q+r
	 ggGX85wnZoex68o5w1uXT50iF7Cdxer6vY9nelMeDBg1F7+yQ2mbXw1cCfGNE2MpPpQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796914077;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=xq0iuumfB2q7ODEfFQws86Vg0zonsvdHE+wcv0WX87o=;
	b=4tCGdb+ermOsI3pdFoqV/yyQ5Jve5G5+pc2w40yLRuBaaTQKU9+UsdBCn/LyehgSdy3H
	 rOQB5OkEMZ7KjEkYLyXlNrLT/q7HhwKmwPQ4jZ2qx6wAiqBksMtnWgIFVAnFk3aXx1ogr
	 wD52tx6b+zOhjzhqiihw1k3ndEJsh6+Y4XwR6Aa64wb8sftQy5oRgrLrEgFJtBjlHY4bS
	 2QqLUXDaN2/9wQkFca3v/r34QTFHTb2ah8o4wHHCNbrg9iyPUEb7gp3TvT/t6wqga95p2
	 NKca3qHkASxMUSyh+BTxE9eaZk7BPos/ilwsMMxmbyfkqf+guC7ixU3ewTvoqDbNYLA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=171uSoSD;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EDF5C606A330;
	Thu, 10 Dec 2026 14:47:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=171uSoSD
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 23DCB1F00A06;
	Thu, 10 Dec 2026 14:47:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796914076;
	bh=xq0iuumfB2q7ODEfFQws86Vg0zonsvdHE+wcv0WX87o=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=171uSoSDrb6tiLy73EPxSRmtmZkFmRjz32j/MsJJ54bNax+Jf4ItFv7n4Rc7Wcd8Y
	 EZ7J/zCX9AVuxOuDNTwa3ugAHC9z1QwdxirImZ/CnVsgOaWa69IDVNJPCNuFiTNmJv
	 kKqVMi4cw7BRfdrYxTm2SdUjJj3xE5svmllwVOBU=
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
Subject: [PATCH 6.12 137/592] ocfs2: dont free a NULL chunk in ocfs2_local_quota_add_chunk()
Date: Thu, 10 Dec 2026 14:33:28 +0100
Message-ID: <20261210134035.924454109@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134032.263532301@linuxfoundation.org>
References: <20261210134032.263532301@linuxfoundation.org>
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


