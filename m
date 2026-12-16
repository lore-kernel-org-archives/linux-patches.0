Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797438571;
	b=i7JUW493Nt/DmNQ9E/E2oxPkp9gJFl9Zv20lttZp23FfGhQBtSJ47tYRtKPYH5Xnv7SP
	 QzT5dxu0fAWwNV3ZRVcqJRkL3M32d6qidDqANqCLkzczOvlG7/PMY55V4vOrckyacUGgx
	 pbfl5i/SM24BrYLUNYNAEzl6qDqIPWnlug/H76D/QA5RkudXqcmk9qzIARdbeKKzke0WE
	 iTF2QIG4HJTwm2rW+MrQiyiEWUBX0U5TpCApMNSu2Ca+4JOGElHkSGgqCC+sOQOM30At+
	 txMw8U9qGVko6oKG/eJdOtD5cgRF4ShMpwCooPr1IenwvgmpqpbuOC6JRqiYjifzYlw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797438571;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ZGh2TGx7gzfv5PAo588pQ0ntKs19t6KicKfTcUsJzhQ=;
	b=m2IUye/Gmw1YRL7dUFubVUgm1akwWYibjRxAxlmDB3g6LVc9fSFYjBMy0KVfs+bz/eaz
	 2GFZuUDgvftCbZ35nzGv/gPK0ruJbcCv1nBujJxbRbsN3DnmLBg2jrSEPAu5DrH75wLKk
	 Si43tODsufzpU2eMAbRYP4hWUmT9yjSltydbga7el7WoOcg8Hu+H0YDq9j5K8zIeJQ2KM
	 405O2EJir83sIhEWB5khzEn8Cbi2XQKyBNY23B+FJIbL7NzDsv/Xwfn2pUPcn4c+dU7Bq
	 vLlKW5cSvSdf/SoDvzhb5WJTq90QfCbpIRH6UpAFTWCJjH78kzmbADOluSojGhSKguA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=uKDH6DQt;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 87572606A329;
	Wed, 16 Dec 2026 16:29:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=uKDH6DQt
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DAD561F00936;
	Wed, 16 Dec 2026 16:29:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797438571;
	bh=ZGh2TGx7gzfv5PAo588pQ0ntKs19t6KicKfTcUsJzhQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=uKDH6DQtPtW/IHI+WaYLgsMN3QOs2b50esXv4xl0tcsTrBzGa+7MICkWtW+TYnCFr
	 NYzlW3EO8K7vwuvGJ3eHkI/wHRilrBa6KqY4cOLlNWdD15P2m1d826WeQjToH5qfw6
	 FoEtqd0WPCLho1JsahOWz9jQncFYVjrEYk606RGw=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	"Naulls, Peter" <PeterNaulls@eaton.com>,
	Qu Wenruo <wqu@suse.com>,
	Daniel Vacek <neelx@suse.com>,
	David Sterba <dsterba@suse.com>
Subject: [PATCH 6.18 388/986] btrfs: fix a livelock in wait_for_commit() on PREEMPT_RT
Date: Wed, 16 Dec 2026 15:44:07 +0100
Message-ID: <20261216145338.493535252@linuxfoundation.org>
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

From: Daniel Vacek <neelx@suse.com>

commit 6b456f4640f5319f1f3223cba5faddb5970ae809 upstream.

Peter reported [1] that running multiple RR tasks doing sync() on fully
preemptible kernel may starve other/normal sync() tasks due to
fs_info::trans_lock turned into rt_mutex.

This is caused by RR tasks contending over the mutex with priority over
other tasks, which in turn lack progress and they are no longer able to
remove TRANS_STATE_COMPLETED transactions from the fs_info::trans_list.

The offenders start looping in wait_for_commit() expecting the completed
transactions to get off the trans_list but since they're bouncing the
trans_lock the tasks with other/normal priority which are about to delist
such transactions never get a chance to do so due to lower priority.

A simple reproducer can be found in the mentioned email thread [1].

The situation can be resolved by boosting the priority of the starved
tasks or dropping priority of the offenders. Thought this fix prevents
the situation from happening in the first place. We simply delist the
transactions before changing them to completed state. That breaks the
loop condition.

[1] https://lore.kernel.org/linux-btrfs/SJ0PR17MB4288C46458DCE2C015839D0FBB9E2@SJ0PR17MB4288.namprd17.prod.outlook.com/

