Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797440201;
	b=fS9KyQAVbWpq3P5S3HjLPa/c1XQvhjbieJAxl97qsqGPVz0duyYNwlELNsBQGuFDUcCS
	 7aTQRyC0Gpw0mmvvzNXhBMn8zfBPIgBG7S2epHnUSasTTZSyP03q999iOI5v2Rm3M6F6u
	 LBRj+ZiTvdQc2ip9mQFc5djiKRt3Cl9wfyI/d20iBIgZydkJAqbTDJo2icL6v/FWwLjMb
	 ivtRSeGcP7PZlQmHRS4pkcAJPnrLIBgN9UvKBWIcAGNIbK5Hmmnrr+vUbtdkzGcLMdhpp
	 G8i4Pfl3+07V8EsqShhY48zb2qlvywsNPJXh65Yj0GnxLW1eJTax5R60zAO9cF9bMjQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797440201;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=8hUxEu6BlTvCG/RA1nzoH9m2wLaS1Ttfa/xXsJXI4ew=;
	b=pKtGDYwILLDDHfkWCm76sqlfRXMptC5oenw1vhcIhsrNvNtg/u2cKRueBuNL3sYj6bmm
	 5tcgBFcVnt1EoWfJf4GPJ3oPGetba+VXbT5d4apfMN27thRnPcvy9xBrG2s3IzIlF6f4/
	 /OFFyg/oKa2VjBUvZ3KqM34gSd/joxrOpKkL5qWqOcMQNgyvfQCaR8Y2LypWcisPo4Qct
	 750Hb3Og55sAURB6cFKW8M+7O1ay2iHglzDsHffgvf6eaL1cqVtESu046H/LJ8EyZRQMS
	 gAbaoLBLCRd2H5V79LcMH5Dc7xgBQS+bBIn+YjPmaNCIyw626UL1S+hefFWEFeoRtfQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=A+xydlSY;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 904CC606A688;
	Wed, 16 Dec 2026 16:56:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=A+xydlSY
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9EB371F0156A;
	Wed, 16 Dec 2026 16:56:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797440201;
	bh=8hUxEu6BlTvCG/RA1nzoH9m2wLaS1Ttfa/xXsJXI4ew=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=A+xydlSYQCy3HhjpJpHW/11PyGnd7u1uYYbCsIde1MjJ/nL++xd5X50SYDGzJpDHB
	 ujV8O6jg5QWq488tKUlkVXQqvPFoFFRoq9NFLu2N3IsahCyksHEy/51lhEhi01Ep++
	 luM5fi8pimASgX1vr9SmWU1lPWoyzmirt1Um08xc=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Sashiko <sashiko-bot@kernel.org>,
	Miklos Szeredi <mszeredi@redhat.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 969/986] fuse: fix readdir cache size overflow on 32-bit
Date: Wed, 16 Dec 2026 15:53:48 +0100
Message-ID: <20261216145352.221064278@linuxfoundation.org>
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
@@ -37,7 +37,7 @@ static void fuse_add_dirent_to_cache(str
 	size_t reclen = FUSE_DIRENT_SIZE(dirent);
 	pgoff_t index;
 	struct folio *folio;
-	loff_t size;
+	loff_t size, cache_pos;
 	u64 version;
 	unsigned int offset;
 	size_t folio_offset;
@@ -58,12 +58,14 @@ static void fuse_add_dirent_to_cache(str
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
@@ -79,7 +81,7 @@ static void fuse_add_dirent_to_cache(str
 	    WARN_ON(fi->rdc.pos != pos))
 		goto unlock;
 
-	folio_offset = offset_in_folio(folio, (index << PAGE_SHIFT) + offset);
+	folio_offset = offset_in_folio(folio, cache_pos);
 	if (!offset) {
 		folio_fill_tail(folio, folio_offset, (const char *)dirent,
 				reclen);
@@ -88,7 +90,7 @@ static void fuse_add_dirent_to_cache(str
 		memcpy_to_folio(folio, folio_offset, (const char *)dirent,
 				reclen);
 	}
-	fi->rdc.size = (index << PAGE_SHIFT) + offset + reclen;
+	fi->rdc.size = cache_pos + reclen;
 	fi->rdc.pos = dirent->off;
 unlock:
 	spin_unlock(&fi->rdc.lock);


