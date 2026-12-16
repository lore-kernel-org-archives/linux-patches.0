Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797440268;
	b=A8YXA/H479D1x6jcMkCs+sJLPYyt7Vsb5P2yshrR/vC5tdLzFZVVckmIq1h0QcfxBSn4
	 XQY1IaCKzR0zUg2rlxFYisVCs9pT6pjvWvNU9FMZKDokJsmyi9OS2CNMz1ypw9N1k2k08
	 fCnx+8/wjgQtA2sli0lIi10vCstf0jj3jKEDwrp/3DXrQX+viQwnwvOLiiGm8ZolgbxfJ
	 4RR+L9VouVUIIun5SeYfJBaI+Dc7Mop0AKPdTIdvPJOzi7gAiKSQAh+LL0qblhJzbAbz2
	 znSbuZHq1deRSHrbH61E0dCiFCHOH54IBSSZpcRWt/KtosWf6fHWUhiqblKFXYNURdQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797440268;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=PAApCMTjLUUCaYzrIjmApv9aEhtnT5IQ4uZHBZj6mgA=;
	b=2TADOjWlw0n8Gd+LqioBn54TO2l7sZV/XZi/De5JdlqE6QRuvJ0oMC2+GqxFQEivkwy4
	 9UmkIVy0Akt4gM7xdiX//aScqpQA352lbw+/utohVPH8FxF58NH0aZv4RXrlpOLLyN5+K
	 m7r1nxtxJp9niBbZkkOcHtoBkyDMGeebUC89aFLnBdO3inxbXLJDoCG90NrG0AYsgiMF/
	 c8KleotfPYuxcz7oSSRFAkl4ugxYc3hcpMk7+VHvSs/DOHwm7A1LbFszjn2eiroEsAynK
	 RE+/ZIAJGclwsNinTZVnEn1T2NTWJojiJVoO670s2ZC/xHOsWpSUnTvHLA7mfApOQ0A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=cn2CMLV4;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 76762606A321;
	Wed, 16 Dec 2026 16:57:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=cn2CMLV4
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D24D71F00936;
	Wed, 16 Dec 2026 16:57:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797440268;
	bh=PAApCMTjLUUCaYzrIjmApv9aEhtnT5IQ4uZHBZj6mgA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=cn2CMLV4mfCvSuVWtUXw6R/7giffnKeUGZfjxX/TyTEgvwETaxmMcjK4csDnW26YR
	 zVPg67lwd1L4Kf56Q61ijEGs062k/ToCiQSSnEWKbmTaC7DIuP2vJGtopnBsZ/EZU8
	 f+DKKmPDHLk1Nf6OyqNfbAU7dHNjZWqQ2CBLPXak=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	"Darrick J. Wong" <djwong@kernel.org>,
	Horst Birthelmer <hbirthelmer@ddn.com>,
	Joanne Koong <joannelkoong@gmail.com>,
	Jingbo Xu <jefflexu@linux.alibaba.com>,
	Miklos Szeredi <mszeredi@redhat.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 967/986] fuse: use offset_in_page() for page offset calculations
Date: Wed, 16 Dec 2026 15:53:46 +0100
Message-ID: <20261216145352.170567451@linuxfoundation.org>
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

From: Joanne Koong <joannelkoong@gmail.com>

[ Upstream commit 8d306cbffc2ee0f3251c81d574aa3451ef21cd5a ]

Replace open-coded (x & ~PAGE_MASK) with offset_in_page().

Reviewed-by: Darrick J. Wong <djwong@kernel.org>
Reviewed-by: Horst Birthelmer <hbirthelmer@ddn.com>
Signed-off-by: Joanne Koong <joannelkoong@gmail.com>
Reviewed-by: Jingbo Xu <jefflexu@linux.alibaba.com>
Signed-off-by: Miklos Szeredi <mszeredi@redhat.com>
Stable-dep-of: 0c3202996b79 ("fuse: fix readdir cache size overflow on 32-bit")
Signed-off-by: Sasha Levin <sashal@kernel.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 fs/fuse/readdir.c |    8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

--- a/fs/fuse/readdir.c
+++ b/fs/fuse/readdir.c
@@ -57,7 +57,7 @@ static void fuse_add_dirent_to_cache(str
 	}
 	version = fi->rdc.version;
 	size = fi->rdc.size;
-	offset = size & ~PAGE_MASK;
+	offset = offset_in_page(size);
 	index = size >> PAGE_SHIFT;
 	/* Dirent doesn't fit in current page?  Jump to next page. */
 	if (offset + reclen > PAGE_SIZE) {
@@ -462,7 +462,7 @@ static enum fuse_parse_result fuse_parse
 					       void *addr, unsigned int size,
 					       struct dir_context *ctx)
 {
-	unsigned int offset = ff->readdir.cache_off & ~PAGE_MASK;
+	unsigned int offset = offset_in_page(ff->readdir.cache_off);
 	enum fuse_parse_result res = FOUND_NONE;
 
 	WARN_ON(offset >= size);
@@ -588,13 +588,13 @@ retry_locked:
 	index = ff->readdir.cache_off >> PAGE_SHIFT;
 
 	if (index == (fi->rdc.size >> PAGE_SHIFT))
-		size = fi->rdc.size & ~PAGE_MASK;
+		size = offset_in_page(fi->rdc.size);
 	else
 		size = PAGE_SIZE;
 	spin_unlock(&fi->rdc.lock);
 
 	/* EOF? */
-	if ((ff->readdir.cache_off & ~PAGE_MASK) == size)
+	if (offset_in_page(ff->readdir.cache_off) == size)
 		return 0;
 
 	page = find_get_page_flags(file->f_mapping, index,


