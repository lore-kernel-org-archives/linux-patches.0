Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796379864;
	b=wRhnSvqfFWYxG+ytUxXWyas12i4DJQ4iQHOsh69CniY7VusUg6n59hAKUnjnGNeOWnPK
	 AEUE2pQFvzF6felzmMlH/JSmrMhtdUtNxtcJPznfSq//Cn0hF9dhtL/xTuqgIQmKKyFXQ
	 aZU4XSvupI2V9HGEgORatGS2A5q1F0AeHf2EVnF/9nOJpMrNqf1W3FWA6jNyBnQM8X9dC
	 yrYEMYEqcj2nKoI/2Conj/kwxSbuPILDfU+UZ2ivcP77fMcaoxrO80184T7E4nHzBMk7m
	 tgkifjdllnCmSJhaqK+8SsoQi96wr4szOn+ymTZltFMisABrIM57hTKSawd3ZKx5Y5w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796379864;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=eOzQZC5hDqg6PSf695O8aSS/vfVgmIgvBU+CM3gO6N8=;
	b=xojzR012DCaeQYSHe1GD2VE46bfBbFPt6t2ap7RwZfDbezzd6XLz/Rmzf8utGfpCEzi9
	 kEb7MZBI9AvMH8yXr2zAKTo2o2B/45fhEj6I+Pihy+3NxsTIJCRzVK+Ii+mVLa7QNj6HI
	 iFufPPMyBfEaj4+d//6i6aufiGW5YSR2zbc0q9jETPlRy5eiR6Ybw0+9Meqp3qdpX1ANs
	 JG+RTiOOqjZPYgFnzylBoXBFlfKoLDuRJNJcw1Gf5nln/kjSuFdvndoD93pqgqrlJS2bP
	 UICGUNoe0pTtAtWZotRqXjGNZ58q/efQyQM1/x/N953/vnc8CYh0d//KgoFG/bkb5pw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=2QAAJohq;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 710CD606A322;
	Fri,  4 Dec 2026 10:24:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=2QAAJohq
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DFB391F000C2;
	Fri,  4 Dec 2026 10:24:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796379864;
	bh=eOzQZC5hDqg6PSf695O8aSS/vfVgmIgvBU+CM3gO6N8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=2QAAJohqf7t7VuBl+dee0BcFeFi9PEP8PzvWlPv8x+RdaCF0YT1NlA1+QchbtRf0y
	 iRJJRcKfHQAWeupv/Y6gDNzLtByUUdJB2P45FXYgfLSoP7YLBqzb0PpIhj1KLyqPLF
	 Q8PNd/MjDKgmaXEQ1aM9WSspACSq3viLJ3cW2L3Y=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Qu Wenruo <quwenruo.btrfs@gmx.com>,
	Cheng Yongkang <teel4res@gmail.com>,
	Qu Wenruo <wqu@suse.com>,
	David Sterba <dsterba@suse.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 041/703] btrfs: reject refs=0 subvolume without DEAD in SUBVOL_SYNC_WAIT
Date: Fri,  4 Dec 2026 18:59:00 +0900
Message-ID: <20261204100628.706343377@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100627.522266145@linuxfoundation.org>
References: <20261204100627.522266145@linuxfoundation.org>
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

From: Cheng Yongkang <teel4res@gmail.com>

[ Upstream commit 9a58e56e70f610e29b53821e9c706600e529cca3 ]

btrfs_ioctl_subvol_sync() assumes that a cached root with zero
references has BTRFS_ROOT_SUBVOL_DEAD set, and asserts that before
waiting for the cleaner. Two states break the assumption:

- A corrupt ROOT_ITEM with zero references and a matching orphan item,
  on a writable filesystem.
- A failed subvolume deletion. btrfs_delete_subvolume() zeroes the
  root references, aborts the transaction, which forces the filesystem
  read-only, and then clears DEAD again. No on-disk metadata is
  corrupted in this case.

With CONFIG_BTRFS_ASSERT=y, both reach a BUG().

Change the ASSERT() into a proper rejection to avoid triggering a BUG().

Fixes: 6c83d153ed86 ("btrfs: add new ioctl to wait for cleaned subvolumes")
CC: stable@vger.kernel.org
Suggested-by: Qu Wenruo <quwenruo.btrfs@gmx.com>
Link: https://lore.kernel.org/linux-btrfs/dd97efe9-91ec-495b-b698-acff1447421c@gmx.com/
Signed-off-by: Cheng Yongkang <teel4res@gmail.com>
[ Rework the commit message, drop the ad-hoc RW check. ]
Signed-off-by: Qu Wenruo <wqu@suse.com>
Reviewed-by: David Sterba <dsterba@suse.com>
Signed-off-by: David Sterba <dsterba@suse.com>
[ sashal: The removed ASSERT() is the older one-line form, since this tree does not have the ASSERT() message conversion. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 fs/btrfs/ioctl.c | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/fs/btrfs/ioctl.c b/fs/btrfs/ioctl.c
index 84305ed0dc70e..2bf61cf1fd6bb 100644
--- a/fs/btrfs/ioctl.c
+++ b/fs/btrfs/ioctl.c
@@ -5224,7 +5224,12 @@ static int btrfs_ioctl_subvol_sync(struct btrfs_fs_info *fs_info, void __user *a
 			return -ENOENT;
 
 		wait_for_deletion = true;
-		ASSERT(root_flags & BTRFS_ROOT_SUBVOL_DEAD);
+		if (unlikely(!(root_flags & BTRFS_ROOT_SUBVOL_DEAD))) {
+			btrfs_err(fs_info,
+				  "subvol %llu has refs 0 without DEAD flag",
+				  args.subvolid);
+			return -EUCLEAN;
+		}
 		sched_ret = schedule_timeout_interruptible(HZ);
 		/* Early wake up or error. */
 		if (sched_ret != 0)
-- 
2.53.0



