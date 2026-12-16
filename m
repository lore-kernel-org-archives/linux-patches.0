Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797440265;
	b=gmp8/pTexoQ/gwNo7SURe5bzljyTyyOcOpZ5Nt8+G2Vw5jeMdMbQykypO1jW9NhxUtZA
	 gvxSwhJJS1MWQy+yMdMgB8L9KNJ696j0HpMsrAel+q8OH/pnk7drY5Wl3y5OCp8xrIzJP
	 DSUeftDogSRJpD1a6btO7iCIC8k2kgv4JmiMInq637/4hXb52w7XL/0IVIX8JqFR056EA
	 Q+lMz8VJ1h/iaS4aeah4WxItWdtPFHKW4qjHcIs7E0660MZs/+Up6OyQPaFK1+S19Qf2i
	 BRTLmJedPYXvn2GGRVX3nc4v1hBvOzO2MKcfZGXXZ3IBjnoD2uJ592pCwtAYS86O69w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797440265;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=qqpBEKro1Y3TPuC36MG90dCJlGvATLxTfSxIC6GGwoQ=;
	b=RmDGJ4oAbeouVXfmRhz6UMh9cU4pi2BnWfs+axnl0jZ2FWScC+w5Kzl8UUiqkU1JpG8l
	 N+gncn3CNY+QTgJM0sg4HywBp5eR28BIUHi/rBFQZ3u3AxPalDMV3QlSBeAI8Fk0qESjV
	 qGnYDKBofzp1CMtqawoZrAJ0HHiqkxKOIGMtA5E1eHfd20yjs1v1jjWaUIyR4+OheWsG/
	 ehwXSCl7JfiKqMaXF3nwiJd4ALDMGjKSEkhLKuwND+Rms4vMCIjt37s7FaLEM3K5zP71i
	 afGC/6ON4tmJdA3xv8h0wPAiAIMLAlqxIxkUw8so8QjV3OQyEJxPIlnMftkBpUnppvg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=KyepEbBR;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C6B9C606A333;
	Wed, 16 Dec 2026 16:57:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=KyepEbBR
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 187851F00936;
	Wed, 16 Dec 2026 16:57:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797440265;
	bh=qqpBEKro1Y3TPuC36MG90dCJlGvATLxTfSxIC6GGwoQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=KyepEbBRFMzRQA2zNtuvSwKFu1imVkCg30NH7CBwd/WF/92N16J6TbPAmQYUvv9J4
	 o8FXshLUqeJvmIcFz1wtw2wSJzz0MTNU3jXzC4G2AfSpRbm017WZz2/NYxZQwjm7/g
	 ThZs3rcLfzy7EBZtiXt10SIj+K6pyXasrwZ4/GZI=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	"Christian Brauner (Amutable)" <brauner@kernel.org>,
	Bernd Schubert <bernd@bsbernd.com>,
	Miklos Szeredi <mszeredi@redhat.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 966/986] fuse: make readdir requests big enough for the largest dirent
Date: Wed, 16 Dec 2026 15:53:45 +0100
Message-ID: <20261216145352.146527984@linuxfoundation.org>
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

From: Christian Brauner <brauner@kernel.org>

[ Upstream commit 3c8dc614fb628cdc5e1ed142f4ef21d0897981f8 ]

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
[ sashal: Retained kcalloc() instead of upstream's kzalloc_objs() in fuse_readdir_alloc_buf(). ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 fs/fuse/readdir.c |   22 +++++++++++++++-------
 1 file changed, 15 insertions(+), 7 deletions(-)

--- a/fs/fuse/readdir.c
+++ b/fs/fuse/readdir.c
@@ -345,17 +345,23 @@ static int parse_dirplusfile(char *buf,
 	return 0;
 }
 
-static struct page **fuse_readdir_alloc_buf(struct fuse_args_pages *ap, size_t *bufsize)
+static struct page **fuse_readdir_alloc_buf(struct fuse_args_pages *ap, size_t *bufsize,
+					    size_t minsize)
 {
 	unsigned int i, nr_alloc, nr_pages = DIV_ROUND_UP(*bufsize, PAGE_SIZE);
+	unsigned int nr_min = DIV_ROUND_UP(minsize, PAGE_SIZE);
 	struct page **pages = kcalloc(nr_pages, sizeof(*pages), GFP_KERNEL);
 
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
@@ -376,8 +382,7 @@ static struct page **fuse_readdir_alloc_
 	return pages;
 
 release_pages:
-	release_pages(pages, nr_pages);
-free_array:
+	release_pages(pages, nr_alloc);
 	kfree(pages);
 	return NULL;
 }
@@ -392,10 +397,13 @@ static int fuse_readdir_uncached(struct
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


