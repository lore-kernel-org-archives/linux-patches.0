Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797443290;
	b=khS4x7BbNeskV97EB2iGmu4y9dlx0ngfGhxjhs5byf6JIc+fDki89hRGmBVvWW7P0tX6
	 b9OL8Af9Lln+nnxMVjByuII6M9UBkuYEwxkcAyShWtvzbCCj1/oRGR9y8bt353F2RTWT/
	 Wswkn59QC9Nlq6C/gZ3139kbzSUklZ68qXLieqaEwndFKKc+3rhf8AaqInV6D3qki8D3C
	 AmDvPimEkat1XqgfMeItb3ar7Cs1Uvnt1Id8PKs6M/cl+wZlJVUzrJuNb0lzLE2MRyZ1O
	 czlj3lTqTx048ksuQFLLRcdQdB4Deo2rmeli8lQKvq+U6UIkO2ZcOwTF4fhxj5utG2Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797443290;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=YPWsR/XnY0t8dV1cV5KyTrQa7EnG/M+wuO9Ij597w78=;
	b=lW9MBJ3MXX6UCYQFwrob9n4ak41jUgUJZq6ZRBD5Esfrk1kV4ABztmusKCJuCClMXW4b
	 t8IzeQzp17VQdWFICtbms4F/UlMziRz0srnprmTONe2cV67N+05c2TWAG85BmomOtA9Ub
	 f0Wk8TlIRiBy0gO1R8bFC3l2tloUHSs/wWoJb+w/lov1+vbbtlJHKbUlBFpOuHDdVwnrw
	 Vaf4fYtwbSe9m01DcjrJv4QQgfXvrUNL4n4SskYkfEbcSEBSy4+no6/V0AdIcM8iIbLHp
	 AgBkOUd/L2mQ67pgSJVVFPE/HuDcc4bg76gWJpEeGIlmFaW+VSSCEisBsY4Yq6DJZew==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=VrojOGuj;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4ADF7606A31D;
	Wed, 16 Dec 2026 17:48:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=VrojOGuj
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9BE081F00936;
	Wed, 16 Dec 2026 17:48:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797443290;
	bh=YPWsR/XnY0t8dV1cV5KyTrQa7EnG/M+wuO9Ij597w78=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=VrojOGujd2lSvunvHUvOw/zKinM/u++bthOTPYnVyyWy2VuXusvoKf+w56X4FspzD
	 GhWQ5o1ZypooAlvjpGysoi+8uGI4GgnKT1dbbWqIiJUyS4RnYWhWEvH7741XNO4kwh
	 7aevKMGZ+76qw6vfkkvxIiQFrHnOTJbjHC44x2Z4=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Weidong Wang <weidongw@illinois.edu>,
	Hannes Reinecke <hare@kernel.org>,
	"Martin K. Petersen (Oracle)" <mkp@kernel.org>
Subject: [PATCH 6.6 334/631] scsi: libfc: Fix rport kref leak in fc_rport_enter_ready()
Date: Wed, 16 Dec 2026 15:48:30 +0100
Message-ID: <20261216145302.978901758@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145253.832805489@linuxfoundation.org>
References: <20261216145253.832805489@linuxfoundation.org>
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

6.6-stable review patch.  If anyone has any objections, please let me know.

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


