Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797441415;
	b=LnCfFBTPprRMAZnruD0MFGvkBIKrpGfd64qR1v2efg3D7jFJvam8uuhgleT20eYRdfF/
	 b/Afd62yGj9JE3iGtHzLX58XYCZlMbiuz1Tg/vLpXyK3dFU7o7Ynm+udPdNVaL5Js6LBU
	 7SH9gRD9nvqGbWGfg4B2ueFislQt//yvnKUeHMwES/Ovo5C6pjct3GojFA/Nz5seewAVF
	 4nhvUH1RX2zMxT+EtiwR8p0fZAhlbe9lE4XqoEz6Lf0HuPyUL1M2Hb7ne1Jw9qP6QKZzJ
	 SjCFwkvgT27DUP3PPfvhxtGV24F/UcCY+iDvRnkrpt55P/BrwWkFLBPefoG8juNHIBg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797441415;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=TAPtJJG84gx89KFspYT1xLNUm5Z66516utPLSp1S+qQ=;
	b=XICDVV/Th141UIv484/rXjkpelWkYerTQOsL+B68eTmQYm6/mWqDt+SCRswKQU3ESwvB
	 +xrzRKVi0hz4xs3gsCRwG3sGZsjz82bBROzhB3eGhVTUSn15JnUURNKXXQW6de0YwJBvG
	 pjfdF6LVzM33Umx9QuMiufXKA7lJozBk4tsz7H6rV014zvarEDQi1o2dag70mffHE91dl
	 GUuTHznCHN67grDciv2sFwKdlUTr2D5+kWaETd5ONwQwN1XgJBy0FVqx9KHsKB1MRhphY
	 JElkqg/7/DirIHcm000ixU8JwbCPibM3WJC1KEr1Vq2AhNXHYYtLIV6LEApBLH9pEoA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=mAdAojWT;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DA32B606A321;
	Wed, 16 Dec 2026 17:16:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=mAdAojWT
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 349EF1F0156A;
	Wed, 16 Dec 2026 17:16:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797441415;
	bh=TAPtJJG84gx89KFspYT1xLNUm5Z66516utPLSp1S+qQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=mAdAojWT7MgW+vRI5sUtChB94778Km52o+KvbL4BzDDkZrJNXnVmJCGvbCpzaemZK
	 Q7Ji34KywIsm0c39T5QrgcKPFMrHEZXYs1uUy3zdAItLxh0bKXkU40UbMm40VFtywm
	 RbAsXpSzIENil23NW3PIY5ZPjfDJ3C9OjE3lXa2M=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Weidong Wang <weidongw@illinois.edu>,
	Hannes Reinecke <hare@kernel.org>,
	"Martin K. Petersen (Oracle)" <mkp@kernel.org>
Subject: [PATCH 6.12 415/747] scsi: libfc: Fix rport kref leak in fc_rport_enter_ready()
Date: Wed, 16 Dec 2026 15:48:05 +0100
Message-ID: <20261216145317.229396356@linuxfoundation.org>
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


