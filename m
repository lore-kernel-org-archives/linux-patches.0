Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796914817;
	b=3ilGsZQ+BYfYKVSCx58qTCX2uoLZcktaaTWE7YMj1gNidsxELk9BBl6W/uADjHLvhmof
	 s6WIp1YZuoGoSE26HuMIEyRrfoqjbXhj8MlckuKsg3vIkot7rWFG5TZqu985ztgM6s8Rt
	 BA+mbknTQeF7aPfwnWCl+yLG1G5sqwWUhYtxB2Z3Z0yWK3YfDO96Ayc1HQuY7jOZxQLya
	 lYKeq7cy0v29X8Agmr/IIo3YbhsW8D91bi8q5jRPUXqQ1wAjHmbaXHozRBjsMd/xnwcXD
	 7/XUXidpuPqWasliZ59ipGORr2BOjc56gUHKEHD88B8s2ZihRQ7l8QI7ccLjisM3i0g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796914817;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=dn0l4joCa3z7IHlqi49Sr6cejH0bI8m16Czus/wI5/w=;
	b=BIGnyxvsia/NrgMrxfL3JZEpqJG8u7Wg31x3I8+gWFQx4CbpNFChRA8YOVNTWdg2XXU3
	 Q+WXADoYFEI4ESDVIrbnThKjsIz2pL95BmMfj2zo+B8bs4qqQxLRSiMsyP4TCm55NzBzD
	 WwN1Ft57fcOjdtohYJ/wZqvqbWdVulBxKSZD60xLG1IRT2M56gnlsq0VZkD7q7AqjHYD1
	 CIQonBy7umszmFometQ86KIty0LDuHqrfbbnIoQ43sCZ3V2+S6sqBKAOCr/Uzz7hvF4pe
	 KDKHMAf2bH19Gz8A2RMxA32xDC59slrCYhtXBi039bK18QtllVUoXcysm8c2CoQ+XYg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=TM5ykhlX;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6BA8660A381A;
	Thu, 10 Dec 2026 15:00:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=TM5ykhlX
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C0AC81F00A06;
	Thu, 10 Dec 2026 15:00:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796914817;
	bh=dn0l4joCa3z7IHlqi49Sr6cejH0bI8m16Czus/wI5/w=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=TM5ykhlXFUlBtiGYZ4od7q/Lhbc7hIFXkeiHxM0vhdkkPTPmIbQyzQ6XI9bbQp3bm
	 3RBwXOY0guFqAtdr1DUZyK6+0vd9t+pOixW9Umy5jtWkQVoonhmolidz/71Q3A0Ks4
	 IImjp2R+F1jgLgX6rxd9sfQxS8AJ9ncnPA5Q2c+U=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Qu Wenruo <wqu@suse.com>,
	Filipe Manana <fdmanana@suse.com>,
	David Sterba <dsterba@suse.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12 403/592] btrfs: avoid unnecessary bio dereference at run_one_async_done()
Date: Thu, 10 Dec 2026 14:37:54 +0100
Message-ID: <20261210134042.520334397@linuxfoundation.org>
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

From: Filipe Manana <fdmanana@suse.com>

[ Upstream commit 9024b744e716819b0130673b9ae242e46b00b6cb ]

We have dereferenced the async_submit_bio structure and extracted the bio
pointer into a local variable, so there's no need to dereference it again
when calling btrfs_bio_end_io(). Just use "bio->bi_status" instead of the
longer expression "async->bbio->bio.bi_status".

Reviewed-by: Qu Wenruo <wqu@suse.com>
Signed-off-by: Filipe Manana <fdmanana@suse.com>
Reviewed-by: David Sterba <dsterba@suse.com>
Signed-off-by: David Sterba <dsterba@suse.com>
Stable-dep-of: d27d0039bc13 ("btrfs: fix bio counter and bioc leak when async checksumming fails")
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 fs/btrfs/bio.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/fs/btrfs/bio.c b/fs/btrfs/bio.c
index 6225f9d045efe..47ea3ee169ffa 100644
--- a/fs/btrfs/bio.c
+++ b/fs/btrfs/bio.c
@@ -573,7 +573,7 @@ static void run_one_async_done(struct btrfs_work *work, bool do_free)
 
 	/* If an error occurred we just want to clean up the bio and move on. */
 	if (bio->bi_status) {
-		btrfs_bio_end_io(async->bbio, async->bbio->bio.bi_status);
+		btrfs_bio_end_io(async->bbio, bio->bi_status);
 		return;
 	}
 
-- 
2.53.0



