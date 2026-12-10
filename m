Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796911777;
	b=E52J3T/kG3dUvVk+R1Ey4gqLw8DtHEE9D2tVxNwAC7pFWdYKTQpBND4upK8KGb6mf7od
	 IpMX/XRc4fau2LIC8W9jOV7R465XcOC5kEyQrAQeQtoQzrm59k1jRC1078THwBZzYUkzW
	 pEF7nR5MREZRlaRUBIiPohxG0hRgr32L6XQeo41Zqsi9UBL3ofuto9TNcG+rkgXkeH60T
	 aVsZhA5Oj5C4GdEdsdIr6okLwcW+UeziXC5NtiSoH1j1ycQHXzg8hB2IDWc+YIKu1o2Xb
	 Wy9a4ljlofGMGICKAxHYYrAJwqGu3cDNYMwB6utsWZMn58E1rjlqey6rfBR2aW1khlQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796911777;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=WChRf8QhTOqzv6hAoTzdSryGGW1ZkkciGRjsqXIcT0A=;
	b=Tr0v0sojAmHvIef3wCjXujENLG7UPIjWHv4LoQC2Eu7vfdIC9h9JkNK/REblMgbxl/14
	 9+EphmcMDSqumAE5vGV3RKurgGbHzGRQB0CTQyDJ8rm2qqz6WYwauZgZ12MyFxpFvGwgO
	 alh1Nuf0ln73O0RBJo5afoEdnbdYUQ5b2jJP8NKb0VUwBddckUy7VTOg7/g/Wt+0edeR0
	 c6pGzd6QsgfYLcJAb9cH66zzWOVmJu+dCCRdbDriFfZ2WH9s/nh3hQs3T1ZJmWGJAO8kp
	 7G+JHLabgY2l9qPo8N0f6lrj+39IVumm/DhHN2dttM1U7oXzQO047UTl/agri+ZOiRw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=nsYjvAC2;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 804BC606A325;
	Thu, 10 Dec 2026 14:09:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=nsYjvAC2
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D4BD41F00A06;
	Thu, 10 Dec 2026 14:09:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796911777;
	bh=WChRf8QhTOqzv6hAoTzdSryGGW1ZkkciGRjsqXIcT0A=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=nsYjvAC2vT368ycyNvSqYky/0rMXHCh+8ahJerUyIQGICRTvFvUaLoo70WOp8lLbn
	 Itb+7rWh3cHqyfnvm3SzVwDvLZWzxJ10C2DWe/Ys34IjO4PFN/n5/e87u9eaABDo7L
	 Q6EGAOJMuV8FWKDykNzC/mvmYGF2RRAmShrnBRS8=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Guixin Liu <kanie@linux.alibaba.com>,
	Christoph Hellwig <hch@lst.de>,
	Hannes Reinecke <hare@kernel.org>,
	Keith Busch <kbusch@kernel.org>
Subject: [PATCH 6.18 079/588] nvmet-fc: skip hostport handling when the LLDD provides no hosthandle
Date: Thu, 10 Dec 2026 14:32:31 +0100
Message-ID: <20261210134034.111278574@linuxfoundation.org>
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
Content-Transfer-Encoding: 8bit

6.18-stable review patch.  If anyone has any objections, please let me know.

------------------

From: Guixin Liu <kanie@linux.alibaba.com>

commit e1aad0f1130a4057dff78f392f31d934c8b3bbad upstream.

nvmet_fc_alloc_hostport() returns NULL when the LLDD does not implement
the hosthandle abstraction, but the association lifetime code assumes
an association always has a hostport:

  - nvmet_fc_xmt_disconnect_assoc() reads assoc->hostport->invalid
  - nvmet_fc_target_assoc_free() drops the hostport reference
    unconditionally
  - nvmet_fc_invalidate_host() compares assoc->hostport->hosthandle
    while scanning the association list

The first and the third dereference were introduced by removing the
NULL checks on the assumption that an association always has a
hostport, and the second by inlining nvmet_fc_free_hostport(), which
dropped the pointer check of the inlined helper.  A Create Association
failure on such a transport then crashes the target.

Restore the checks: skip the Disconnect Association exchange, skip the
hostport reference drop (there is no reference to balance, the
association never took one), and skip hosthandle matching in the
invalidation scan.

Fixes: 50b474e1faff5 ("nvmet-fc: remove null hostport pointer check")
Fixes: 88517565b5929 ("nvmet-fc: inline nvmet_fc_free_hostport")
Cc: stable@vger.kernel.org
Signed-off-by: Guixin Liu <kanie@linux.alibaba.com>
Reviewed-by: Christoph Hellwig <hch@lst.de>
Reviewed-by: Hannes Reinecke <hare@kernel.org>
Signed-off-by: Keith Busch <kbusch@kernel.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/nvme/target/fc.c |    8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

--- a/drivers/nvme/target/fc.c
+++ b/drivers/nvme/target/fc.c
@@ -483,6 +483,8 @@ nvmet_fc_xmt_disconnect_assoc(struct nvm
 	 * message is normal. Otherwise, send unless the hostport has
 	 * already been invalidated by the lldd.
 	 */
+	if (!assoc->hostport)
+		return;
 	if (!tgtport->ops->ls_req || assoc->hostport->invalid)
 		return;
 
@@ -1189,7 +1191,8 @@ nvmet_fc_target_assoc_free(struct kref *
 	/* Send Disconnect now that all i/o has completed */
 	nvmet_fc_xmt_disconnect_assoc(assoc);
 
-	nvmet_fc_hostport_put(assoc->hostport);
+	if (assoc->hostport)
+		nvmet_fc_hostport_put(assoc->hostport);
 	spin_lock_irqsave(&tgtport->lock, flags);
 	oldls = assoc->rcv_disconn;
 	spin_unlock_irqrestore(&tgtport->lock, flags);
@@ -1541,7 +1544,8 @@ nvmet_fc_invalidate_host(struct nvmet_fc
 	spin_lock_irqsave(&tgtport->lock, flags);
 	list_for_each_entry_safe(assoc, next,
 				&tgtport->assoc_list, a_list) {
-		if (assoc->hostport->hosthandle != hosthandle)
+		if (!assoc->hostport ||
+		    assoc->hostport->hosthandle != hosthandle)
 			continue;
 		if (!nvmet_fc_tgt_a_get(assoc))
 			continue;


