Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797434730;
	b=HqYWcZvaVtsJ657pmigaeufHtMZ48OXfZ/62cdX8seVSr5XsG3qW2lO1ql6muQ629XX3
	 Xchv0BoGsXAbIUsSwIvIIBTWhzKZGxNvIEW8DZm+gpavHmBnLtZ6gA6+7pi45A9Kj73Rh
	 jK8CPzSSSXLQtUn1+Q9D4UK6JmJK054nU4TA9BhxMMyDBA3IUpfViCUyDYJI5fkuhObV4
	 JwxfLb9eNAx93966jJA1QDFhCeRyFzg6GB1cBmos32xSJ7WUPx85PZTMptQpQtJi6nzBF
	 sB4malKPLqDtWgacPiT73cswGJgflsMegZBMKEYqAydtP48oxUcttCccAtxAMJwiQ6w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797434730;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=CMInuEbypVes3PvdwiaS84u3V2e+Z5Kd+dlYFNJkDg8=;
	b=lMgw8Jp4EIXjsKQIsYAcQhvMhcFC06l3I7WNkGI2toMsftgFvxLqr3WSkKSflQr1KaBf
	 MTN1IFWuursheMZbdf5CDpXfG2dKQOs77ali20GIJ/dg+qxqG8Ahdc80nuOu1ebavHWJ4
	 KUVDS2hEhVzB1ZzMH0T0W9ZKNKIGrdfxXD+kCGJDLZm5MWeo012H+GE+qA1azc6949NXT
	 NavOgJnKBItjIBL3TcM6QTS7VOsoXGR/hgpKwYbXSsEXkqOYJIIFCALik6Hzi+rbsFw7o
	 SeK6f7GYPaBr0TQFmddpNEW/uqeUH5gxMplDxPyzVuyUGj/wUeinos8JbG/uMNGrcaA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=XQicHa1A;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2F250606A31D;
	Wed, 16 Dec 2026 15:25:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=XQicHa1A
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 83B361F00936;
	Wed, 16 Dec 2026 15:25:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797434730;
	bh=CMInuEbypVes3PvdwiaS84u3V2e+Z5Kd+dlYFNJkDg8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=XQicHa1ARJ81LsxrwgvpOgWA/Z24RJxArAOOowm8TuhPBfvADnvhuawVp0GY4G0eh
	 ggbxv7U2TlSRaKnLb4neqMI53kdTbyiasrsA+PTtJkSrSsUS037klxGrM3zbD6DDi9
	 metTzEYNNBE+16MZvf70S4eBQJ+zR2NMnGMJi5Vw=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Tal Zussman <tz2294@columbia.edu>,
	Jan Kara <jack@suse.cz>,
	Baokun Li <libaokun@linux.alibaba.com>,
	Zhang Yi <yi.zhang@huawei.com>,
	Theodore Tso <tytso@mit.edu>,
	stable@kernel.org
Subject: [PATCH 7.3 0411/1124] ext4: complete dropbehind writeback in task context
Date: Wed, 16 Dec 2026 15:42:32 +0100
Message-ID: <20261216145352.683840402@linuxfoundation.org>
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

From: Tal Zussman <tz2294@columbia.edu>

commit 7d7c9c83c8227c113aa4f1bae9a8d43b8ea6c839 upstream.

ext4_end_bio() ends writeback directly from bio completion, which
usually runs in interrupt context, unless the io_end has unwritten
extents to convert and is completed from ext4's workqueue.
folio_end_dropbehind() only invalidates the folios of an RWF_DONTCACHE
write when it runs in task context, and silently skips them otherwise.
So on ext4, dontcache writes that overwrite blocks that are already
written, or that allocate blocks without unwritten extents, leave their
folios in the page cache. Dropping them was best effort so far, as there
was no way to get task context from bio completion.

Use the task-context bio completion infrastructure instead: set
BIO_COMPLETE_IN_TASK on bios that carry dropbehind folios in
io_submit_add_bh(), so that bio_endio() runs their completion from a
worker. ext4's iomap buffered I/O path already gets this from iomap, so
only the buffer_head based writeback is affected. Skip the flag when the
io_end already has unwritten extents, as ext4 then defers the completion
itself. A later extent can still make the io_end unwritten after an
earlier bio was built. That bio's completion is then deferred twice,
which is not optimal, but harmless.

This changes behavior only for bios that carry dropbehind folios: their
completion now runs from a worker instead of in interrupt context.

On the unpatched kernel a dontcache overwrite of already-written blocks,
or a dontcache write into a new file on a dioread_lock mount, leaves
every folio in the page cache (16384/16384 for a 64M file). With the
patch, none remain in the page cache. A dontcache write into a new file
with unwritten extents already drops its folios on both kernels, as
expected, and a plain write keeps them.

Signed-off-by: Tal Zussman <tz2294@columbia.edu>
Reviewed-by: Jan Kara <jack@suse.cz>
Fixes: ae21c0c0ac56 ("ext4: support uncached buffered I/O")
Reviewed-by: Baokun Li <libaokun@linux.alibaba.com>
Reviewed-by: Zhang Yi <yi.zhang@huawei.com>
Link: https://patch.msgid.link/20261012-ext4-dontcache-complete-in-task-v1-1-6ac801557041@columbia.edu
Signed-off-by: Theodore Ts'o <tytso@mit.edu>
Cc: stable@kernel.org
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 fs/ext4/page-io.c |   10 ++++++++++
 1 file changed, 10 insertions(+)

--- a/fs/ext4/page-io.c
+++ b/fs/ext4/page-io.c
@@ -457,6 +457,16 @@ submit_and_retry:
 		io_submit_init_bio(io, inode, folio, bh);
 	if (!bio_add_folio(io->io_bio, folio, bh->b_size, bh_offset(bh)))
 		goto submit_and_retry;
+
+	/*
+	 * Dropbehind folios can only be invalidated in task context. An
+	 * io_end with unwritten extents is completed from ext4's workqueue
+	 * anyway, so only ask the block layer to defer the others.
+	 */
+	if (folio_test_dropbehind(folio) &&
+	    !(io->io_end->flag & EXT4_IO_END_UNWRITTEN))
+		bio_set_flag(io->io_bio, BIO_COMPLETE_IN_TASK);
+
 	wbc_account_cgroup_owner(io->io_wbc, folio, bh->b_size);
 	io->io_next_block++;
 }


