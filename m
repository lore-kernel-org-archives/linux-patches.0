Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796382604;
	b=LlNg3mMsM1Gqdk9n+bFT2pROc0KaNNiFfuXPxag3MLB7RKlJ7DV4WGRnMVldTmmSxo6o
	 WFO0DA9nir0CdC/V+mxV7bmdKvdghdBMGh5OjTT7/GMfap8cKXy/RVJJbubVwOgqA/d++
	 maJJ8xfuuKmC3iLGlo1gAPOf0bDpI05GmO8V1Fp1Rmu5uS7E0GSCO7mI3A6rLvb+7nl4E
	 njd5NK4VsVkqh6L/5u1m5ooKRQlUOaImU5b3wfzISnkiJ7peibEhRMieMU3WFjDoQJSRR
	 ow31iyf0x7Hfo5UFhFmW4pNlGQl/hLKMz6NFx+hGrHz5QuH3l+IZ35ynTf0Rye1attw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796382604;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Sdt1wrSG0nsanQrguSMCyuNOR6TvmrEeHxl6vNvwbGE=;
	b=admbmMNbDoba9YyMTVSLKgynC06sxWzREnAlu206GQJVNT2X/dX75m0lmX+t5rtTPXzb
	 hWdQf23Z4nabIhI5euWTpm9/kBgA20fCR2xlVxmzMvfKGAji1xKJ/7t4+0vkIeub6wyk3
	 MZ0Sqi5P2FEnX67MyY6Mc2HKqu8JC3sjMlz1TLCPfYrYO+a2E7wfPL1mvh/3PYOZcS0yV
	 8a9+0eiTaxh9MTpKw+qoFdmz5cWw2emNCNgnUiHDZAtda4Q+7BDvUn359IYZRxz+/WGsd
	 4ZCVmkjPZDMKImH6y6BkvmCmXh7hW9uIZcoBmhRK5sbELnMy9FuhXh9iARQQjny/haw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Pbxvuf0+;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B38A1606A322;
	Fri,  4 Dec 2026 11:10:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Pbxvuf0+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 31EE51F000C2;
	Fri,  4 Dec 2026 11:10:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796382604;
	bh=Sdt1wrSG0nsanQrguSMCyuNOR6TvmrEeHxl6vNvwbGE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Pbxvuf0+zP5J73cAf54tOkvMWSDawd9FRUOkZEDNd9J+N2DFUsGDEHVE4kssF/Tqv
	 6aypzj/cv3BMK3bod9/TR63xxDPyqxYkB5T5H2qFqtGEAetUGwhVeMMUrsfkbhkNUE
	 lGiTF/pBfh2TAo/GSipTTTx5XUmh+M4jyxdE93ps=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Zhiyuan Zhang <zhiyuanzhang912@gmail.com>,
	Andrew Morton <akpm@linux-foundation.org>,
	syzbot+42984127d45ad96219de@syzkaller.appspotmail.com,
	Joseph Qi <joseph.qi@linux.alibaba.com>,
	Heming Zhao <heming.zhao@suse.com>,
	Mark Fasheh <mark@fasheh.com>,
	Joel Becker <jlbec@evilplan.org>,
	yangwenfang <vicky.yangwenfang@huawei.com>
Subject: [PATCH 6.18 524/703] ocfs2: fix kernel BUG in ocfs2_page_mkwrite() when write_end fails
Date: Fri,  4 Dec 2026 19:07:03 +0900
Message-ID: <20261204100641.733750094@linuxfoundation.org>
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

From: Zhiyuan Zhang <zhiyuanzhang912@gmail.com>

commit 5158f371faceb185235ba42882e67a840cfd7f48 upstream.

