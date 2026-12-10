Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796916322;
	b=cENVmlyVlP/Rw4U8KmcXGWhkfBccHayivrx7raPv6o5/nH/nYDNlPHg3usRE6wXB2E/k
	 WwgvI6D4iq8yWTUfHVgLmPxNm5QhEEfsyGX8N3R1nMY3fSHmcWsgRDzlqx8ysxwV29ZBG
	 fA/wVGKrlSKzu9aebjfoFC4XBm/Or/j08I5cdaAVKdAj5HbZlxQGfJKU0LUG75lo3zqVP
	 9s+lljYuyRxb0amhp+d0u/9etEOlFTgwm/C+jRZ2OTmj2ppHcw9YvzrHEvzxDZdAVu5h4
	 NIpmJ6SJzghIXtA8/TY2AT4uJPcxxxtsIxXU5lVPbuAC9u/H2ohXqolUSqNnK0jMNpA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796916322;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=AlISDKrgKFwqE8xJ7oOkSoaiIpTBsMo4KBpLUk7jioI=;
	b=NP5DyxKlpu/FlLVh9Jln78x+Fmq9fOkqbOMdxGGo/8Y6wcGhibqso7T1mIaiN1BkP63k
	 L4LMhFce+chxBdDuh9aEJo0fysr1rafPmeY9iOHV9iV9Uc/U9gURosorG2n5hkEkiah6R
	 OFzOaXX0wKP7Uqg06QRkleARCvZXcCHI4CSZq88EdDgmVmcRW9RrZLfSUuWx/5JCHwWMy
	 5gJWvMJkn8mfRSZiC3fjnja0Gq1FD/BDDLkNwMPPuhUSQyNRN+2evt5kjqsN3ALXVisTN
	 sqJ3c1E12tFaTAISXhNPCJb4VjtopwBf3wnohO5rU3Lqv5fmGdvJWFv7LNl0eR/T/Eg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=rY8HsoiF;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 752DE606A31A;
	Thu, 10 Dec 2026 15:25:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=rY8HsoiF
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9571C1F0092B;
	Thu, 10 Dec 2026 15:25:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796916322;
	bh=AlISDKrgKFwqE8xJ7oOkSoaiIpTBsMo4KBpLUk7jioI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=rY8HsoiFdF5G97sNvtELIamFnFEUGpIQJj6z5jmMtaxl/ef/+ht/GoWNzvF5QkGan
	 ciUC+a2N68K5uO2aLhhePL0KplHlCfm6JrD/pME4z3gVhGJoOZL9il5VeO6blzRGj5
	 8vAIbEMQQG5DPdvNfwQYJjSxMoIfQArGc8/vSiUA=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	=?UTF-8?q?Roger=20Alas=C3=A0?= <vonbloom@gmail.com>,
	Eric Biggers <ebiggers@kernel.org>,
	Tito Duarte <duartito@gmail.com>,
	Qu Wenruo <wqu@suse.com>,
	David Sterba <dsterba@suse.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6 336/502] btrfs: fix the fsverity callback where unexpected range is verified
Date: Thu, 10 Dec 2026 14:38:04 +0100
Message-ID: <20261210134032.086996822@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134023.102649807@linuxfoundation.org>
References: <20261210134023.102649807@linuxfoundation.org>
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
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

6.6-stable review patch.  If anyone has any objections, please let me know.

------------------

From: Qu Wenruo <wqu@suse.com>

[ Upstream commit 254e15591ee4590064e0c55285cdcb4f4519133c ]

[BUG]
There is a bug report that on v7.2 kernel, compressed extents with
fsverity enabled can lead to warnings like the following:

 fs-verity (dm-3, inode 257): FILE CORRUPTED! pos=7471104, level=-1, want_hash=sha256:bedf0e7bc93b48694db719001a8d3e79229cc58ee638b41d4149193505090774, real_hash=sha256:ad7facb2586fc6e966c004d7d1d16b024f5805ff7cb47c7a85dabd8b48892ca7

The read itself eventually succeeds, and no read error is returned to
user space.

[CAUSE]
Since v7.2 btrfs has enabled large data folio support, now a folio can
contain multiple blocks even if the page size matches the fs block size.
And even before that, btrfs already has block size < page size support,
thus all involved code should assume a folio can contain multiple
blocks.

However the function btrfs_verify_folio() calls fsverity_verify_folio(),
which verifies the whole folio, even if the read range only covers part
of the folio.

This forces fsverity to verify garbage data that is not yet read from
disk, and causes verification failure.

This is a long-standing bug, but previously it only affected bs < ps
cases which is not that common.
Now with the large folio support, it's much easier to trigger with bs ==
ps cases.

[FIX]
Instead of calling fsverity_verify_folio(), call
fsverity_verify_blocks() to verify only the read range.

Reported-by: Roger Alasà <vonbloom@gmail.com>
Link: https://lore.kernel.org/linux-btrfs/CAELqY9==Ter2XQPRp=gjW5T75T+7kcZCXpn5roF2L6tY6mQNxw@mail.gmail.com/
Fixes: 146054090b08 ("btrfs: initial fsverity support")
Tested-by: Roger Alasà <vonbloom@gmail.com>
Reviewed-by: Eric Biggers <ebiggers@kernel.org>
Tested-by: Tito Duarte <duartito@gmail.com>
Signed-off-by: Qu Wenruo <wqu@suse.com>
Signed-off-by: David Sterba <dsterba@suse.com>
[ sashal: Adapted btrfs_verify_page() to take the read length from its caller and derive the folio from its page argument. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 fs/btrfs/extent_io.c | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/fs/btrfs/extent_io.c b/fs/btrfs/extent_io.c
index 6d28cce43266b..1ecbf4e91f5d2 100644
--- a/fs/btrfs/extent_io.c
+++ b/fs/btrfs/extent_io.c
@@ -448,13 +448,15 @@ void extent_clear_unlock_delalloc(struct btrfs_inode *inode, u64 start, u64 end,
 			       start, end, page_ops);
 }
 
-static bool btrfs_verify_page(struct page *page, u64 start)
+static bool btrfs_verify_page(struct page *page, u64 start, u32 len)
 {
+	struct folio *folio = page_folio(page);
+
 	if (!fsverity_active(page->mapping->host) ||
 	    PageUptodate(page) ||
 	    start >= i_size_read(page->mapping->host))
 		return true;
-	return fsverity_verify_page(page);
+	return fsverity_verify_blocks(folio, len, offset_in_folio(folio, start));
 }
 
 static void end_page_read(struct page *page, bool uptodate, u64 start, u32 len)
@@ -464,7 +466,7 @@ static void end_page_read(struct page *page, bool uptodate, u64 start, u32 len)
 	ASSERT(page_offset(page) <= start &&
 	       start + len <= page_offset(page) + PAGE_SIZE);
 
-	if (uptodate && btrfs_verify_page(page, start))
+	if (uptodate && btrfs_verify_page(page, start, len))
 		btrfs_page_set_uptodate(fs_info, page, start, len);
 	else
 		btrfs_page_clear_uptodate(fs_info, page, start, len);
-- 
2.53.0



