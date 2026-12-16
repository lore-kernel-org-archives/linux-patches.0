Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797440310;
	b=Ma6c7+cdckwbrJ25zs1IniWV91DPiYpJ3HRrwxjwDiTaGgO9DU3Vkz9XuAl93m8zkKJT
	 u8dlivizMjeAVjIj26iLv7PHCF2iTdxXvv2T9nMqeK0KH+pA68R1/SJLP/9Hr71frHKyw
	 YoiIGZCUeKBy7emc2x0NCUeVUctJkGkb6qqZ0ojABBCilDzQeiw7GV8xswI/ksC+cMBcU
	 Ox48POh6LRtywMehnlGWVfOPH25CMMgBytO0GrD9n6ZYOHc/80NPJDatTeOlA/Hs0M1+U
	 xVi0pLdr/dPUjJli5qbigegXZMhf1yau7kEEaR8/hJbqYhQCLW275izX5C/vyMMDLig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797440310;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=xQVzg7wheb5XPMdiu1823rLbeC7htHILjmhBg1s0ypo=;
	b=JohH4bScdQQJ49kN+BN3wZHUBYgoUgTTpnXb9QJAFBK4xmIKZLvTJjNdvfCW7DL6tDk9
	 ziSAPwEg0GCu29lY40wCQp6+ekf92VfwN+BUu9r99myy1SiMMYwE87x3C6sTVIKsdKXu3
	 dR/QHFi3U3Je0ErWkJwap8fmiVaSvQ6tx5QqV4qGp6hLxlWdeGQJdVk+7SZS85iDfxt1+
	 S2gin9udLwmedlMtp5euzESR5tqqpkOzk3uZbDXty3Hu3gL65mFA6hLeXZ64H2De3C94x
	 o5zVRKNP93Sr3n1R3hl8BA21roFleYmav2xufqP45fKvufjjurcX+GrGt4o3iFap1Jg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=plf6d9sU;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D85BD606A31D;
	Wed, 16 Dec 2026 16:58:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=plf6d9sU
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CD8461F00936;
	Wed, 16 Dec 2026 16:58:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797440310;
	bh=xQVzg7wheb5XPMdiu1823rLbeC7htHILjmhBg1s0ypo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=plf6d9sU2ndcuPekJs++e/nK2EBn+iZtm2tba6GRPzgbJQcIZveckU5XPR94hbf/U
	 QTfduBUMjSrzZgpxXNdGO8zk3vxhna5O8ly8a1JuwMiiLpCnZvwgaYbz6qKAMbtF/e
	 ypGHaeGTFUBKBXPCcPtvEkHFoTlQ+MF9ZchzJsWg=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Guixin Liu <kanie@linux.alibaba.com>,
	Christoph Hellwig <hch@lst.de>,
	Hannes Reinecke <hare@kernel.org>,
	Keith Busch <kbusch@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12 024/747] nvmet-fc: skip hostport handling when the LLDD provides no hosthandle
Date: Wed, 16 Dec 2026 15:41:34 +0100
Message-ID: <20261216145306.209372350@linuxfoundation.org>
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

From: Guixin Liu <kanie@linux.alibaba.com>

[ Upstream commit e1aad0f1130a4057dff78f392f31d934c8b3bbad ]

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
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/nvme/target/fc.c | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/drivers/nvme/target/fc.c b/drivers/nvme/target/fc.c
index 02d11097decce..77b639fd7e591 100644
--- a/drivers/nvme/target/fc.c
+++ b/drivers/nvme/target/fc.c
@@ -483,6 +483,8 @@ nvmet_fc_xmt_disconnect_assoc(struct nvmet_fc_tgt_assoc *assoc)
 	 * message is normal. Otherwise, send unless the hostport has
 	 * already been invalidated by the lldd.
 	 */
+	if (!assoc->hostport)
+		return;
 	if (!tgtport->ops->ls_req || assoc->hostport->invalid)
 		return;
 
@@ -1191,7 +1193,8 @@ nvmet_fc_target_assoc_free(struct kref *ref)
 	/* Send Disconnect now that all i/o has completed */
 	nvmet_fc_xmt_disconnect_assoc(assoc);
 
-	nvmet_fc_hostport_put(assoc->hostport);
+	if (assoc->hostport)
+		nvmet_fc_hostport_put(assoc->hostport);
 	spin_lock_irqsave(&tgtport->lock, flags);
 	oldls = assoc->rcv_disconn;
 	spin_unlock_irqrestore(&tgtport->lock, flags);
@@ -1533,7 +1536,8 @@ nvmet_fc_invalidate_host(struct nvmet_fc_target_port *target_port,
 	spin_lock_irqsave(&tgtport->lock, flags);
 	list_for_each_entry_safe(assoc, next,
 				&tgtport->assoc_list, a_list) {
-		if (assoc->hostport->hosthandle != hosthandle)
+		if (!assoc->hostport ||
+		    assoc->hostport->hosthandle != hosthandle)
 			continue;
 		if (!nvmet_fc_tgt_a_get(assoc))
 			continue;
-- 
2.53.0



