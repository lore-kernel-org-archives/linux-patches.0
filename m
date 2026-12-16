Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797440780;
	b=Ibd5mPsyuDA2uISpMXwfoJbbwYJS85IKR9T8QZpYIq0ZpFU0+HqKx3OUnUH3MpKTaPT2
	 +xuAYyQ6yZ6HUPUZvgpgtzMvR+97BEJTIJlD9eSn7c8wEoPFcg77svdSy6X8GxJ4f84ke
	 mQ49OJFWsFZnaGbAfpkxqb88fphGpiYudd4HDPI4Q394yhWbUv+CU13nETJiD6TUooAe9
	 Km+9NWZCqLQjxkjl3cd/XEkJKQVr1g3hhEBPBIxRK926skr6Py0Ql9brpOWTLQpsLKdMR
	 fOHZEppOcQkxuGM3BO40VQtwma1H3UNzvI4VxrpcwUDaDHnc2Hfxp/LhS643K4o4dew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797440780;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=dNTWvDTQV2/LwG0vBoLGYY3Dw1E5EwLhCODvRGe73l8=;
	b=hyNYM2eHVpM5PYi8LwK5EIqQLJBvJYjwKU4b45AF/eiwy6z8NR3zkXbW8EAVj9DQF2LI
	 LD/+9oKvCxokNGqRoXyqR9ZMyvcPFnt4Z26MKffbL98aAUpQd3mKOvuYbhYTH+LBMHWXP
	 WIRJlylEfIhC+A32UCitSFiZDHJIEeGWiV2KL2ExtyRHgBwlarPuu72wJWC3SNnnQwWOo
	 +f825QZmQGl7XzXUxlRsv6j7KiizPvq+uI+I+X/rBKqAv33bFOg4Ympd+6dvYcD0w1rNy
	 6Kh8Bv5dlFrs1Q/zSG3PryJ6GcgWFzpXmNzTzNMgcDlfWeyIlDTrVTD9SGVCO7GY/ig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=RRX4DJtS;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C141A606A33F;
	Wed, 16 Dec 2026 17:06:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=RRX4DJtS
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D3D591F01565;
	Wed, 16 Dec 2026 17:06:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797440780;
	bh=dNTWvDTQV2/LwG0vBoLGYY3Dw1E5EwLhCODvRGe73l8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=RRX4DJtSRXChpSoAJCjcXVXSCdcO463mzE8rkNjnIT2RAVq3/bffhdgb2VVG7Ya7a
	 XVrkCRyDJ2gS7Pw4v7Hs4SoijqYNg+YgB+2rq8awRAZqT6i6qkNLOQFbJ3jt52t5HE
	 KQZj7Hiz/gs0b3uJ0hVOCTsvJFcn681jn1mK67F8=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Qu Wenruo <wqu@suse.com>,
	Filipe Manana <fdmanana@suse.com>,
	David Sterba <dsterba@suse.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12 191/747] btrfs: fix zeroing tail of copied inline extent when reflinking
Date: Wed, 16 Dec 2026 15:44:21 +0100
Message-ID: <20261216145310.864880179@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145305.510565757@linuxfoundation.org>
References: <20261216145305.510565757@linuxfoundation.org>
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
index d78fd75dc9ac9..129fc82838a86 100644
--- a/fs/btrfs/reflink.c
+++ b/fs/btrfs/reflink.c
@@ -149,8 +149,12 @@ static int copy_inline_to_page(struct btrfs_inode *inode,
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



