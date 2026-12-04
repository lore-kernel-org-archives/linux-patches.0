Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796385588;
	b=0jjRsWCQ8HfbGY/Qel4oooDfb4FqEICVTvqS4xiDlN2Z1j2R/WFk90kwuxhHUHcAXFPW
	 af/kW2DC83yL8LKd6WC3CroLsNbFDqqgSuVQnmlH76M1A+XzNbk7nON/3ioPAvocGNg5e
	 OrStHswpJGulCWGg+S4lzD3sEZn8PsLP3wXqoXPark2nUMr3xxGc21KY8RPW7XPalI/qp
	 jLRq8jndo3Zgfhk1UbhdL1tGyRyfAuMfBBcK1E6rRKQ+5S/ou9Q4CjyxsowplGNS3Xy99
	 YJg06iWDCMPqCEFdLn965rVMQv8qtsl6npxdhY0M5dWJ4L+ex1HIROn+I9q1ySEJQLA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796385588;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=0brfCcIv3dQY7ueCXjbjsh5w+TrDpNyBzo4gJyskEG0=;
	b=oquCpDqDq1ctTkUnDrMD5ZtH1V1YsypdO3oHveEA9j8ixqS92wTFwx5B9AxNdIfZTE6p
	 Hk0+ke2U5fv/tsCaIt8+zwxuXK3wavAZeRR6Oslq2c31RS/b3y8b25PxDE89yuc3kenZl
	 VT6ZqFzhRjHpwg2RhUR3F9XiXORi//alZwOVAzRHEOpnnQPwEWrchEJLPdnqIj11DI53C
	 gmDydkv+y6PJD01QQmsqcPTtq00QTliyL7TJv6yRkTak40wKwnx+QqJEOvdNCvRn0rR9R
	 1wRDlf/06FABfppGh0b9OKIVPkzHsFQViVY70HdanJ2xJKMY5rSxDwU8X+FrgB7n0sg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=sotplHCR;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 990A9606A322;
	Fri,  4 Dec 2026 11:59:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=sotplHCR
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7EA441F000C2;
	Fri,  4 Dec 2026 11:59:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796385587;
	bh=0brfCcIv3dQY7ueCXjbjsh5w+TrDpNyBzo4gJyskEG0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=sotplHCRM5GyiWaSB9tWTj+LFb93aTrUd5BdUkBfdNWr/ruZHRXc3IadmD8h3mq1D
	 h2q1xJu0VlikZdGLF8u6KWxIYTp70/7Tlxf83DHn0okl73DAFf1Cs1xw4HKZi1NSHe
	 AeX2xxHaBBuWZQ+4D9Z7VTD626IwVKO2tovkD0TM=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Mikulas Patocka <mpatocka@redhat.com>
Subject: [PATCH 6.6 0610/1167] dm persistent data: dont leak bufio buffer if find_leaf fails
Date: Fri,  4 Dec 2026 19:00:37 +0900
Message-ID: <20261204100717.953535789@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100702.047403948@linuxfoundation.org>
References: <20261204100702.047403948@linuxfoundation.org>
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

6.6-stable review patch.  If anyone has any objections, please let me know.

------------------

From: Mikulas Patocka <mpatocka@redhat.com>

commit b27523a0781aae0b51ac13f29dc65373d14b8434 upstream.

If find_leaf fails, the function dm_btree_cursor_begin would return an
error, but it would keep the dm-bufio buffers held. This would result in
a memory leak and a warning when releasing the dm-bufio cache.

This commit fixes it, so that dm_btree_cursor_begin releases the buffers
on error.

Signed-off-by: Mikulas Patocka <mpatocka@redhat.com>
Assisted-by: Claude:claude-opus-5
Cc: stable@vger.kernel.org
Fixes: 7d111c81fa29 ("dm btree: introduce cursor api")
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/md/persistent-data/dm-btree.c |    8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

--- a/drivers/md/persistent-data/dm-btree.c
+++ b/drivers/md/persistent-data/dm-btree.c
@@ -1582,7 +1582,13 @@ int dm_btree_cursor_begin(struct dm_btre
 	if (r)
 		return r;
 
-	return find_leaf(c);
+	r = find_leaf(c);
+	if (unlikely(r)) {
+		dm_btree_cursor_end(c);
+		return r;
+	}
+
+	return 0;
 }
 EXPORT_SYMBOL_GPL(dm_btree_cursor_begin);
 


