Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796910622;
	b=X9cvfydf5JAMSru2qxom53dWk9JLHNh9nW3GZ/oZCNiLHg3AvE8ZhbaDWtUx3wVLTVjR
	 1ibSJpstPR6gww1mpt079+irLkZc7C+aPZKzPXROeoy6ImKNxkb5bh/FOTyfhZzJjVKYn
	 opvUvxY7I+s1sT8c8Kcg8AlQhPXVNQFU0kLp6B1Eke4CKXt+u/53tw76InIbVmVRIGISZ
	 44zy/ZJij+5zX9T63DzNOXjUFAXMk1lKa+YsjHWd3X4J1zmq0+02FAtd/H+6HYHviNaup
	 GkHeP9qezlFbg4vwZ/TCvRyPEUJ2m+TCv/f3yGzEHmfkvCz/Q2zSLcCYFp3DfY49/NQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796910622;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=So7Ypc3PxichsSf7r6mW7rbiwm3M62+obI9yeuiS778=;
	b=v/9YEYEZ7neulz40k6JNq83CcCX0u7Zhf1h5X+qFf73Blmt3L4N9cVdWD9tHTm83VGfJ
	 Ohh10CsfGsvU5AYrPYbqYNQankSi9zXhw7u3I/gUTAB5QD26rJB3Oy1Iy2M69DraK+YxP
	 hPnMAa/HPjtYaadDDSF3Bc5NsY45g3/JVngw6BBbz7dJIh5PQu7RyVDR9+Kwf71o6SDe/
	 y2GEhqk6QjEak1KNDNhnCk3EPFFJhaFS0sLwLVJMl1tsQEqiarOyRmfwBdr8cfyWBsLv8
	 5KVgic+a99wnSU3bpTc1+75avR72gNID9Gh6U8bvD8y99dNTmVKDzfStPUGsFhKUlcA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="TAoW/REH";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 79F05606A31A;
	Thu, 10 Dec 2026 13:50:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=TAoW/REH
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CDBE91F00936;
	Thu, 10 Dec 2026 13:50:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796910622;
	bh=So7Ypc3PxichsSf7r6mW7rbiwm3M62+obI9yeuiS778=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=TAoW/REHXnoliG1A6MHNkpjOgF1eQZ6d4KtXmk8Jg/UsZAvE2OnHOgNzKGVf3nwsg
	 jqxMP500l663JFne1i7eNcqzwSeqNJIIJXm1w27JhfcyN0rXmqIpcsRbJW/hTMZpuh
	 tgYc+TqG9FiCf1Qb0L9L8plRuNtu9AE63fAP8660=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Nilay Shroff <nilay@linux.ibm.com>,
	Qiliang Yuan <qiliang.yuan@linux.dev>,
	Keith Busch <kbusch@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 178/509] nvme-multipath: apply delayed_removal_secs changes to a pending removal
Date: Thu, 10 Dec 2026 14:35:25 +0100
Message-ID: <20261210134028.080162964@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134023.226654407@linuxfoundation.org>
References: <20261210134023.226654407@linuxfoundation.org>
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

From: Qiliang Yuan <qiliang.yuan@linux.dev>

[ Upstream commit de11351db15666ac50f498f59851d65a2d409232 ]

With delayed_removal_secs set, removing the last path of a namespace
head doesn't delete the head right away. nvme_mpath_remove_disk()
queues remove_work with the configured delay, and bios submitted in the
meantime wait on head->requeue_list in case a path comes back.

A write to delayed_removal_secs only takes effect for removals that
start later. A removal that is already pending keeps the old delay, so
clearing the attribute leaves the queued bios waiting until that delay
expires instead of failing them, and lowering or raising it doesn't
move the pending removal either. When paths remain but none of them is
usable, for example because they are ANA inaccessible, nothing
resubmits the queued bios after the attribute is cleared at all.

