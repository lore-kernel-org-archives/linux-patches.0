Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797436097;
	b=iyoT/tYcw0jarh3hkwqvKLPE5oL83+2Pg83kPNuIBJNdJmd6OV8a2MW90vysMLMUS1q0
	 eVsLouYxW5HU0mBnvxILgPhF/ttQFQiFNCe8nq0ghm2Z74O3GbAgw5HU9nrQ81hEcgiE0
	 Za7Jq2bnSFHJ724b0jn0xijKofON2Rp0Bdv2YRY7kz6S2dWZXjkErZZ8jiu6UG44aOJwr
	 VHNl04QJWcZHqNPmeGVfupaP7sLz2NRkTikcFR/AWW4nlR1k6hdsqofcxfD5bRNN6nNsQ
	 FocfG1ZdXkODhY4lQc3/fSgLMv7qzUDKVexHwVnOmbcbxVq2IOssHjqz8lXdfjqY+kA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797436097;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=PEoMckMJMSSlOb5upR3LEbI9v6Jf9Nw1VA8yo/it0SU=;
	b=4o3ISDNRahX0s27uDG45CH2m/QWJRxlcuxU6pb8wXwIhU7yo0ZvJxKW6ElEdJcqM8BiF
	 ILfr3AP18fHeH583YmAat/NrzvlzoilUgOgLjKlx1F09hNWkqw5J1UGZan6XVtzLT1JgU
	 q6L7YKI/bFS8Awd4l7SwYI1l8j6yI9Do4NbTv/H9S8CD/qTrpddR9I5PKJJ0rcZcw2s0Q
	 io8eqE5V4uamA3ASqbVZJOY7T4z2Ly0ZTqGBj0G+bwWo2331782kO4I7PT8St+HGzRFv3
	 kKw3ea1STQXmS6QSDbMhyWNlNv6PjTZSM/5Wr0os9FS10dNsVHti26ez8zYU5uQ8WfA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=jlynMCyP;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DA3D3606A320;
	Wed, 16 Dec 2026 15:48:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=jlynMCyP
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 059161F01562;
	Wed, 16 Dec 2026 15:48:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797436097;
	bh=PEoMckMJMSSlOb5upR3LEbI9v6Jf9Nw1VA8yo/it0SU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=jlynMCyPOp/0dOFN72A3tTPqTCTK10dM8CpM6UUAu3AeIkLHVbhin6oHjsoch29PT
	 Ssz55LVM4ZjkETlo52r8Zb6lcPYcoTtn7Cz1SI8edhETJpIA02LV4VYtFGFc5XTdIF
	 WcVXB/ePOB412XGRwK4HS5pANztXlS+ruDmAOP8k=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Guixin Liu <kanie@linux.alibaba.com>,
	Christoph Hellwig <hch@lst.de>,
	Keith Busch <kbusch@kernel.org>
Subject: [PATCH 7.3 0933/1124] nvme-fcloop: initialize port structures before publishing them
Date: Wed, 16 Dec 2026 15:51:14 +0100
Message-ID: <20261216145406.179228821@linuxfoundation.org>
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

From: Guixin Liu <kanie@linux.alibaba.com>

commit d2590da0412eef1b0d625651303bfbc117d06a3c upstream.

fcloop_create_remote_port() and fcloop_create_target_port() publish the
new port in nport before initializing its flags, lock, LS work and LS
list, and do so without fcloop_lock. A concurrent del_remote_port or
del_target_port write can pick up the half-initialized port and call
flush_work() on an uninitialized work_struct and list_empty() on an
uninitialized list head. The private area comes from kmalloc(), so
these fields contain heap garbage.

Initialize everything before publishing, and publish under fcloop_lock
so the unlink side sees either NULL or a fully initialized port.

Fixes: 38803fcffb5b ("nvme-fcloop: fix deallocation of working context")
Fixes: 437c0b824dbd ("nvme-fcloop: add target to host LS request support")
Cc: stable@vger.kernel.org
Signed-off-by: Guixin Liu <kanie@linux.alibaba.com>
Reviewed-by: Christoph Hellwig <hch@lst.de>
Signed-off-by: Keith Busch <kbusch@kernel.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/nvme/target/fcloop.c |   28 ++++++++++++++++++----------
 1 file changed, 18 insertions(+), 10 deletions(-)

--- a/drivers/nvme/target/fcloop.c
+++ b/drivers/nvme/target/fcloop.c
@@ -1445,6 +1445,7 @@ fcloop_create_remote_port(struct device
 	struct fcloop_nport *nport;
 	struct fcloop_rport *rport;
 	struct nvme_fc_port_info pinfo;
+	unsigned long flags;
 	int ret;
 
 	nport = fcloop_alloc_nport(buf, count, true);
@@ -1467,19 +1468,22 @@ fcloop_create_remote_port(struct device
 	/* success */
 	rport = remoteport->private;
 	rport->remoteport = remoteport;
-	rport->targetport = (nport->tport) ?  nport->tport->targetport : NULL;
-	if (nport->tport) {
-		nport->tport->remoteport = remoteport;
-		nport->tport->lport = nport->lport;
-	}
 	rport->nport = nport;
 	rport->lport = nport->lport;
-	nport->rport = rport;
 	rport->flags = 0;
 	spin_lock_init(&rport->lock);
 	INIT_WORK(&rport->ls_work, fcloop_rport_lsrqst_work);
 	INIT_LIST_HEAD(&rport->ls_list);
 
+	spin_lock_irqsave(&fcloop_lock, flags);
+	rport->targetport = (nport->tport) ?  nport->tport->targetport : NULL;
+	if (nport->tport) {
+		nport->tport->remoteport = remoteport;
+		nport->tport->lport = nport->lport;
+	}
+	nport->rport = rport;
+	spin_unlock_irqrestore(&fcloop_lock, flags);
+
 	return count;
 }
 
@@ -1547,6 +1551,7 @@ fcloop_create_target_port(struct device
 	struct fcloop_nport *nport;
 	struct fcloop_tport *tport;
 	struct nvmet_fc_port_info tinfo;
+	unsigned long flags;
 	int ret;
 
 	nport = fcloop_alloc_nport(buf, count, false);
@@ -1567,17 +1572,20 @@ fcloop_create_target_port(struct device
 	/* success */
 	tport = targetport->private;
 	tport->targetport = targetport;
-	tport->remoteport = (nport->rport) ?  nport->rport->remoteport : NULL;
-	if (nport->rport)
-		nport->rport->targetport = targetport;
 	tport->nport = nport;
 	tport->lport = nport->lport;
-	nport->tport = tport;
 	tport->flags = 0;
 	spin_lock_init(&tport->lock);
 	INIT_WORK(&tport->ls_work, fcloop_tport_lsrqst_work);
 	INIT_LIST_HEAD(&tport->ls_list);
 
+	spin_lock_irqsave(&fcloop_lock, flags);
+	tport->remoteport = (nport->rport) ?  nport->rport->remoteport : NULL;
+	if (nport->rport)
+		nport->rport->targetport = targetport;
+	nport->tport = tport;
+	spin_unlock_irqrestore(&fcloop_lock, flags);
+
 	return count;
 }
 


