Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797438782;
	b=e4hWqQgMQryK+IWa5pBkQW+FafWeVzaCv3mD1E4RcoQFZq1R6UGtXLr5SfyFarsMUlDM
	 RWT1ow2MCvQsjMYs2jhKVKW42Qiw2fM8KuAats6ELYIO3CwAM9iB4qzrt9EHVUiCdmEfD
	 UbwIcyPc1a2DIyuYRmpS1qvI1IKlbHFdjCK5JKR4B1tzvXT28AKHON5/1EiFWrxU+9hXj
	 lqPsoK5IdiBUUnpft5KR1Zju3Zs2p/eVw7/7qVjBWvW4OeS4u05q5ZWYMw0gwkEPiIWSs
	 LR+n5+vh31F2Re3eBg/FEb/cjMRXrSPiAf24aQKPV6OcumJscrcjataDn9U/ev0tQAA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797438782;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=lpeeIGSm0VnDmWn/Q0d9ycb5vOj1lw3Ax0oP/rrZ/tk=;
	b=lSvKq6bbwVa1vgekk96ngoTResUJuM4ikukze3KkbiAlHmXS1aFZuftcqQ7mFZZNyTd6
	 tPVJwZqSwlwK/813WXiUoRNT//PXN8S/96ApvfV6r8S94T4x1DqOL0eX67osQamJyl+ZN
	 Ji+Ri1BQTaKxV0oA8QNa42p7AUEpOjQDHoZRXwIi8QLjQAMb/6ZcPIg53Rqn5J1U1In2T
	 0QmnaG0H2EVMjLdF8eVaM4oIRKOTjFpvoxlW21pEhF2+M1C8RxO1UawlM+XEOSQ6am4os
	 jPjtxJ0nLKSm4w18VPiHjMQv43e4oYoeRiNTaCMFMfImrQNpKO5nQtadyTZmBocrIrg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=wqVXPPsS;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1CC20606A326;
	Wed, 16 Dec 2026 16:33:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=wqVXPPsS
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2952B1F00936;
	Wed, 16 Dec 2026 16:33:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797438781;
	bh=lpeeIGSm0VnDmWn/Q0d9ycb5vOj1lw3Ax0oP/rrZ/tk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=wqVXPPsSprq5M9VnXjHdaM4ErwCN9F+7WluKnhZeDKPDg/5L5pT4wUCLK78zmJrSV
	 KT0hPU2i5lq/swS60vKR4m9S50UTpHi5h94FKJB1EbR3kaMWBuc68tFL24RX8nv9HM
	 N17ETReC83y2yhne8IXJlSlLvVnIheynoEZLP9ts=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Weidong Wang <weidongw@illinois.edu>,
	Hannes Reinecke <hare@kernel.org>,
	"Martin K. Petersen (Oracle)" <mkp@kernel.org>
Subject: [PATCH 6.18 464/986] scsi: libfc: Fix rport kref leak in fc_rport_enter_ready()
Date: Wed, 16 Dec 2026 15:45:23 +0100
Message-ID: <20261216145340.192426462@linuxfoundation.org>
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


