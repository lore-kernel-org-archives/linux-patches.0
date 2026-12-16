Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797438579;
	b=jnsrrh/p0gDX2eDBdF2NgjeFdzw1EfYnlecufijJdcbgc8JJCYVXR2P0Uqyp11S81Ee5
	 PCh0zQbwURCf5EQibiZuP4U71e+OY7eX0angFUuYr3UPKv0Kv92Rt0Um3IpBE2BASWHT6
	 ohzLPQd9+LoGBcVpFYwByQhLbL7f8JiT/NenOXbfrbL45sSA/1cNTnYQdDkZEivugLqZc
	 QVyS1wYq/0k9BoaATieSqTt8kJud0+m4vMiQBL7mSbjGrUhjhNaLOfghFAesA1m3nwbqQ
	 GYQu20Db8FGvnH69UziWbVd+34gYqa9vH0eJNPRlsKOUrLeRU0TOv0GuQihtc+hxf3A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797438579;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=tXmzr+AkfpMAUsmQI5zY6TmoZDYyzQ2zFA+tB0nYidw=;
	b=fYfqvKotuzYUysT9Xh7mfKIE9yNzAyHIwLjavDZId9U7N3q1aiO6hGiFxwIEDcSc0e/L
	 Y6AOd9Spc6Qf+NYkwJpRae4J1S7iz29WTYxu8WO1LvmwR+Vba6JwTmKOWhwdKZj3ihWaD
	 QRBxDRV4UmXIqE9VUZuuf7NxWzUuCWRIzsYkKfly/S/StFT0bbUCiqJEaej074Q/MkRcz
	 bUe8jGAfKcJiXugjB0mn0YWT4xMGNWcbC74FbhBH+JBNwxMPgkOYQWzrJlba2aCXubYgw
	 KnOI36fJqLoWQm1cKkhLJtUiYdWhrZSKjynWFwcqirD9WUCNkrUstuK5O3rCKQUa7dw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=YUzmSCXe;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DDA80606A327;
	Wed, 16 Dec 2026 16:29:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=YUzmSCXe
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3D04B1F01566;
	Wed, 16 Dec 2026 16:29:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797438579;
	bh=tXmzr+AkfpMAUsmQI5zY6TmoZDYyzQ2zFA+tB0nYidw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=YUzmSCXet0FlTjr27htE0+XvoHXLWD2waFzr+RzBwZlORmfDvmQ/pESee6SxfJqDl
	 3iWBpH6fxLYgSUH7LZ6k/SnBBL79Vaz32eU6Epbh/t1aq3szgTuAM6qb+xfuW4/2vN
	 YdaY9TN7anCrP7WJC5zPV8+1b2dklFvdN6Wnhomg=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	guolingxing <guolingxing@tju.edu.cn>,
	Zhang Yi <yi.zhang@huawei.com>,
	Theodore Tso <tytso@mit.edu>
Subject: [PATCH 6.18 355/986] ext4: fix folio reference leak in mpage_submit_partial_folio()
Date: Wed, 16 Dec 2026 15:43:34 +0100
Message-ID: <20261216145337.772584298@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145329.350441726@linuxfoundation.org>
References: <20261216145329.350441726@linuxfoundation.org>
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
@@ -2424,8 +2424,14 @@ static int mpage_submit_partial_folio(st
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
 
 	ret = mpage_submit_folio(mpd, folio);
 	if (ret)


