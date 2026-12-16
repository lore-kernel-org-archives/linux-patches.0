Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797437967;
	b=q2yTDz+UzBboQRC+ci05eE5u/rNNGHMv+O0va7aq5/6nE7AJgmtYF0L9ZZfHY+9TGxYl
	 Hip7iGedzuFhgGkwCJXe8QbY/Y06QqmmxyusWCoRoMn4LaDwLzC7vWMaBryggyWVk45ED
	 OnCyasGrTHG+ygsjcq3aaThMHw6y4/ahKYygzf0+EztvLqTYIRJLcFFhoSInZnZ6Om7gl
	 OmNx/jWpYaJlO9WXGU1GTheDngYDHp/Tj4bjGSqtEO8o8ylrSjAVWhOSo0ESynNBJT6QI
	 RDDY9+7BEAE1v1bJFQwLdRNT0YxmiFztP15SNQYU1gy0FbHgxManXK7SbfhD0TOBE0Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797437967;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Ra1/ArY0baE8aQW7G/76LC0/MiRPIqJqYC8pEc1UUy8=;
	b=3tl+xkH/adj7e1lTkHE2gEzye9oZ5XWQQV4HJz4HCZ3MHVSZwhB2NLiaKc1WdwcZO/ba
	 F+pqhhZ/7+ANfsKka/CiTaRh7FodNIgm7PfL6i+M5DT5MDEK17old+7rH4Q/d8RvbJWzu
	 okOiYCZ1VjCqqc0f9IwTBTY3pRfRofK7/+9ZOKU9R8L1D6LIT1FFVPbUq/FAGGhCd35B8
	 hYJBsX57XLD96mRhWCvsUkojr6lqX1j5rjXSlX5nmh5PKNHpOGh80eGXBs8Zq2Weozmji
	 jOBokPcxX8P066emsK8KiAbwF+F6VZpTbcJ6+pviUvddzacvFmt8QMSZf0/+yRh/HCw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=RrlnlHgF;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C2F08606A329;
	Wed, 16 Dec 2026 16:19:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=RrlnlHgF
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E09041F00936;
	Wed, 16 Dec 2026 16:19:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797437967;
	bh=Ra1/ArY0baE8aQW7G/76LC0/MiRPIqJqYC8pEc1UUy8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=RrlnlHgFP/12jP4Rcq+ni3/MBJ7NSAfWnehHKZYzHWbp/ku4czFqcLKt2zxg4hU7u
	 2n3zwu31AZ2eo98CfRvdBJPZ77jVNM7IIyAcUdtE/CsQGvNGmFaQ8pcV+SnJNxIp43
	 zaNqEengHArwpYtT+ni3A+s27i0HWETmGUIfU9xc=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Qu Wenruo <wqu@suse.com>,
	Filipe Manana <fdmanana@suse.com>,
	David Sterba <dsterba@suse.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 173/986] btrfs: fix zeroing tail of copied inline extent when reflinking
Date: Wed, 16 Dec 2026 15:40:32 +0100
Message-ID: <20261216145333.674406107@linuxfoundation.org>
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

From: Filipe Manana <fdmanana@suse.com>

[ Upstream commit 5e41512e1134e5695149e264951a79dcac958fd2 ]

When the fs block size is smaller than the page size or we are using large
folios, we are zeroing the tail part of a block in the wrong range of the
folio because we are not taking into account that the folio can contain
multiple blocks. That is, we are ignoring the offset in the folio for
the end offset of the inline extent's data.

Fix this by computing the correct folio offset.

Link: https://sashiko.dev/#/bug/linux-7e417e9c-465a-41aa-884e-d1c65fc614cb
Fixes: 3115deb381e9 ("btrfs: reflink: make copy_inline_to_page() to be subpage compatible")
Reviewed-by: Qu Wenruo <wqu@suse.com>
Signed-off-by: Filipe Manana <fdmanana@suse.com>
Reviewed-by: David Sterba <dsterba@suse.com>
Signed-off-by: David Sterba <dsterba@suse.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 fs/btrfs/reflink.c | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/fs/btrfs/reflink.c b/fs/btrfs/reflink.c
index e451d768fca1a..e021da1b27f34 100644
--- a/fs/btrfs/reflink.c
+++ b/fs/btrfs/reflink.c
@@ -147,8 +147,12 @@ static int copy_inline_to_page(struct btrfs_inode *inode,
 	 *
 	 * So what's in the range [500, 4095] corresponds to zeroes.
 	 */
-	if (datal < block_size)
-		folio_zero_range(folio, datal, block_size - datal);
+	if (datal < block_size) {
+		const size_t foffset = offset_in_folio(folio, file_offset) + datal;
+		const size_t zero_len = round_up(foffset, block_size) - foffset;
+
+		folio_zero_range(folio, foffset, zero_len);
+	}
 
 	btrfs_folio_set_uptodate(fs_info, folio, file_offset, block_size);
 	btrfs_folio_clear_checked(fs_info, folio, file_offset, block_size);
-- 
2.53.0



