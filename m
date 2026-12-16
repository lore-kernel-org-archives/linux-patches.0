Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797439699;
	b=d3jd9ZQBrNCHepXyxdjXq+F0Cxs6DJmhbJjHe/HAL3BLvdewDKv5TQoRn0Q5JFFBMLw8
	 bgEF4kx4ooKv71RwSwofeZXtXr2PO1QR1qq5eMakaPX7hBiy402aVHsj29QCE5ktv9M+2
	 dzg2DES+xm0a2kuDOOx9H9QfluFs8Ep7hdMl6Ja9j8AzXEnRnSR7D0W2eLCsKRwtjug0U
	 B2tfU5uovEWgUWZpGvEULxQuumjHKWdA6HVxp7/XHxwoJ7CkICNuvmvdV8NIUdopqlIbS
	 XpmfM+d95UYDtY/p56ofhSfBdD4s8R/YdM8ulLA3N7KCpjxPTvMT49pvzTNUzvaladw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797439699;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Tv2BAktdZEBAyCHM9W+35fWDWZcokE5wHjkWVgnv7hg=;
	b=WQjHQQUSnWcOfCgBwZuxpW9Cl9m45+/XoaU2x0xnxaGlH6NNTWwt78+dWb0A4x8goPCm
	 wTVFfssbMFZSEzvEWIHHxg4KoB7u6HlaVFrm3mTAsDrzJxzqn+P2NqDaR7omMDBtOHhl/
	 aqHqhuK1pGr7R4cLi936k+hGAR5xMKpAuLtf1P1o4E5ftuzj3/Q40g3h4HDaDwmMw0f+1
	 JhmG0lHx48ycQjcqzmJLJBgFu5yP3PvWctMS+nUPuw3Ev2sUBe81SnyWgrxsVJmjLwBDh
	 nFw57hl30svhUosUM1eFMblzkxoBCdHgImYKL/fUpaHhLCcVziRPXXqHjedDGPtKLYg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=fqKExccd;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5DE37606A322;
	Wed, 16 Dec 2026 16:48:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=fqKExccd
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AA0641F0156F;
	Wed, 16 Dec 2026 16:48:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797439699;
	bh=Tv2BAktdZEBAyCHM9W+35fWDWZcokE5wHjkWVgnv7hg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=fqKExccd8/SUgoGJ7EmFkfHF2PeJ5J1e9pAgJMVHZUz6xkHqk/lvqpOQaJPvFDtM6
	 ghFSMZW/lO0QpYA68qzVzMLykIryC75JgTiEabWhWZEiYM5K+t5ld2WRQWcTq+MMUG
	 MCTugzbFbE64m6TO1ayWEQ7pED9GMC6MaqgOJKLw=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Guixin Liu <kanie@linux.alibaba.com>,
	Christoph Hellwig <hch@lst.de>,
	Keith Busch <kbusch@kernel.org>
Subject: [PATCH 6.18 789/986] nvme-fcloop: initialize port structures before publishing them
Date: Wed, 16 Dec 2026 15:50:48 +0100
Message-ID: <20261216145347.833510078@linuxfoundation.org>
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
@@ -1442,6 +1442,7 @@ fcloop_create_remote_port(struct device
 	struct fcloop_nport *nport;
 	struct fcloop_rport *rport;
 	struct nvme_fc_port_info pinfo;
+	unsigned long flags;
 	int ret;
 
 	nport = fcloop_alloc_nport(buf, count, true);
@@ -1464,19 +1465,22 @@ fcloop_create_remote_port(struct device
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
 
@@ -1544,6 +1548,7 @@ fcloop_create_target_port(struct device
 	struct fcloop_nport *nport;
 	struct fcloop_tport *tport;
 	struct nvmet_fc_port_info tinfo;
+	unsigned long flags;
 	int ret;
 
 	nport = fcloop_alloc_nport(buf, count, false);
@@ -1564,17 +1569,20 @@ fcloop_create_target_port(struct device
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
 


