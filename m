Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796913081;
	b=BcPay03h5iUZwaN6lh1GKhBVi6Am+8jVJYA9FdbCWHRzll60nhRMskhjGsNRQpGGrfRy
	 el5gk/p+zU+x9EHbfssjlm6rdprnkUqRHDXsgWqdYOusNSpH+w2J/WyHKY3rqO2b/ggHl
	 MvlzpzxYBKMh6RkwyDqhZfCd76v2CqbOQAhdK+DFNBRBGMCVL6yUvmQVIRptku5jDoccO
	 VA7AcnQI5zNTnU8a0ve6NmYRzpA6E9b4RK8pG/YEa+t8Pthp4UsY5b1Wan/vkB2bldJsy
	 1v+ubxDiSlBSCHLNt3uLRx3GUHMC5vJRtKL+PaeKWNzB2kIhwpikHZA7yPmjjw58pNA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796913081;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=dNZaHsqTCzDch8y26lytW4SBU9E+PVrhb5Jc7KJyFyk=;
	b=jiJy7R+FhW4TxxmYjO7Hj2xEHeYjd2p86c7CZZ8FRU5GEO+lvoJzLb9Ym6mD8v4LolVM
	 sgKqG0LgieV8wA092myobwe7J557c6AYcruPPEu62noIvDwd8LMCYLyukPh1keymY+KS8
	 xLtAVjSiI3Wj6r0fB6nc8dwzdAieYmJmG9j7PzY5IvihMiZ6DmW5I1H9+RlcAh+NQ6kgw
	 asQF1CGX4V2nJ1jzIFsPMkI6jYfTryz/GzGuvGz9aqvyx4awKaw7GB028wAxbGg5CBaJp
	 87JkAgrzW0+45PVlPRuXxipIbxUuh1qU4wEYIKJCDXj1UG3cNc6mvMYmi3/8ehN/ipQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=e1D2noFr;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6A21A606A334;
	Thu, 10 Dec 2026 14:31:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=e1D2noFr
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C673B1F00A10;
	Thu, 10 Dec 2026 14:31:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796913081;
	bh=dNZaHsqTCzDch8y26lytW4SBU9E+PVrhb5Jc7KJyFyk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=e1D2noFrq9EHH/Lq6/7imnaQnnMLS4a6hh4WSS+sGdb9opGRbgWpCcHf+bAPprzGS
	 ja49AhyVNmdN9BAnQOibkATuO7Khb3xkVMsIEOVG5p/0koRLY5ErkIlnoYhkE0AL2x
	 yepEafJqXyuyXZu9fyziv4weMviYroJWkjhOneWE=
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
Subject: [PATCH 6.18 386/588] btrfs: fix the fsverity callback where unexpected range is verified
Date: Thu, 10 Dec 2026 14:37:38 +0100
Message-ID: <20261210134041.824744374@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134031.977578958@linuxfoundation.org>
References: <20261210134031.977578958@linuxfoundation.org>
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

6.18-stable review patch.  If anyone has any objections, please let me know.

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
[ sashal: Replaced fsverity_verify_folio(folio) with fsverity_verify_blocks(folio, len, offset_in_folio(folio, start)), dropping the upstream vi argument because this tree's fsverity API doesn't take it. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 fs/btrfs/extent_io.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/fs/btrfs/extent_io.c b/fs/btrfs/extent_io.c
index f808134f60f55..669b3341dcf80 100644
--- a/fs/btrfs/extent_io.c
+++ b/fs/btrfs/extent_io.c
@@ -485,7 +485,7 @@ static bool btrfs_verify_folio(struct folio *folio, u64 start, u32 len)
 	    btrfs_folio_test_uptodate(fs_info, folio, start, len) ||
 	    start >= i_size_read(folio->mapping->host))
 		return true;
-	return fsverity_verify_folio(folio);
+	return fsverity_verify_blocks(folio, len, offset_in_folio(folio, start));
 }
 
 static void end_folio_read(struct folio *folio, bool uptodate, u64 start, u32 len)
-- 
2.53.0



