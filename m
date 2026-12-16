Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797434997;
	b=VzzxZgekIuL+91ARZM5iVzFPBOPIPoklu0TMHb8VMapuT13OtFDx977QHN9AVasMR6Yz
	 hlXyzVc1pgJaVyPWqARiFBw8u/ZfQ2W8KtyUTONLdrZn86PQnLAd1ricDPzPfhEc847TA
	 SaSeh1ArQ2lQOtIJuRaW22m9MVq/MmWMMfx8+Em8K3c+L+QsudPk6pfrVio6cgN8GEv/c
	 Jp8d3l+t710k00rGhv9mec8Q6BFXvizDIBXqipaJfOaOVXeGsLltY59T295CAEzDyvYQQ
	 JyF9NJ/fPpB3FLc3QEUmJVgyiU7sP1VlP92IpJrJFtY6ReB5Fg+xMPsL8C1qy/LaOfg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797434997;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=+xIOklRX23a2pzjzzCYNUEv/Ntvm6R6XuroXLDU0ZYk=;
	b=B+kROkDwGI8MdMBxO3+5HdhVDpl9XulsIyqtlcV4n2JR7H4aa/ONVcwixMwdvvdOGHxL
	 hDIc/ipwIeCI+RXHpK5PztiPi1pynIV6nq2REkexU7Pxbgjl48R6jumBDoF90pmxmzo1F
	 jgV00In2MDrhF0kjJQeXcXFMoYxjd2yrGqDSRjus3qubtcWieC3rjMSarNV63jvCMsjow
	 /dkQJwpu0mrqRTUb9fWPgEa4dBB/wxtW/DRSah/aQDEqH+kVUTQ1pzI+v5glkrNovJBsR
	 KVIqRKtjjnBAUGqWmtjy/XvGEoZ06wxj6VuSxPJfLooyEMg8B/EwWiXphTVdkRWdVGQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=HMcn43TD;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 965EB606A320;
	Wed, 16 Dec 2026 15:29:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=HMcn43TD
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EAF571F00936;
	Wed, 16 Dec 2026 15:29:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797434997;
	bh=+xIOklRX23a2pzjzzCYNUEv/Ntvm6R6XuroXLDU0ZYk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=HMcn43TD1ycmFgdwkrVhk9LLasT2/jGoagL5dgzxkjmer4TyzvToQ8nKyUYPJ6et6
	 rPXDwJap3JP9q7MMw0gz6NuYmIpLAw186HxSAN30tgOI8DYg0s3doNQhbXv7cT++OB
	 wigHiY3Pd5frtyf2v3RV+djAzMl93/fFiZou8/xU=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Weidong Wang <weidongw@illinois.edu>,
	Hannes Reinecke <hare@kernel.org>,
	"Martin K. Petersen (Oracle)" <mkp@kernel.org>
Subject: [PATCH 7.3 0544/1124] scsi: libfc: Fix rport kref leak in fc_rport_enter_ready()
Date: Wed, 16 Dec 2026 15:44:45 +0100
Message-ID: <20261216145356.144171378@linuxfoundation.org>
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


