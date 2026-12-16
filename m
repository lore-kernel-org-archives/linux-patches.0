Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797433330;
	b=MPekti5LJWz8aSR93OzBCVpEF0INJYWvPVjb6CTaSE9PAymdmfkUm2PG2zEFKTj429uO
	 Y7AnplcGA1lxYZ+KRqU6Wr/fwoh23NaNJ2A7O3RRTRwK+a/koSPX2OtuuWMEwRoEsClPj
	 RBPT0rJpYbCg3M7Y/eTPwLx3KZvjJB5PndIhoLOnxzKTkDL5bwy7s80t9fANeqYuwXlch
	 X8Byjn4wGGIC6s47zs0TRSYoReH2femsX3BwZhcBrbv13q+RTYr2R3eCwCguwEfUGPINm
	 fb7mSpxEEvPACmii1iyzWDVcJAJyxgAchABlEO7gfURN15uFTHK5RpX0CNgvbxYjVRQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797433330;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ubd5Q0XMbLGQZbOmGUqMskSuDAd27qivJSpfa4t4VJg=;
	b=K5NNxgs+I/FZDzXAd8bXX71ySsTqyPmbaR3knzAiRpyYfr96bPLzhyu6rqdM0fQnFbvW
	 Ya45HwkRNecyt0yqODVcIOZVPDHVRPQOkvlc/BFvt/IQezXInULCYcTsQ0h9+peRe/kK/
	 FyEtwlhDzpvQLUkv7kwaYW8e7umChPZ1OwZZD2gDuePBxgFThGTg5dUZBPfr/N9p/eye6
	 laXH8evlXGseHwWXsvDryS/lQgqCUU0+egFEi352iF4DsusW90qIYx7ElViYIqHYuzhPy
	 NfPknFz3x9NC5jIbj3feRZQD9TiTK60dIaOV9KcBVxAUud4jo08SGsuqUQhiuvlYkPQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=ajAvUhIK;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 81FE7606A329;
	Wed, 16 Dec 2026 15:02:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=ajAvUhIK
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9EEFD1F01565;
	Wed, 16 Dec 2026 15:02:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797433330;
	bh=ubd5Q0XMbLGQZbOmGUqMskSuDAd27qivJSpfa4t4VJg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=ajAvUhIKcOx1E6ibwj9D9sHbZyLn6HSfeEbFRFhkCleEeeFK0BSXu4+c7QQjVa5Q2
	 SdbOy/BYQKVj3NS/yF7uIypYt0agy1s06Xecn+k4urIeZSUX6Bn8unuZBR7wBperE9
	 25f3uYmpCeVUkZreOLNYjSzHiufMaRy7phZzLDYU=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Qu Wenruo <wqu@suse.com>,
	Filipe Manana <fdmanana@suse.com>,
	David Sterba <dsterba@suse.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 0167/1124] btrfs: fix zeroing tail of copied inline extent when reflinking
Date: Wed, 16 Dec 2026 15:38:28 +0100
Message-ID: <20261216145346.745523313@linuxfoundation.org>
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
index d2567ee6e5fa3..c15ee56a53056 100644
--- a/fs/btrfs/reflink.c
+++ b/fs/btrfs/reflink.c
@@ -150,8 +150,12 @@ static int copy_inline_to_page(struct btrfs_inode *inode,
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
 	btrfs_folio_set_dirty(fs_info, folio, file_offset, block_size);
-- 
2.53.0