Reported-by: Naulls, Peter <PeterNaulls@eaton.com>
Fixes: 5fd76bf31ccfe ("btrfs: fix relocation crash due to premature return from btrfs_commit_transaction()")
CC: stable@vger.kernel.org # 5.15+
Tested-by: Naulls, Peter <PeterNaulls@eaton.com>
Reviewed-by: Qu Wenruo <wqu@suse.com>
Signed-off-by: Daniel Vacek <neelx@suse.com>
Signed-off-by: David Sterba <dsterba@suse.com>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 fs/btrfs/disk-io.c     |   18 +++++++-----------
 fs/btrfs/transaction.c |   15 +++++----------
 2 files changed, 12 insertions(+), 21 deletions(-)

--- a/fs/btrfs/disk-io.c
+++ b/fs/btrfs/disk-io.c
@@ -4257,10 +4257,6 @@ static void warn_about_uncommitted_trans
 			   trans->transid, dirty_bytes);
 		btrfs_cleanup_one_transaction(trans);
 
-		if (trans == fs_info->running_transaction)
-			fs_info->running_transaction = NULL;
-		list_del_init(&trans->list);
-
 		btrfs_put_transaction(trans);
 		trace_btrfs_transaction_commit(fs_info);
 	}
@@ -4883,7 +4879,13 @@ void btrfs_cleanup_one_transaction(struc
 				     EXTENT_DIRTY);
 	btrfs_destroy_pinned_extent(fs_info, &cur_trans->pinned_extents);
 
-	cur_trans->state =TRANS_STATE_COMPLETED;
+	spin_lock(&fs_info->trans_lock);
+	if (cur_trans == fs_info->running_transaction)
+		fs_info->running_transaction = NULL;
+	list_del_init(&cur_trans->list);
+	spin_unlock(&fs_info->trans_lock);
+
+	cur_trans->state = TRANS_STATE_COMPLETED;
 	wake_up(&cur_trans->commit_wait);
 }
 
@@ -4919,12 +4921,6 @@ static int btrfs_cleanup_transaction(str
 		}
 		btrfs_cleanup_one_transaction(t);
 
-		spin_lock(&fs_info->trans_lock);
-		if (t == fs_info->running_transaction)
-			fs_info->running_transaction = NULL;
-		list_del_init(&t->list);
-		spin_unlock(&fs_info->trans_lock);
-
 		btrfs_put_transaction(t);
 		trace_btrfs_transaction_commit(fs_info);
 		spin_lock(&fs_info->trans_lock);
--- a/fs/btrfs/transaction.c
+++ b/fs/btrfs/transaction.c
@@ -2085,12 +2085,7 @@ static void cleanup_transaction(struct b
 
 	spin_unlock(&fs_info->trans_lock);
 
-	btrfs_cleanup_one_transaction(trans->transaction);
-
-	spin_lock(&fs_info->trans_lock);
-	if (cur_trans == fs_info->running_transaction)
-		fs_info->running_transaction = NULL;
-	spin_unlock(&fs_info->trans_lock);
+	btrfs_cleanup_one_transaction(cur_trans);
 
 	if (trans->type & __TRANS_FREEZABLE)
 		sb_end_intwrite(fs_info->sb);
@@ -2587,6 +2582,10 @@ int btrfs_commit_transaction(struct btrf
 		btrfs_clear_space_info_full(fs_info);
 
 	btrfs_set_last_trans_committed(fs_info, cur_trans->transid);
+
+	spin_lock(&fs_info->trans_lock);
+	list_del_init(&cur_trans->list);
+	spin_unlock(&fs_info->trans_lock);
 	/*
 	 * We needn't acquire the lock here because there is no other task
 	 * which can change it.
@@ -2595,10 +2594,6 @@ int btrfs_commit_transaction(struct btrf
 	wake_up(&cur_trans->commit_wait);
 	btrfs_trans_state_lockdep_release(fs_info, BTRFS_LOCKDEP_TRANS_COMPLETED);
 
-	spin_lock(&fs_info->trans_lock);
-	list_del_init(&cur_trans->list);
-	spin_unlock(&fs_info->trans_lock);
-
 	btrfs_put_transaction(cur_trans);
 	btrfs_put_transaction(cur_trans);
 


