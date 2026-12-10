Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796910302;
	b=L3KFPFeW8ZtUKlbx4/EjSnQpXzQSLWXP0lsKotE4tVqMNlnAsmbOzjxmh5kONurPx3vA
	 ieUESyvU/u3MaqXPneUY1+ylrVHWbMmq0cqyi+Y9GbtVjY9M6iSv8bQGU+BiwIac2rgOb
	 ffbT6XJYbVclqQV2sV/3EdydBN2oaiaibb+8HmIxxq2k25klXG/ZeqlD7VKZ6yhB2DPpz
	 vREBhQolZIlRpJWHSeVkHPK29ib6tdEMxnLOyoHibSa8xh3wQxjY3DbIAyFHRh6KCtZFW
	 mW48ieal3J4La6b7rU+yWR/PPkE0OQi9/UdJkvid1HokRymqSPuaMZ7L1JMjN8PfbTA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796910302;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=FnxctT5I8oBAL5+c5VTbyFZQXdeZliUsZ20TkcNIEhU=;
	b=Sxb09yfUH98ulCzom9HwocxVuapar29oh5t4MCntRqplrvbxLP3iX7RcDA+M5IM4NZV7
	 fxrqQ8tuNfrRwjFjuc1hqGvd3roSgIpHwqzj1VHxNDiS9kSO5YDAkSqY5Cz9/fGxo5y1e
	 pR4ujJBHfwJNTBTzxlmxncTC8VAyY8B9nDTJUSZN3Mx5EtNkmPfcZollxqq0R+fZ2RAr/
	 pPK/Yx/XK5iTDNI8yuayXxj00nzOqJ46PqkO4/dK/T44H5BWq0WRXpmOfNpX0bLLPmYDj
	 aEeV5uHkn2+7NGT4PyJQfFdtrJ2VV4cDlCFdl8oLFkMk2R29ShboMW6kq2G33TVAZiA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=iyF9hZr9;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1F48D606A31A;
	Thu, 10 Dec 2026 13:45:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=iyF9hZr9
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5B0A81F0092B;
	Thu, 10 Dec 2026 13:45:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796910301;
	bh=FnxctT5I8oBAL5+c5VTbyFZQXdeZliUsZ20TkcNIEhU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=iyF9hZr9b4cK2CSOWWVFjcttgpEiGIPLu6658rYssW7GoJkhOvBz1zx4EEmznGKEr
	 i/B/HJkmI5K2W/T5atGsQsbe6ueWL2kOZgEfpdQ9QuijFRCEIWrXrTaxqqZip42R0n
	 2uUcs6xZaWFREAdp7gWlb6bxKjCd+5HihE6CK4gs=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Guixin Liu <kanie@linux.alibaba.com>,
	Christoph Hellwig <hch@lst.de>,
	Hannes Reinecke <hare@kernel.org>,
	Keith Busch <kbusch@kernel.org>
Subject: [PATCH 7.3 063/509] nvmet-fc: skip hostport handling when the LLDD provides no hosthandle
Date: Thu, 10 Dec 2026 14:33:30 +0100
Message-ID: <20261210134024.986746822@linuxfoundation.org>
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
 
@@ -1186,7 +1188,8 @@ nvmet_fc_target_assoc_free(struct kref *
 	/* Send Disconnect now that all i/o has completed */
 	nvmet_fc_xmt_disconnect_assoc(assoc);
 
-	nvmet_fc_hostport_put(assoc->hostport);
+	if (assoc->hostport)
+		nvmet_fc_hostport_put(assoc->hostport);
 	spin_lock_irqsave(&tgtport->lock, flags);
 	oldls = assoc->rcv_disconn;
 	spin_unlock_irqrestore(&tgtport->lock, flags);
@@ -1536,7 +1539,8 @@ nvmet_fc_invalidate_host(struct nvmet_fc
 	spin_lock_irqsave(&tgtport->lock, flags);
 	list_for_each_entry_safe(assoc, next,
 				&tgtport->assoc_list, a_list) {
-		if (assoc->hostport->hosthandle != hosthandle)
+		if (!assoc->hostport ||
+		    assoc->hostport->hosthandle != hosthandle)
 			continue;
 		if (!nvmet_fc_tgt_a_get(assoc))
 			continue;


