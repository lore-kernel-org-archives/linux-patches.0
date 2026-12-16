Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797434591;
	b=u4owIwnUnJMA0y3P52EtjHbhE29mgDfuA5AmiQLYnvM/MgmCtdPtf6lK6sMUc7M/fqhE
	 hw0uOSuC73Djx5IGMhnz89/nItNOtg6RWRRTToF9FGlQA8whffYZCFRGZB/6yJ0b1AAWc
	 bp3glSJR5IOfapfwS4xTdLLnBB++R6JULB8hfS3unyNrDa5P5EpYGiRIW0XDirfmE3AnJ
	 /coAtqor6Z6LGZ0sTee2lcCSx6B8UMbFFeZkurPAgZThNpF+Bhf23ZK1SAZOJPv+yMYCX
	 toQarJPHgR5CjjB9gbm54pAglQ23acfmQYpevZbNZ1rRIS4zzxD3e+vptkg5s5rztgQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797434591;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=zmhPKimp13sbJdEgM/gaWmc/if3F8NydE8McWmnSmYI=;
	b=CILkTo9TzzVvHbBFQMzBGNb3vpqgu7nq7NYrUy3V02SRo1zEHfvRORCTrhLc3zXP2I/s
	 nBhbdVlpv58uzOb373vzhUqkRuyfxr05SAYHtrx2b0ITHNh8xV5zjn8cbMElijF8e3CQK
	 4uaC363kovAruZ3Km+TsYPDUYHadL7JuQzuthXxt0m3BfD5abmaIeDtlKq5iipO2/akh7
	 wYMRzNGe4mRGRWWJtrK1fm5sFGwKJzI8uAdUje+HqnMw3iirjRpKJ9m5DqHijATopNjHa
	 RalqjjYfO7gIQWw81Dl9O9+ga8MQVoQIIWTwtVxpRcTZ8TlDQwV3a1bRL+Y5Bkp0AXg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=qQTtysP5;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 65CB1606A31D;
	Wed, 16 Dec 2026 15:23:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=qQTtysP5
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E4BA91F00936;
	Wed, 16 Dec 2026 15:23:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797434591;
	bh=zmhPKimp13sbJdEgM/gaWmc/if3F8NydE8McWmnSmYI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=qQTtysP5Orfc7vfXUgw7PIqnFFOL4Ky1nzOdmMRc93YMgN7rwwjwXdbqFUaHoZneH
	 n/666AYGRKmn06o99xYZ17f8u0AqpDf3kM3Ut/wwIYAUjeti//YORLsgL2R05ufFNj
	 idHcKBjXapxLgk1wczEFhPGtnJOJNWu/+bn6hyiE=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	guolingxing <guolingxing@tju.edu.cn>,
	Jan Kara <jack@suse.cz>,
	Theodore Tso <tytso@mit.edu>
Subject: [PATCH 7.3 0398/1124] ext4: record writeback error when discarding pages on failed delalloc
Date: Wed, 16 Dec 2026 15:42:19 +0100
Message-ID: <20261216145352.367774237@linuxfoundation.org>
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

From: guolingxing <guolingxing@tju.edu.cn>

commit 8eb922c5c4672aa872d1459d74ce5d6fa8846031 upstream.

When mpage_map_and_submit_extent() gives up on a failed block mapping,
it sets give_up_on_write so that mpage_release_unused_pages() discards
the remaining dirty folios. However, the error is not recorded in the
mapping's writeback error state.

If this happens during background writeback, a later fsync() may
report success even though the dirty data was discarded and never
written. Returning the error from ext4_writepages() is not sufficient
to notify a later fsync(). In addition, ext4_do_writepages() may clear
-ENOSPC when committing the journal and retrying, even after the
affected dirty folios have been discarded.

Call mapping_set_error() when deciding to give up on the write,
before the dirty folios are invalidated, so that fsync() can report
the writeback failure through the mapping's error state.

The give_up_on_write flag also persists across writeback loop
iterations. After a fatal -ENOSPC failure sets it, ext4_do_writepages()
may commit the journal and retry without clearing the flag. If a
subsequent iteration encounters a transient error and leaves dirty
folios pending, mpage_release_unused_pages() invalidates them instead
of preserving them for retry. Initialize give_up_on_write inside the
loop so that only a fatal failure in the current iteration causes
the remaining dirty folios to be discarded.

Fixes: c4a0c46ec92c ("ext4: invalidate pages if delalloc block allocation fails.")
Fixes: cb530541182b ("ext4: fix up error handling for mpage_map_and_submit_extent()")
Cc: stable@vger.kernel.org
Signed-off-by: guolingxing <guolingxing@tju.edu.cn>
Reviewed-by: Jan Kara <jack@suse.cz>
Link: https://patch.msgid.link/20261016110311.71391-1-guolingxing@tju.edu.cn
Signed-off-by: Theodore Ts'o <tytso@mit.edu>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 fs/ext4/inode.c |    9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

--- a/fs/ext4/inode.c
+++ b/fs/ext4/inode.c
@@ -2524,6 +2524,12 @@ static int mpage_map_and_submit_extent(h
 				ext4_print_free_blocks(inode);
 		invalidate_dirty_pages:
 			*give_up_on_write = true;
+			/*
+			 * Record the error so that a subsequent fsync()
+			 * / errseq check can observe the data loss that
+			 * discarding these dirty pages implies.
+			 */
+			mapping_set_error(inode->i_mapping, err);
 			return err;
 		}
 		progress = 1;
@@ -2793,7 +2799,6 @@ static int ext4_do_writepages(struct mpa
 	int needed_blocks, rsv_blocks = 0, ret = 0;
 	struct ext4_sb_info *sbi = EXT4_SB(mapping->host->i_sb);
 	struct blk_plug plug;
-	bool give_up_on_write = false;
 
 	trace_ext4_writepages(inode, wbc);
 
@@ -2911,6 +2916,8 @@ retry:
 		goto unplug;
 
 	while (!mpd->scanned_until_end && wbc->nr_to_write > 0) {
+		bool give_up_on_write = false;
+
 		/* For each extent of pages we use new io_end */
 		mpd->io_submit.io_end = ext4_init_io_end(inode, GFP_KERNEL);
 		if (!mpd->io_submit.io_end) {