syzbot reported a kernel BUG in the ocfs2 write fault path:

  (syz.0.17,5578,0):ocfs2_write_end_nolock:1945 ERROR: status = -30
  kernel BUG at fs/ocfs2/mmap.c:106!
  Call Trace:
   do_page_mkwrite+0x147/0x310 mm/memory.c:3879
   do_shared_fault mm/memory.c:6145 [inline]
   handle_mm_fault+0x1a53/0x3750 mm/memory.c:6943

__ocfs2_page_mkwrite() calls ocfs2_write_begin_nolock() and then
ocfs2_write_end_nolock(), and uses BUG_ON() to assert that the latter
returns the full length.  But ocfs2_write_end_nolock() can fail: since
commit 7f27ec978b0e ("ocfs2: call ocfs2_journal_access_di() before
ocfs2_journal_dirty() in ocfs2_write_end_nolock()") it gets journal
access to the inode buffer again, because the handle may have been
restarted since ocfs2_write_begin_nolock().  That fails with -EROFS or
-EIO once the journal has been aborted or jbd2 has seen write errors
on the device.  The syzbot reproducer gets there by shrinking the
backing loop device to zero with LOOP_SET_STATUS while writing to a
shared file mapping.

Handle the failure instead of crashing.  ocfs2_write_end_nolock()
leaves the mmap folio locked, because ocfs2_unlock_folios() skips it
when w_target_locked is set so that it can be returned with
VM_FAULT_LOCKED, and do_page_mkwrite() does not unlock it either when
->page_mkwrite() returns an error.  So unlock it and fail the fault;
the faulting task gets SIGBUS, like for the other errors in this
function.

For an mmap write ocfs2_write_end_nolock() returns either len or a
negative errno: inline data has already been converted to extents by
ocfs2_write_begin_nolock(), and copied is equal to len.

The BUG matters for local mounts, where the filesystem is expected to
go read-only and keep running after a journal abort.  On clustered
mounts ocfs2_abort() panics the node anyway as soon as it notices the
aborted journal.

Link: https://lore.kernel.org/20261111023444.22688-1-zhiyuanzhang912@gmail.com
Fixes: 7f27ec978b0e ("ocfs2: call ocfs2_journal_access_di() before ocfs2_journal_dirty() in ocfs2_write_end_nolock()")
Signed-off-by: Zhiyuan Zhang <zhiyuanzhang912@gmail.com>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Reported-by: <syzbot+42984127d45ad96219de@syzkaller.appspotmail.com>
Closes: https://syzkaller.appspot.com/bug?extid=42984127d45ad96219de
Reviewed-by: Joseph Qi <joseph.qi@linux.alibaba.com>
Reviewed-by: Heming Zhao <heming.zhao@suse.com>
Cc: Mark Fasheh <mark@fasheh.com>
Cc: Joel Becker <jlbec@evilplan.org>
Cc: yangwenfang <vicky.yangwenfang@huawei.com>
Cc: <stable@vger.kernel.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>

 fs/ocfs2/mmap.c |   12 +++++++++++-
 1 file changed, 11 insertions(+), 1 deletion(-)
---
 fs/ocfs2/mmap.c |   12 +++++++++++-
 1 file changed, 11 insertions(+), 1 deletion(-)

--- a/fs/ocfs2/mmap.c
+++ b/fs/ocfs2/mmap.c
@@ -103,7 +103,17 @@ static vm_fault_t __ocfs2_page_mkwrite(s
 		goto out;
 	}
 	err = ocfs2_write_end_nolock(mapping, pos, len, len, fsdata);
-	BUG_ON(err != len);
+	if (err != len) {
+		/*
+		 * ocfs2_write_end_nolock() keeps the mmap folio locked so
+		 * that it can be returned to the VM with VM_FAULT_LOCKED.
+		 * On failure nobody else will unlock it, so do it here.
+		 */
+		folio_unlock(locked_folio);
+		mlog_errno(err);
+		ret = vmf_error(err);
+		goto out;
+	}
 	ret = VM_FAULT_LOCKED;
 out:
 	return ret;


