Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797440271;
	b=Q7MfskTtDSWgMd5uQcVC9NpmWLQZ34j+O7TZp7RzLshoWJhf0FDuLXkPaFQ6jEh26KKP
	 QrApGTx1cvAdThTjwxx77Svjikn3Q0Zpw9SJnALH7oBRmdt5k/4kpaKq7yVUsgwgV47QV
	 7JYmpkZifh8dZh7oYrfoqR3c6LSt77CnuEScJQP6hG7e2bi7a9w6CYkKdQvjvqXiarvdo
	 +7VokhAnffA8hnz4mtjyh76MB62yNyq2h1jcCSk/whHFDI0tC2ztZAgFLIsFYoYqCuiLP
	 7Q/rUz1af+NN/pmWpHZsdLMOQbT8Zf0o0EPi0mGCC654lrV9+kNJiu7mGGzRVBlSDYA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797440271;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=r0nVaVsjL7SXu4bO+TVaI2br6fQoDwpo/YkavR1yucQ=;
	b=uuQ012zAfoDENAOelo7GSC+obwTZgFX7j+7HO4SlrLGvSc6aETgBqU+ztXL5kaBfeEWl
	 vEQpz9SrOWMhbrP3oN5GWcXSVFPS6eF8p9dL27aE4RZD4hmiJBeo1rM20m5Ag3uqQzkO+
	 5lFDx+QWzY8B42Vgd35Vy4hV+8gbqSo9cK6BUCaLakRUL7YLdWi8obnGj83FRcZKlFmdJ
	 uYd8JCbDYgnm0oo782kPtkyhgIW+3Wchwbj0kmBylANz4unMziSPuLFSdMrlD6y9s/MeU
	 0RdQQ/Y3cTxSeEAO2y/KRFHkXcjxmCNlmhJnPr2NRTq0xEEU3J3oq20ZrI6LsKVoPew==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Jc4lsD3S;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6975E606A324;
	Wed, 16 Dec 2026 16:57:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Jc4lsD3S
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B56241F00936;
	Wed, 16 Dec 2026 16:57:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797440271;
	bh=r0nVaVsjL7SXu4bO+TVaI2br6fQoDwpo/YkavR1yucQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Jc4lsD3SnTj5JqXU9KWAYaa9Y8M0liSLXtCBOktYhJagZEL16qT3voEhpg3JnxxOW
	 GsSAMPZuNK8wuYL73gH2Kyvq+m2+Nbo9eOCi7RPtpSDKYn300DyCi9lNYD+Wde5dEX
	 rqWGclLXQp4qaly+PwghxKwF3rtS0N+2134jeneQ=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Tal Zussman <tz2294@columbia.edu>,
	Miklos Szeredi <mszeredi@redhat.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 968/986] fuse: convert fuse_add_dirent_to_cache() to use folios
Date: Wed, 16 Dec 2026 15:53:47 +0100
Message-ID: <20261216145352.195834535@linuxfoundation.org>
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

From: Tal Zussman <tz2294@columbia.edu>

[ Upstream commit b8ada80b9d6909c2fdb43f05cdd0ac3133ea776d ]

Replace find_lock_page() and find_or_create_page() with
filemap_lock_folio() and filemap_grab_folio(), and switch the remaining
page helpers to their folio equivalents.

Each index of the readdir cache holds one page of dirents. fuse does not
enable large folios, so these folios are always a single page.

Also write the dirent with folio_fill_tail() and memcpy_to_folio()
instead of open-coding it.

This removes two hidden calls to compound_head() and one of the last
callers of find_lock_page().

Signed-off-by: Tal Zussman <tz2294@columbia.edu>
Signed-off-by: Miklos Szeredi <mszeredi@redhat.com>
Stable-dep-of: 0c3202996b79 ("fuse: fix readdir cache size overflow on 32-bit")
Signed-off-by: Sasha Levin <sashal@kernel.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 fs/fuse/readdir.c |   32 ++++++++++++++++----------------
 1 file changed, 16 insertions(+), 16 deletions(-)

--- a/fs/fuse/readdir.c
+++ b/fs/fuse/readdir.c
@@ -36,11 +36,11 @@ static void fuse_add_dirent_to_cache(str
 	struct fuse_inode *fi = get_fuse_inode(file_inode(file));
 	size_t reclen = FUSE_DIRENT_SIZE(dirent);
 	pgoff_t index;
-	struct page *page;
+	struct folio *folio;
 	loff_t size;
 	u64 version;
 	unsigned int offset;
-	void *addr;
+	size_t folio_offset;
 
 	/* Dirent doesn't fit in readdir cache page?  Skip caching. */
 	if (reclen > PAGE_SIZE)
@@ -66,13 +66,11 @@ static void fuse_add_dirent_to_cache(str
 	}
 	spin_unlock(&fi->rdc.lock);
 
-	if (offset) {
-		page = find_lock_page(file->f_mapping, index);
-	} else {
-		page = find_or_create_page(file->f_mapping, index,
-					   mapping_gfp_mask(file->f_mapping));
-	}
-	if (!page)
+	if (offset)
+		folio = filemap_lock_folio(file->f_mapping, index);
+	else
+		folio = filemap_grab_folio(file->f_mapping, index);
+	if (IS_ERR(folio))
 		return;
 
 	spin_lock(&fi->rdc.lock);
@@ -81,19 +79,21 @@ static void fuse_add_dirent_to_cache(str
 	    WARN_ON(fi->rdc.pos != pos))
 		goto unlock;
 
-	addr = kmap_local_page(page);
+	folio_offset = offset_in_folio(folio, (index << PAGE_SHIFT) + offset);
 	if (!offset) {
-		clear_page(addr);
-		SetPageUptodate(page);
+		folio_fill_tail(folio, folio_offset, (const char *)dirent,
+				reclen);
+		folio_mark_uptodate(folio);
+	} else {
+		memcpy_to_folio(folio, folio_offset, (const char *)dirent,
+				reclen);
 	}
-	memcpy(addr + offset, dirent, reclen);
-	kunmap_local(addr);
 	fi->rdc.size = (index << PAGE_SHIFT) + offset + reclen;
 	fi->rdc.pos = dirent->off;
 unlock:
 	spin_unlock(&fi->rdc.lock);
-	unlock_page(page);
-	put_page(page);
+	folio_unlock(folio);
+	folio_put(folio);
 }
 
 static void fuse_readdir_cache_end(struct file *file, loff_t pos)


