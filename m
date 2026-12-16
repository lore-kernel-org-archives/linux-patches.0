Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797441188;
	b=KtNNOgurh2JXdJgVFLceKmLALorS6/H0q9Xn5odwOc+r2VU7j8Pavf++YBu6JAPjEstm
	 7/dnq7Q8KJbTMjs/Z7O08eCxecSn+i9xCIaTaVl7avpfs3ODVtZUZoMqJ71J2V23dgfwu
	 IifjP4QKgds/WPvzWlsSy/X4Ae8T2C4+EcR6oiz3S/sCqXlZ+6hbp6J0MDcjFOquvZfxX
	 KtSv1EDXQyXmfAXubj3He8wTeCGEheEV5/+uKDI6V6zeqH9cSAhiEuP0/DbmYLWU5AqJz
	 7WxqMguOQTjIgY4j1UgdUgMLyWWYNAtOmaCesI/gvOIYmqyQB4jO0IuOMKgR07YA8mA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797441188;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=q0NZmeoOgqfTb3IbIf8h7V+g0HXWRVoDUiyXmNUSL8Q=;
	b=ORfSQvcOHGJseWMCMbLtzFUUOW+SgQcdJOmfsosCadtVddwhYWtQrFju8uTX3Nl9iSuX
	 73bF//9dU0tNevfwvPwv61Ld+TVFEVmX3SH8lkYKZm0Hbf3NEHtR5vg0YC0N/DKmHhfjB
	 ZwC3stAi4dXeHrZkIBcn1bm0vNvrZXaG+zsTt6MkDehGNZ+77gnAEhpBTGUPnXaT5tWfu
	 yo5Lmefk/9oQ+10mSwA14olFFNjfKRL8R9MLm2rqRxMmqfyhAIkq6GSOSUuzUVFvCC09p
	 jjQ0ek+YbneJdl/QgyhELLVGJuMZNmQpHx6foF2F4wmawLrJSEysURMb4tq63MUvQGQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="IL/uuTte";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9ACB1606A321;
	Wed, 16 Dec 2026 17:13:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=IL/uuTte
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B86131F01562;
	Wed, 16 Dec 2026 17:13:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797441188;
	bh=q0NZmeoOgqfTb3IbIf8h7V+g0HXWRVoDUiyXmNUSL8Q=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=IL/uuTte5eQalEQrdqtgHdhlwOYgWEogZUBAN2chgl+FjqXW+UVoDePYRLivXxQWW
	 3xP47Wqn3zv35sxBBf3OrhRH72ioi2q1+M2nkAxlbwd0ksR3udraOsfeRaiwcCJ8h+
	 HffUMlTxolZ8zQT+Q8jKHfswU9qG5t8w7jpK74QE=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	guolingxing <guolingxing@tju.edu.cn>,
	Jan Kara <jack@suse.cz>,
	Theodore Tso <tytso@mit.edu>
Subject: [PATCH 6.12 334/747] ext4: record writeback error when discarding pages on failed delalloc
Date: Wed, 16 Dec 2026 15:46:44 +0100
Message-ID: <20261216145314.993338294@linuxfoundation.org>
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
@@ -2307,6 +2307,12 @@ static int mpage_map_and_submit_extent(h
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
@@ -2596,7 +2602,6 @@ static int ext4_do_writepages(struct mpa
 	int needed_blocks, rsv_blocks = 0, ret = 0;
 	struct ext4_sb_info *sbi = EXT4_SB(mapping->host->i_sb);
 	struct blk_plug plug;
-	bool give_up_on_write = false;
 
 	trace_ext4_writepages(inode, wbc);
 
@@ -2715,6 +2720,8 @@ retry:
 		goto unplug;
 
 	while (!mpd->scanned_until_end && wbc->nr_to_write > 0) {
+		bool give_up_on_write = false;
+
 		/* For each extent of pages we use new io_end */
 		mpd->io_submit.io_end = ext4_init_io_end(inode, GFP_KERNEL);
 		if (!mpd->io_submit.io_end) {


