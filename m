Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797442108;
	b=FsfqHwWLg4f6BJ6YFB1ivj8hBLACmcDaok0/uOtxQ9b7S6sUBJmUBTkTxBPxkYyC9H05
	 V6AIv89QrdaJDZiaq8+nAj/+h7Marw67hySKtk2ab+JCKL90gw5iYtdpeGONx89EGIre9
	 xXkeW33orvoKMM0aBVDo+cq89FlzUVdfRTZAz+2z/uFeCHvjjD/1Jwn6a+WRzys6CtKUt
	 QSOivnWp09/KwOZRxxuRgjH2ZDZZgF66y8dWL2YBIahqDHFiq8olYeDmriALnSQ9am8d8
	 PNnZ0+y2m+csVMO+/a8gU1gUynYpK1VE+F2diVUO/vahi97taiv3PBzHkoV5zJ02u6w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797442108;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=FxFsZCv6cqgi2WG3wYCrFijeeknysLBHeG8/cQCRlHg=;
	b=47C4XadmnvY2PAxcJq/2oKjZFsBNnlinmWpfKzMWlHFfKDiGerFJjbz0tXQ9lHvhD+9m
	 zHRqDUUK+Xb/SWZQcHjlkTMvVGshQI4KlQzuw3r3mGRh1geYSxbMgFs3VM/CtqDlclDjO
	 idB7VzD7y6jYvj8pHg1xhipCSfH/uoGlQsbftXwWKiQukRvO3ypRmAkQ2M0mbkkUAT0C8
	 0+pIrN4gPrdM3xtQx/wEsV0nbO+wWYNFAnG0OaYe03Rwp3MMdTDxMVFK24PrDbLvNKE31
	 ib8f6GWObJ3pmFTTdEEOerBdX8nV83tSJ/i9ZDmPaTDcGsIXq+Eh9U0lgZnlol+W6Rg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=mdCKue+N;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E8587606A31D;
	Wed, 16 Dec 2026 17:28:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=mdCKue+N
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4A55B1F00936;
	Wed, 16 Dec 2026 17:28:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797442107;
	bh=FxFsZCv6cqgi2WG3wYCrFijeeknysLBHeG8/cQCRlHg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=mdCKue+NdtIwDEye/PhFVKP6LA4V1s//ptjtO4O+ns1wZ7rcOP2v6LXAgn3vveIur
	 npRHzZAvd/aRFmm2k4BI9SAaWwVM0OlRao/xgrbVefYmw5s4F0YN17XZlCvB2iq7mq
	 m2aZ+InCBCj7OKTXL8dhy6+JxaFvmSSvAqR+njtU=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Ho Jie Feng <hjf3108@gmail.com>,
	Ulf Hansson <ulfh@kernel.org>
Subject: [PATCH 6.12 662/747] memstick: mspro_block: dont hand a finished request back to the host
Date: Wed, 16 Dec 2026 15:52:12 +0100
Message-ID: <20261216145323.268507740@linuxfoundation.org>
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

From: Ho Jie Feng <hjf3108@gmail.com>

commit e9003c64510d41ffd1cd4ae1bae11648571587c1 upstream.

When a block request ends, mspro_block_complete_req() clears
msb->block_req, completes card->mrq_complete and returns 0.
Host drivers take a 0 return from memstick_next_req() to mean that
*mrq holds a new request, so the host issues card->current_mrq again
even though it has already finished.

At the same time, msb->block_req being NULL allows mspro_queue_rq() to
pass the check and queue another request, causing a race condition
that rewrites card->current_mrq while the host is executing it.

Return -EAGAIN instead, as the function already does when there is no
block request.

Fixes: d0be12274dad ("mspro_block: convert to blk-mq")
Cc: stable@vger.kernel.org
Signed-off-by: Ho Jie Feng <hjf3108@gmail.com>
Signed-off-by: Ulf Hansson <ulfh@kernel.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/memstick/core/mspro_block.c |    2 ++
 1 file changed, 2 insertions(+)

--- a/drivers/memstick/core/mspro_block.c
+++ b/drivers/memstick/core/mspro_block.c
@@ -709,6 +709,8 @@ static int mspro_block_complete_req(stru
 			__blk_mq_end_request(msb->block_req,
 						errno_to_blk_status(error));
 			msb->block_req = NULL;
+			if (!error)
+				error = -EAGAIN;
 		}
 	} else {
 		if (!error)


