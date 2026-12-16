Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797444988;
	b=y/yZRxiN0FeSMHUD8a83Agwj1bLooL3ve3HaCzV63q8JeH19C1JmYjHlj3Dz3at9Xeuq
	 +r4zULODaK1gq0w6XHeQtx6SLUa4ovLobTF6UCEJEELvygki3dHLPeJ9x/nZ2u8nK2o47
	 ilL9XqRNXtar4IitGYxXBBM7n7To/A2wrH4mBZ3lJ6yQI0qPL/hFN+9jZK6jt02/+VPBW
	 +rmFrvg7Ay83tT3dOPHmQ4fcmOVW3oh8+3pGjLCv89mE+Aubb7hs7m72gCIZ7k+HlaSzZ
	 biEZgevxI2cWbtx1VSVaKQqc83MqiGWlgwkud11KLqzg/7ee5nPmO6vJ9VVe4J7/eGw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797444988;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=M/tC1LbQN/MoLKZTmPPnYEnxY+zX0Hf5ejnyRZnsMcM=;
	b=mPaxTkvhYGZ15Np2YACrOglTziQXjMYkeLv8D71iOqcEx38geY0kWIXYj/s8JKIalEfV
	 Yc0ZKPCsh1TvvBTJQwNL4JvRVFZrWKEXpzeQL88GJ65qKAzYB7EMsHZlX+wJibtOtKtvD
	 woFdKblYzQUWATXnP2ddqvNqXc4ENUxusogcLM462vRDy52UqnJD3Tx1NbLT7OiNzGNuv
	 PdWE5mXfPmloL3MdD0v9QjYmm4Yx3XYgckLY56a/cCu3HMJb7cd9zV3vq9wtumWdKKMcL
	 wdvb5BDkqVYVV7Sne2Tx999zCgWQAD2/pCWhDZmJAMcV4uV2tLZBXlFLPFSVDN+wWoQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=RjYtZDKT;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7AAD4606A33C;
	Wed, 16 Dec 2026 18:16:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=RjYtZDKT
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CF7821F00936;
	Wed, 16 Dec 2026 18:16:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797444988;
	bh=M/tC1LbQN/MoLKZTmPPnYEnxY+zX0Hf5ejnyRZnsMcM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=RjYtZDKTMOuXhVhrehsyBkBupStMAejHy+ki5uWoA/zKjWJY/AAUmkk9ZaXeLTS1Z
	 iH4NKfgTbO2+lOPKS1QEoNwpK85Sl74MWSMMgqeHEKWNZE39n6L4kQpq0excdNBz0i
	 jOqGj51A55+NYa4HUFXCuWbCXVpxkFXpNpnw8qj8=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Weidong Wang <weidongw@illinois.edu>,
	Hannes Reinecke <hare@kernel.org>,
	"Martin K. Petersen (Oracle)" <mkp@kernel.org>
Subject: [PATCH 6.1 298/540] scsi: libfc: Fix rport kref leak in fc_rport_enter_ready()
Date: Wed, 16 Dec 2026 15:49:15 +0100
Message-ID: <20261216145254.434943704@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145245.998752809@linuxfoundation.org>
References: <20261216145245.998752809@linuxfoundation.org>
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

6.1-stable review patch.  If anyone has any objections, please let me know.

------------------

From: Weidong Wang <weidongw@illinois.edu>

commit cbd9818ebed38fd8ddd6af7335d60908aceb93f4 upstream.

fc_rport_enter_ready() takes a reference on the rport unconditionally, but
only queues event_work, whose handler drops that reference, when no event
is pending. If rdata->event is already set, the && short-circuits past both
queue_work() and the compensating kref_put(), so the reference is leaked
and the fc_rport_priv is never freed.

This is reachable from the wire: a PLOGI from a well-known address goes
straight to fc_rport_enter_ready(), and a second PLOGI for the same S_ID
while RPORT_EV_READY is still pending enters it again. After the rport is
logged out, kmemleak reports:

  unreferenced object 0xffff888... (size 512):
  backtrace:
    __kmalloc_noprof
    fc_rport_create
    fc_rport_recv_req
    fc_lport_recv_els_req
    fc_lport_recv
    fcoe_receive_work

Commit 823a65409c89 ("scsi: libfc: Skip additional kref updating work
event") fixed the same pattern in fc_rport_enter_delete(). Do the same
here: only take the reference when no event is pending, i.e. when the work
is actually going to be queued.

The issue was found with an LLM-based bug-finding tool; the reproducer, fix
and changelog were drafted with AI assistance (Claude), then reviewed and
tested by the submitter.

Fixes: 4d2095cc42a2 ("scsi: libfc: Revisit kref handling")
Cc: stable@vger.kernel.org
Signed-off-by: Weidong Wang <weidongw@illinois.edu>
Reviewed-by: Hannes Reinecke <hare@kernel.org>
Link: https://patch.msgid.link/20261108-h123-send-v1-1-b7672ff849f0@illinois.edu
Signed-off-by: Martin K. Petersen (Oracle) <mkp@kernel.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/scsi/libfc/fc_rport.c |    9 +++++----
 1 file changed, 5 insertions(+), 4 deletions(-)

--- a/drivers/scsi/libfc/fc_rport.c
+++ b/drivers/scsi/libfc/fc_rport.c
@@ -550,10 +550,11 @@ static void fc_rport_enter_ready(struct
 
 	FC_RPORT_DBG(rdata, "Port is Ready\n");
 
-	kref_get(&rdata->kref);
-	if (rdata->event == RPORT_EV_NONE &&
-	    !queue_work(rport_event_queue, &rdata->event_work))
-		kref_put(&rdata->kref, fc_rport_destroy);
+	if (rdata->event == RPORT_EV_NONE) {
+		kref_get(&rdata->kref);
+		if (!queue_work(rport_event_queue, &rdata->event_work))
+			kref_put(&rdata->kref, fc_rport_destroy);
+	}
 
 	rdata->event = RPORT_EV_READY;
 }


