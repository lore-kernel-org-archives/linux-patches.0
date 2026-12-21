Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797868531;
	b=X+qJRSZwhne+baekDQE1AzMbuv/n1nswqPvkgLkHNJfD0jaseFnt7ZzvmnTrTOH5g1QD
	 XTJI/GZJmzN+j8r7F+LIDNrkQeueB1/jrEQQvJjGfDdCyKA0DTAcGAfdRUqA0Ov4ZifhS
	 d1gb03zRo5jkfEIMwIr981DRZR9zWQjHUaAsCMM/MyEX/nVXwMCKqep1Uqs7TUxo3npJs
	 VMiWgmAwp4j2tggb/olIe+aV74ZdRt2QJJg7sbVZE6TnmVnXu1J3r8o1jjROSX9B2fQRI
	 82bMKkYvMkHeRk5lU5/8UrC79WZPNBTAwUn0jPaeZjnLHb5BHQtaJqkHCVLxZxhpb4A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797868531;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=pVzkUTXm7RA+xHS18i0biCtMacp+i0t7qEMuUgNwmoA=;
	b=vPP9RBU5e6Hh0LNh2MQTBPO5/waA7Hc5fNG8fKNFnqicvxMl8c8Qs2ndSrWZ3MOuVzb+
	 Ey3SW51TwKvjax2J/6crHY7JYWSIW3LYbg8zaAp7/z15mRUTQm54BL3UXpKewiD2L7v5r
	 jIVf7Ae/DqcrrTKZx77uvNPq6/C/ol7yEKiRs3OeQOXWQ5GWjk+Yyjs0qGyMW3udNA5XZ
	 H9gsU7Gz7FfLvm6kRGWoeQ86eOVTvo9TKrNlrdcPblMFed4SxAdQ1X/tbdTh7LCk579hU
	 c/4PlrlvTEMX6cmjUazUip+M6650c6wt/BneVVSE4x9pHk0AqdyUpkOXVDalCv/C6Jg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=mGdHh8yB;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6BC7C606A333;
	Mon, 21 Dec 2026 15:55:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=mGdHh8yB
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BF77B1F000DA;
	Mon, 21 Dec 2026 15:55:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797868531;
	bh=pVzkUTXm7RA+xHS18i0biCtMacp+i0t7qEMuUgNwmoA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=mGdHh8yBKNwrDk1KvHq/7izlJUFYgeQPEhB40oilrzK2qmA3jx4PHijqpUvWDUx3E
	 4dPjudS1aO88JwhC3V0fD4tAe9yiPG3AA15/pxwM/hPkt2iJAlpwCOrH/meEJ3AzwG
	 qFRj55kSDBfkXNzFd+bRqz1YwDIBr2OjfrDNwHOk=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Pavee Zheng <pavee.zheng@gmail.com>,
	Tejun Heo <tj@kernel.org>,
	"Christian Brauner (Amutable)" <brauner@kernel.org>
Subject: [PATCH 7.3 027/359] writeback: pin bdi in inode_switch_wbs_work_fn() for root wb
Date: Mon, 21 Dec 2026 16:48:47 +0100
Message-ID: <20261221155106.642228328@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261221155105.993400613@linuxfoundation.org>
References: <20261221155105.993400613@linuxfoundation.org>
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

From: Pavee Zheng <pavee.zheng@gmail.com>

commit 24f91aae050e10d3744a75bb3c93d357dd54f44e upstream.

Commit 31c1d19ead2c ("writeback: use a per-sb counter to drain inode wb
switches at umount") replaced flush_workqueue(isw_wq) in
cgroup_writeback_umount() with a per-sb counter drained via
cgroup_writeback_unpin(sb).  However, process_inode_switch_wbs() calls
cgroup_writeback_unpin(sb) before calling wb_put(new_wb), and
inode_switch_wbs_work_fn() subsequently calls wb_put(new_wb).

For non-root cgwbs, inode_switch_wbs_work_fn() grabs a percpu_ref on
new_wb via wb_get(new_wb), which pins new_wb->bdi until
cgwb_release_workfn() drops it.  For the root writeback (&bdi->wb),
wb->refcnt is unused, so wb_get() and wb_put() do not keep bdi alive
(while wb_put() still dereferences wb->bdi).  Once
cgroup_writeback_unpin(sb) wakes umount, generic_shutdown_super() can
unregister and free bdi via bdi_put(sb->s_bdi) -> release_bdi() ->
kfree(bdi) before process_inode_switch_wbs() and
inode_switch_wbs_work_fn() finish accessing &bdi->wb:

  BUG: KASAN: slab-use-after-free in inode_switch_wbs_work_fn+0xf9c/0x1330
  Read of size 8 at addr ffff00000c632068 by task kworker/0:2/67
  Workqueue: inode_switch_wbs inode_switch_wbs_work_fn
  Call trace:
   __asan_load8
   inode_switch_wbs_work_fn
   process_one_work
  Freed by task 93:
   kfree
   release_bdi
   bdi_put
   generic_shutdown_super
   kill_anon_super
   btrfs_kill_super

In inode_switch_wbs_work_fn(), while list is non-empty every queued
isw still holds cgroup_writeback_pin(sb) and pinned inodes referencing
a non-root old_wb, keeping bdi alive. So pin bdi with bdi_get() next to
wb_get() there and drop it with bdi_put() after wb_put() once all items
are processed. That keeps the root wb alive as well.

Fixes: e1b849cfa6b6 ("writeback: Avoid contention on wb->list_lock when switching inodes")
Cc: stable@vger.kernel.org
Signed-off-by: Pavee Zheng <pavee.zheng@gmail.com>
Link: https://patch.msgid.link/20261212-writeback-pin-bdi-root-wb-v1-1-7d677ac2f421@gmail.com
Acked-by: Tejun Heo <tj@kernel.org>
[brauner: pin the bdi unconditionally as Jan suggested]
Signed-off-by: Christian Brauner (Amutable) <brauner@kernel.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 fs/fs-writeback.c |    7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

--- a/fs/fs-writeback.c
+++ b/fs/fs-writeback.c
@@ -593,6 +593,7 @@ void inode_switch_wbs_work_fn(struct wor
 	struct bdi_writeback *new_wb = container_of(work, struct bdi_writeback,
 						    switch_work);
 	struct inode_switch_wbs_context *isw, *next_isw;
+	struct backing_dev_info *bdi = new_wb->bdi;
 	struct llist_node *list;
 
 	list = llist_del_all(&new_wb->switch_wbs_ctxs);
@@ -605,9 +606,12 @@ void inode_switch_wbs_work_fn(struct wor
 
 	/*
 	 * Grab our reference to wb so that it cannot get freed under us
-	 * after we process all the isw items.
+	 * after we process all the isw items. wb_get() is a no-op for the
+	 * root wb, so also grab a reference to the bdi. That keeps the root
+	 * wb alive as well.
 	 */
 	wb_get(new_wb);
+	bdi_get(bdi);
 	/*
 	 * In addition to synchronizing among switchers, I_WB_SWITCH
 	 * tells the RCU protected stat update paths to grab the i_page
@@ -620,6 +624,7 @@ void inode_switch_wbs_work_fn(struct wor
 	llist_for_each_entry_safe(isw, next_isw, list, list)
 		process_inode_switch_wbs(new_wb, isw);
 	wb_put(new_wb);
+	bdi_put(bdi);
 }
 
 static bool inode_prepare_wbs_switch(struct inode *inode,


