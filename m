Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797434588;
	b=44NDm4gx9XJuXFHczbazHHPGzqVC7zOeUpAhUtUuOlOIkZCVj6XWdnyO6aE/c0o4HZXU
	 NaUTjaFhdEzR8mfgYzqH3+nblEF+lsucrBBEdeDPbGFIuZvG4SAINcTzWNy5TiJetxEXE
	 45Uq/EI33qs8gbUK8RTVSj4RLPM3rY+2Jwiaj1+N4T3bcMUXFdK+eXjvmpjS7vbX2SSIA
	 0pBhPqiRluRm8zu4QotycH6Ha5vqUniR43o06OfA2jIuOrpgKPAjiBoeGAh49LXdFxttg
	 DFieGTSE81tl3uP6IAfL3yddTqA8bliVHemylRnbnCpiTVXyj9v3O6Sk00Y5ibEJfNA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797434588;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=uGhaSS4+z9zYwM2DOEXZUUEKEw59fZV1q/VDcqklFW8=;
	b=wia7ZqbW+JQR+37NeURDBCBz3O571b6x2PMRxSRDX0LpvtrrQu4K7n9HI1s2qy145Qwl
	 jC+b1CxIH70xn4UqeOKfIERw6cNANXYWbfZfg0eQN+k5LF0lAAj4J0VxCZSPZ8PS3cAOo
	 qSQBfbVDhVRRyYh7N9Hw9DX3FyGYezCjZZIUJtdQsqyWFwDdy+UOxAXS801rgApVh7fQt
	 9xQ7LV1IsO0BZT//6UHafB/yMbMW2nCk+Mii4obTAHyWrhf6bF1vERUr2w6ipxDT3nqUN
	 h8In9Re0XX2SThkGIxfB5jdtGfaB9W4v67Da71VpAa/wEYuW+Ra1d3Kx/FvbYJjfP8A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=MGQIXe8g;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B87B8606A31D;
	Wed, 16 Dec 2026 15:23:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=MGQIXe8g
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 18ABC1F00936;
	Wed, 16 Dec 2026 15:23:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797434588;
	bh=uGhaSS4+z9zYwM2DOEXZUUEKEw59fZV1q/VDcqklFW8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=MGQIXe8gvPVs+vEYnXcxc6l209ZiVWyf9AcLEgncf4Y0NHPGL0RtDRhQFP4XGySEh
	 isuFD5/sclORye02KEZIVABLC/kjVnofx0AlGFAK7DNsnVnFOCXmDRc91XJlpujjVU
	 50txhT/m72NQQOPkIJsI3fWeL0kaUocOVoCt0Ljc=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	guolingxing <guolingxing@tju.edu.cn>,
	Zhang Yi <yi.zhang@huawei.com>,
	Theodore Tso <tytso@mit.edu>
Subject: [PATCH 7.3 0397/1124] ext4: fix folio reference leak in mpage_submit_partial_folio()
Date: Wed, 16 Dec 2026 15:42:18 +0100
Message-ID: <20261216145352.343871968@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145342.712504757@linuxfoundation.org>
References: <20261216145342.712504757@linuxfoundation.org>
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

From: guolingxing <guolingxing@tju.edu.cn>

commit 0a10fca0f1545af1f9b55323b8d6958c12c7a7a6 upstream.

mpage_submit_partial_folio() obtains a folio reference with
filemap_get_folio(). If the subsequent position check fails, it
returns -EINVAL without dropping that reference.

Call folio_put() before returning from this error path. Leave the
folio locked so that the caller can invalidate and unlock it through
mpage_release_unused_pages().

Fixes: ded2d726a304 ("ext4: fix stale data if it bail out of the extents mapping loop")
Cc: stable@vger.kernel.org
Signed-off-by: guolingxing <guolingxing@tju.edu.cn>
Reviewed-by: Zhang Yi <yi.zhang@huawei.com>
Link: https://patch.msgid.link/20261016142524.655789-1-guolingxing@tju.edu.cn
Signed-off-by: Theodore Ts'o <tytso@mit.edu>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 fs/ext4/inode.c |    8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

--- a/fs/ext4/inode.c
+++ b/fs/ext4/inode.c
@@ -2425,8 +2425,14 @@ static int mpage_submit_partial_folio(st
 	 */
 	pos = ((loff_t)mpd->map.m_lblk) << inode->i_blkbits;
 	if (WARN_ON_ONCE((folio_pos(folio) == pos) ||
-			 !folio_contains(folio, pos >> PAGE_SHIFT)))
+			 !folio_contains(folio, pos >> PAGE_SHIFT))) {
+		/*
+		 * Leave the folio locked so that the caller can invalidate
+		 * and unlock it through mpage_release_unused_pages().
+		 */
+		folio_put(folio);
 		return -EINVAL;
+	}
 
 	mpage_submit_folio(mpd, folio);
 	/*


