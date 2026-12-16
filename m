Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797436643;
	b=B/B2YTX7EDqlt4JO9iHV9s/vhC2XTg2Deqor+ThYD6GPFICWiBi6UtBzvKvsxNaMdoMP
	 WBbykX9xDD1Z2wGbLoBhKNlOty0pukOD4OyvmmJQ9TB3wZ8IeRzDidT0SEaFO3xpU0gCa
	 Eh9pukLuMSZtjVhref37Mj5NYJShL71YEX7nLKkclbnL6Hc4Ff5ZahsGpSUfmR2Dda8iJ
	 md4LsHrqTNKY6AsoWVT6orSb9Qo5aoHh+nEQPl+9vbWO435SbSWGUMp38WPzgggNNfGNN
	 1NXGs9Vo/4LtwxoVRl/LwefMfTdivhWA+wrxkWrdEM5lbRv2uMqbwW6JZpzdrk2wC4g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797436643;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=7stbdM+MNyYrG9DCqX9kgo+meP7qKcSCjnLrYky52d4=;
	b=UYCQRh2nsqcuD3kXSOsozfO/OoUzQqjyIfcqyw4NZTWfLpTJKMMMXw03aNCQY7mai9b1
	 sp0L5cCCvRdjcAfHKGjxHpAGUba+bdMZQgWpUnheIpagJSMzJaGHJ2ijB1NzQSFgmwjJP
	 FddWPf14klg2CdhROr319DZhKQEartJ+0l84DH7Few+Njh6ug9gxYE6CWRD3pT7RA6b/e
	 QSWM8B0uxUh3SJ9CGWbV4BKmA7YQusHv1m8G+PH34Dj9Ak2EQmjuhP4p4RECqslXvvvDO
	 WOjlbdcWjYM1wlBf0sWsf4GgfgMHoFL3W4BpG1sLJPRxp6soHWkjmXgFnj/Ew+gN+gQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=abcoxnj3;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 74FEB606A31D;
	Wed, 16 Dec 2026 15:57:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=abcoxnj3
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CB4021F00936;
	Wed, 16 Dec 2026 15:57:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797436643;
	bh=7stbdM+MNyYrG9DCqX9kgo+meP7qKcSCjnLrYky52d4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=abcoxnj3bNejDWRBOb3UQCudxfGjYSBqTx2KCIrJyu+HrxoUd19y4aJg0PDxI4+9V
	 0iVbdXwSt6Sy3nkZ6Eoy2pcTzY0/pVeu3rOOr9SaZXlYVs2FP85HAXRACF6id+Drca
	 is4I4ifjhPdhl92Sq9CXFtMaTRjfC+BOgiA8fqEc=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Sashiko <sashiko-bot@kernel.org>,
	Miklos Szeredi <mszeredi@redhat.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 1110/1124] fuse: fix readdir cache size overflow on 32-bit
Date: Wed, 16 Dec 2026 15:54:11 +0100
Message-ID: <20261216145410.670343656@linuxfoundation.org>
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

From: Miklos Szeredi <mszeredi@redhat.com>

[ Upstream commit 0c3202996b79d2c9fa55e95cc821cee1b37df3df ]

fuse_add_dirent_to_cache() computed the new size of the readdir cache as

	fi->rdc.size = (index << PAGE_SHIFT) + offset + reclen;

where index is a pgoff_t.  On 32-bit architectures the shift is
evaluated in 32-bit arithmetic, so it wraps once the cache grows beyond
4GiB (page index 1048576), and the truncated result is then stored into
the 64-bit fi->rdc.size.

Instead of fixing up the shift, keep the position of the new entry in a
loff_t from the start and derive the page index from that.  The same
value is used both for the offset within the folio and for the new cache
size, so no 32-bit intermediate remains.

Fixes: 69e34551152a ("fuse: allow caching readdir")
Cc: stable@vger.kernel.org
Reported-by: Sashiko <sashiko-bot@kernel.org>
Closes: https://sashiko.dev/#/bug/linux-4b4222e6-7496-43b6-a0cd-fbd47bdeddb0
Signed-off-by: Miklos Szeredi <mszeredi@redhat.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 fs/fuse/readdir.c |   12 +++++++-----
 1 file changed, 7 insertions(+), 5 deletions(-)

--- a/fs/fuse/readdir.c
+++ b/fs/fuse/readdir.c
@@ -35,7 +35,7 @@ static void fuse_add_dirent_to_cache(str
 	size_t reclen = FUSE_DIRENT_SIZE(dirent);
 	pgoff_t index;
 	struct folio *folio;
-	loff_t size;
+	loff_t size, cache_pos;
 	u64 version;
 	unsigned int offset;
 	size_t folio_offset;
@@ -56,12 +56,14 @@ static void fuse_add_dirent_to_cache(str
 	version = fi->rdc.version;
 	size = fi->rdc.size;
 	offset = offset_in_page(size);
-	index = size >> PAGE_SHIFT;
 	/* Dirent doesn't fit in current page?  Jump to next page. */
 	if (offset + reclen > PAGE_SIZE) {
-		index++;
+		cache_pos = PAGE_ALIGN(size);
 		offset = 0;
+	} else {
+		cache_pos = size;
 	}
+	index = cache_pos >> PAGE_SHIFT;
 	spin_unlock(&fi->rdc.lock);
 
 	if (offset)
@@ -77,7 +79,7 @@ static void fuse_add_dirent_to_cache(str
 	    WARN_ON(fi->rdc.pos != pos))
 		goto unlock;
 
-	folio_offset = offset_in_folio(folio, (index << PAGE_SHIFT) + offset);
+	folio_offset = offset_in_folio(folio, cache_pos);
 	if (!offset) {
 		folio_fill_tail(folio, folio_offset, (const char *)dirent,
 				reclen);
@@ -86,7 +88,7 @@ static void fuse_add_dirent_to_cache(str
 		memcpy_to_folio(folio, folio_offset, (const char *)dirent,
 				reclen);
 	}
-	fi->rdc.size = (index << PAGE_SHIFT) + offset + reclen;
+	fi->rdc.size = cache_pos + reclen;
 	fi->rdc.pos = dirent->off;
 unlock:
 	spin_unlock(&fi->rdc.lock);


