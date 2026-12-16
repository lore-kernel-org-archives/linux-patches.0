Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797440307;
	b=YvY3aeS0Eyq9G+o8CZBzCNWe+U/LZksEAEmpfxjEb36RcYZEcDuaEBe745vKP2B/7XUG
	 yxHHBsdyAFMtj8dOyQeydVY/SDdLHkFXzRoa1ExN9Gx21vUb6lyKdloDegFgDGFIvr2pK
	 HUb0M87tq9zfHiEtshZzfl5H5IRcFq+ObogD+MGSxvT6NXq+8kKc59ofQY04dLOsPRXAf
	 FLt+wysSN1GC7LyPSpz9cxThX1i8sITC0i7xetHtCMIf5QRhD/mF76bmkhm02mo/KQK+j
	 xkexPFVk7hphZn2U+V5nJ+9Hkpm6UNES9AV3xVaWG+KrWlY1Vtc0kIu4e/6kW0uysPQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797440307;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=odZTp//1qi1g2Yz6Q1UCR3EpCPaVFeBJbiLhGF/4Q/k=;
	b=QhzFcLhpGPvaNOLWoTP8MbDiVQ0Asd45C/JttLbPHsj4XZjgtpDbHg5olcRI07RWsT+A
	 WoxrrncfKSzgApFDLqx3UNY6sYF+lN2WtwU+HFNkGMm3M/GgUbbvcCTvRplvV8T1d0Rjt
	 ca5SkQvntFpIYAQ5SYOMX0ZHIU56xLsD1Dsrx6sImTnXzWsUhY3kXKRCu/RtlB35K/Jak
	 SxeJNLS6uNAjfH1JpuSahjaam82vq1TDtW3aA16TDWK7HgGAw+ENSdAphYSri16B+G/CC
	 k7+0PhQb6hggUcf7XejE6wbs0eo2jl+66jgLfYxsuSZCgbs6nLqlb+RWRqZgf42jYGw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=G6kvfhhP;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9592B606A321;
	Wed, 16 Dec 2026 16:58:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=G6kvfhhP
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EB1981F00936;
	Wed, 16 Dec 2026 16:58:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797440307;
	bh=odZTp//1qi1g2Yz6Q1UCR3EpCPaVFeBJbiLhGF/4Q/k=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=G6kvfhhP3GfaG1FTAwsCZ4g01c6t7JkjZyCkuR2yQSogTBO1vISG0yQPw8XS9wiUY
	 6f+dtP2XZ3obPCaRqJl9n7alviEdtF4QfhnoyJK9U3KOuNX/eC3KHCtLq3FtxuTIlS
	 XD7SyeUlMYErYDj82fvDhTfyg4HRdhuTBckhvLXM=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Daniel Wagner <wagi@kernel.org>,
	Hannes Reinecke <hare@suse.de>,
	Christoph Hellwig <hch@lst.de>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12 023/747] nvmet-fc: inline nvmet_fc_free_hostport
Date: Wed, 16 Dec 2026 15:41:33 +0100
Message-ID: <20261216145306.183443222@linuxfoundation.org>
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

From: Daniel Wagner <wagi@kernel.org>

[ Upstream commit 88517565b5929436741012938702385ef885a9c2 ]

No need for this tiny helper with only one user, let's inline it.

And since the hostport ref counter needs to stay in sync, it's not
optional anymore to give back the reference.

Signed-off-by: Daniel Wagner <wagi@kernel.org>
Reviewed-by: Hannes Reinecke <hare@suse.de>
Signed-off-by: Christoph Hellwig <hch@lst.de>
Stable-dep-of: e1aad0f1130a ("nvmet-fc: skip hostport handling when the LLDD provides no hosthandle")
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/nvme/target/fc.c | 22 ++++++----------------
 1 file changed, 6 insertions(+), 16 deletions(-)

diff --git a/drivers/nvme/target/fc.c b/drivers/nvme/target/fc.c
index c8ca40bf030b4..02d11097decce 100644
--- a/drivers/nvme/target/fc.c
+++ b/drivers/nvme/target/fc.c
@@ -1005,16 +1005,6 @@ nvmet_fc_hostport_get(struct nvmet_fc_hostport *hostport)
 	return kref_get_unless_zero(&hostport->ref);
 }
 
-static void
-nvmet_fc_free_hostport(struct nvmet_fc_hostport *hostport)
-{
-	/* if LLDD not implemented, leave as NULL */
-	if (!hostport || !hostport->hosthandle)
-		return;
-
-	nvmet_fc_hostport_put(hostport);
-}
-
 static struct nvmet_fc_hostport *
 nvmet_fc_match_hostport(struct nvmet_fc_tgtport *tgtport, void *hosthandle)
 {
@@ -1201,7 +1191,7 @@ nvmet_fc_target_assoc_free(struct kref *ref)
 	/* Send Disconnect now that all i/o has completed */
 	nvmet_fc_xmt_disconnect_assoc(assoc);
 
-	nvmet_fc_free_hostport(assoc->hostport);
+	nvmet_fc_hostport_put(assoc->hostport);
 	spin_lock_irqsave(&tgtport->lock, flags);
 	oldls = assoc->rcv_disconn;
 	spin_unlock_irqrestore(&tgtport->lock, flags);
@@ -1459,11 +1449,6 @@ nvmet_fc_free_tgtport(struct kref *ref)
 	struct nvmet_fc_tgtport *tgtport =
 		container_of(ref, struct nvmet_fc_tgtport, ref);
 	struct device *dev = tgtport->dev;
-	unsigned long flags;
-
-	spin_lock_irqsave(&nvmet_fc_tgtlock, flags);
-	list_del(&tgtport->tgt_list);
-	spin_unlock_irqrestore(&nvmet_fc_tgtlock, flags);
 
 	nvmet_fc_free_ls_iodlist(tgtport);
 
@@ -1627,6 +1612,11 @@ int
 nvmet_fc_unregister_targetport(struct nvmet_fc_target_port *target_port)
 {
 	struct nvmet_fc_tgtport *tgtport = targetport_to_tgtport(target_port);
+	unsigned long flags;
+
+	spin_lock_irqsave(&nvmet_fc_tgtlock, flags);
+	list_del(&tgtport->tgt_list);
+	spin_unlock_irqrestore(&nvmet_fc_tgtlock, flags);
 
 	nvmet_fc_portentry_unbind_tgt(tgtport);
 
-- 
2.53.0



