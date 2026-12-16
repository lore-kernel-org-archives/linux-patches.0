Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797435701;
	b=Bi71AypP0B93KTn2HGQx6D8zcD5dnK7Oo5Z8m55JbOOHYB9LQvfv3GgN+nDf7ioWwsUe
	 98T2aBvYD11ILAhe2nydulpRQrglN4PS+iMAFJ89Mc7462gYmvlc2WrgmjFj2SAGhuRmY
	 5edHQZ1fb0TnZRP8d0qBDbabpbq2xynYcP/HYmIQGkXYVjQnbY49tG8iGu4X0cBMKRKDq
	 unRMU7aij4MegwVg+hNm5en5sGfOru7ajRVPePE1VXdk+2Ye4dNk8Hd0yfNUqeuVfAzK2
	 nlO24XxSXwmNaTz/gWhm39nF/lv46GhXPisKbAkFMhc8HX0+hEgj9Y4+1dbN2ZCe3hQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797435701;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=wIxN51fW3/OAItWFEde3l3Orfjpyjv0o+KY1YXKtcMo=;
	b=KhfEAiZCCxuESYMBa4pkIhsD4Y1sYCCj2RO8eXAdZu/382hYnoezcReZbfmCpGCqWz7Q
	 SVzV2J7KgD2nbLHu/tfTgDwAz1hKDC5QXMQ0jFQ4D8Q+R7f37HN47+sZG1GlukR2LfRET
	 kdDcjoPZyMbQf7UlMxKv5BIEAAZenuikdMHZjCJzW7QDyiFYGWyWX3RXNc234SfKgLDuI
	 1yQbSo+Z8fYSzwt4nbnY8SEzzE8tFdQombZqsm/9MkciVDTJ3xiW/ai06B2vM2A3eHRh+
	 PZ5HUHz244nRBGhR7lZWBGA3dNkWRRvNEXjU70mzIYATdBrV+pJWtJ7LkZ/zJEDijeg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="ArhuP/2V";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2CE66606A31D;
	Wed, 16 Dec 2026 15:41:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=ArhuP/2V
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7FCBF1F00936;
	Wed, 16 Dec 2026 15:41:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797435701;
	bh=wIxN51fW3/OAItWFEde3l3Orfjpyjv0o+KY1YXKtcMo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=ArhuP/2VTXOi0vz8fG+HiFk44DyBZ6S25D52x0OijoH9MR3iy4ltEUcYC4Y4XV8ai
	 3DWWocpfj3i6RIWqDWwwusYUE44tPx8UAVPvV3Dkp9I3DLDtoRvLhZea2UEa3tVSgS
	 4/y7DgC/pOaS1T1k5EDEVBjTCQjKMtJ48UKehKaI=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	"Christian Brauner (Amutable)" <brauner@kernel.org>,
	Bernd Schubert <bernd@bsbernd.com>,
	Miklos Szeredi <mszeredi@redhat.com>
Subject: [PATCH 7.3 0794/1124] fuse: make readdir requests big enough for the largest dirent
Date: Wed, 16 Dec 2026 15:48:55 +0100
Message-ID: <20261216145402.709415969@linuxfoundation.org>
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

From: Christian Brauner <brauner@kernel.org>

commit 3c8dc614fb628cdc5e1ed142f4ef21d0897981f8 upstream.

Since commit 27992ef80770 ("fuse: Increase FUSE_NAME_MAX to PATH_MAX")
a dirent can be larger than a page. But the readdir request can still be
a single page, for a small getdents() buffer or when alloc_pages_bulk()
didn't give us more. The server can't fit the dirent and sends an empty
reply which we take as end of directory. So the long name and all
entries after it silently disappear.

Make the request big enough for the largest dirent the server may send.

Fixes: 27992ef80770 ("fuse: Increase FUSE_NAME_MAX to PATH_MAX")
Fixes: 4dd6f6d3085a ("fuse: back uncached readdir buffers with pages")
Cc: stable@vger.kernel.org # v6.15+
Signed-off-by: Christian Brauner (Amutable) <brauner@kernel.org>
Reviewed-by: Bernd Schubert <bernd@bsbernd.com>
Signed-off-by: Miklos Szeredi <mszeredi@redhat.com>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 fs/fuse/readdir.c |   22 +++++++++++++++-------
 1 file changed, 15 insertions(+), 7 deletions(-)

--- a/fs/fuse/readdir.c
+++ b/fs/fuse/readdir.c
@@ -342,17 +342,23 @@ static int parse_dirplusfile(char *buf,
 	return 0;
 }
 
-static struct page **fuse_readdir_alloc_buf(struct fuse_args_pages *ap, size_t *bufsize)
+static struct page **fuse_readdir_alloc_buf(struct fuse_args_pages *ap, size_t *bufsize,
+					    size_t minsize)
 {
 	unsigned int i, nr_alloc, nr_pages = DIV_ROUND_UP(*bufsize, PAGE_SIZE);
+	unsigned int nr_min = DIV_ROUND_UP(minsize, PAGE_SIZE);
 	struct page **pages = kzalloc_objs(*pages, nr_pages);
 
 	if (!pages)
 		return NULL;
 
 	nr_alloc = alloc_pages_bulk(GFP_KERNEL, nr_pages, pages);
-	if (!nr_alloc)
-		goto free_array;
+	/* The bulk allocator may stop early, but the largest entry must fit. */
+	for (; nr_alloc < nr_min; nr_alloc++) {
+		pages[nr_alloc] = alloc_page(GFP_KERNEL);
+		if (!pages[nr_alloc])
+			goto release_pages;
+	}
 
 	if (nr_alloc < nr_pages) {
 		nr_pages = nr_alloc;
@@ -373,8 +379,7 @@ static struct page **fuse_readdir_alloc_
 	return pages;
 
 release_pages:
-	release_pages(pages, nr_pages);
-free_array:
+	release_pages(pages, nr_alloc);
 	kfree(pages);
 	return NULL;
 }
@@ -389,10 +394,13 @@ static int fuse_readdir_uncached(struct
 	struct fuse_io_args ia = {};
 	struct fuse_args_pages *ap = &ia.ap;
 	void *buf;
-	size_t bufsize = clamp((unsigned int) ctx->count, PAGE_SIZE, fc->max_pages << PAGE_SHIFT);
+	/* Room for the largest entry the server may send, a direntplus. */
+	size_t minsize = max(PAGE_SIZE,
+			     FUSE_DIRENT_ALIGN(FUSE_NAME_OFFSET_DIRENTPLUS + fc->name_max));
+	size_t bufsize = clamp((unsigned int) ctx->count, minsize, fc->max_pages << PAGE_SHIFT);
 	u64 attr_version = 0, evict_ctr = 0;
 	bool locked;
-	struct page **pages = fuse_readdir_alloc_buf(ap, &bufsize);
+	struct page **pages = fuse_readdir_alloc_buf(ap, &bufsize, minsize);
 
 	if (!pages)
 		return -ENOMEM;