Requeue a pending remove_work with the new delay when the attribute is
written, cancelling it first so that the module reference taken for it
carries over. Have nvme_init_ns_head() cancel the pending removal
before it drops subsys->lock rather than after, so that a write to the
attribute cannot requeue the removal once a path is back. When the
attribute is cleared, kick requeue_work, so that the queued bios fail
right away if there is still no usable path.

With delayed_removal_secs set and no path left, the attribute is
changed two seconds later and the head is removed after (mean of two
runs, min-max in parentheses):

  delay (s)  before (ms)            after (ms)             change
  30 -> 0    26311 (26103-26518)      8.5 (8-9)            -99.97%
  30 -> 5    28281 (28037-28525)     5293 (5198-5388)      -81%
  10 -> 30    8110 (8097-8122)      30094 (30057-30130)    +271%

A direct read queued before the 30 -> 0 write fails this long after
the write, with no path left and with the only path ANA inaccessible
("> 15000" means it was still queued 15 s later):

  paths         before (ms)            after (ms)   change
  none          26261 (26071-26451)    4.5 (4-5)    -99.98%
  inaccessible  > 15000                4.5 (4-5)    < -99.97%

Fixes: 62188639ec160 ("nvme-multipath: introduce delayed removal of the multipath head node")
Suggested-by: Nilay Shroff <nilay@linux.ibm.com>
Signed-off-by: Qiliang Yuan <qiliang.yuan@linux.dev>
Reviewed-by: Nilay Shroff <nilay@linux.ibm.com>
Signed-off-by: Keith Busch <kbusch@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/nvme/host/core.c      |  7 +++++--
 drivers/nvme/host/multipath.c | 11 +++++++++++
 2 files changed, 16 insertions(+), 2 deletions(-)

diff --git a/drivers/nvme/host/core.c b/drivers/nvme/host/core.c
index 00ff9bd54d466..e8b6634384a40 100644
--- a/drivers/nvme/host/core.c
+++ b/drivers/nvme/host/core.c
@@ -4221,12 +4221,15 @@ static int nvme_init_ns_head(struct nvme_ns *ns, struct nvme_ns_info *info)
 
 	list_add_tail_rcu(&ns->siblings, &head->list);
 	ns->head = head;
-	mutex_unlock(&ctrl->subsys->lock);
-
 #ifdef CONFIG_NVME_MULTIPATH
+	/*
+	 * Cancel a pending head removal under subsys->lock, so that
+	 * delayed_removal_secs_store() never requeues it once a path is back.
+	 */
 	if (cancel_delayed_work(&head->remove_work))
 		module_put(THIS_MODULE);
 #endif
+	mutex_unlock(&ctrl->subsys->lock);
 	return 0;
 
 out_put_ns_head:
diff --git a/drivers/nvme/host/multipath.c b/drivers/nvme/host/multipath.c
index 05b248e97e071..cb8eb4ed2e1ce 100644
--- a/drivers/nvme/host/multipath.c
+++ b/drivers/nvme/host/multipath.c
@@ -1172,6 +1172,13 @@ static ssize_t delayed_removal_secs_store(struct device *dev,
 	mutex_lock(&head->subsys->lock);
 	head->delayed_removal_secs = sec;
 	assign_bit(NVME_NSHEAD_QUEUE_IF_NO_PATH, &head->flags, sec);
+	/*
+	 * Apply the new delay to a removal that is still pending. The module
+	 * reference taken for it carries over to the requeued work.
+	 */
+	if (cancel_delayed_work(&head->remove_work))
+		queue_delayed_work(nvme_wq, &head->remove_work,
+				   nvme_delayed_removal_jiffies(sec));
 	mutex_unlock(&head->subsys->lock);
 	/*
 	 * Ensure that update to NVME_NSHEAD_QUEUE_IF_NO_PATH is seen
@@ -1179,6 +1186,10 @@ static ssize_t delayed_removal_secs_store(struct device *dev,
 	 */
 	synchronize_srcu(&head->srcu);
 
+	/* Resubmit queued bios, so that they fail without a usable path */
+	if (!sec)
+		kblockd_schedule_work(&head->requeue_work);
+
 	return count;
 }
 
-- 
2.53.0



