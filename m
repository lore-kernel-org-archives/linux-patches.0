Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797438116;
	b=ZTgpseM6sAV4mFCtCF1AGiDWhE0yd4Kh4jnZsiKPnIyjjIkXLydlBUw++KZ7O4PQzp+l
	 A/hPGnnQAtfcbfr/kHkscobI3lyJmygDJcfr/rsYfseVhbCbp0QDQey4BkUUwIL3dDsWA
	 tv1SgbeY+7v0z7vxALlZ4Yjg4KFu/eumBtX0ayvfJZ+o9NmQUNyAjSYY5XibWa+Piaal4
	 8dhSZR+FjJyHJcHPFEfz1q5YUR639LKfx6p7pK0CFPIF79v2hAW4R0uXGTF9clDAoYzvw
	 THCtQmeSXgxmysBFzwPih/b3GI72LA06wWqqMeytaadkognN4lamJLZdhKpnLkZLxfw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797438116;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=biAvv4237d7rHRymbmqSXDWtFOeIhRd4XpUo3tTDark=;
	b=05WbEEmQ4m4uEXyDj5GMu45jlRPvr/Yi95fXdqWtQSBik3AClx+qvrzrBX9LWHnbdOjI
	 9Vb1R12kYO3Ojv8xdFMGdyJsjp9dGpv+VUa9qSmW+TRz4h1fuv3yLL3eCTgZwNcy1qpBb
	 T/IfyltW3SzVcliBgaIwodQyAU9MiPXg6pxtJfWDfN05iKSYVDqrxK6mTr5IraidZwdUq
	 47znA+DzDNoLBzQ32EtgU3nxpZYUWFZ0MsNP751q3V500HB8zfA2yZDipz0nhndGkEVx+
	 7mLSgSHmK/1TOhtLm6W8z/0RHoiMCBRKoAwm5Bj7tMOjCl9EujwtqHUzIRYkHTjudJQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=f+YUj8lh;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D1A1B606A31D;
	Wed, 16 Dec 2026 16:21:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=f+YUj8lh
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 312471F00936;
	Wed, 16 Dec 2026 16:21:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797438116;
	bh=biAvv4237d7rHRymbmqSXDWtFOeIhRd4XpUo3tTDark=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=f+YUj8lhr/fmrY10WZoD8rUkhqruzQBZRYpdZj+JGenh4HXLunWSvrhb2R9YMy0DC
	 TqeZLWgCU9Zg0yT+tQA4V41mZyoVxKz3LTx1Oc3tIbYVcXqs7O2o+DQs6qZ9yX0HlV
	 12uqgrYIIOqaEI/bxfbH/v7Y+1vyKDG+ehcg4LwQ=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Saravanan Vajravel <saravanan.vajravel@broadcom.com>,
	Selvin Xavier <selvin.xavier@broadcom.com>,
	Leon Romanovsky <leon@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 190/986] RDMA/bnxt_re: Drop RCFW completions for cookies with no outstanding command
Date: Wed, 16 Dec 2026 15:40:49 +0100
Message-ID: <20261216145334.051780806@linuxfoundation.org>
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

From: Saravanan Vajravel <saravanan.vajravel@broadcom.com>

[ Upstream commit fbe33b99673d25cdddb6a019b0b237a3bc39054e ]

A duplicate CREQ completion for an idle cookie slot is processed as a
command response. It can decrement timeout_send a second time and, for
CREATE_AH, send a spurious DESTROY_AH. Log and drop such completions.

Fixes: 691eb7c6110f ("RDMA/bnxt_re: handle command completions after driver detect a timedout")
Signed-off-by: Saravanan Vajravel <saravanan.vajravel@broadcom.com>
Signed-off-by: Selvin Xavier <selvin.xavier@broadcom.com>
Link: https://patch.msgid.link/20261028113404.33289-5-selvin.xavier@broadcom.com
Signed-off-by: Leon Romanovsky <leon@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/infiniband/hw/bnxt_re/qplib_rcfw.c | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/drivers/infiniband/hw/bnxt_re/qplib_rcfw.c b/drivers/infiniband/hw/bnxt_re/qplib_rcfw.c
index be96272386ccf..4f1d6283eeffe 100644
--- a/drivers/infiniband/hw/bnxt_re/qplib_rcfw.c
+++ b/drivers/infiniband/hw/bnxt_re/qplib_rcfw.c
@@ -718,6 +718,14 @@ static int bnxt_qplib_process_qp_event(struct bnxt_qplib_rcfw *rcfw,
 			return rc;
 		}
 
+		if (!crsqe->is_in_used) {
+			dev_warn_ratelimited(&pdev->dev,
+					     "event %#x for cookie %#x with no outstanding command\n",
+					     qp_event->event, cookie);
+			spin_unlock(&hwq->lock);
+			return rc;
+		}
+
 		if (crsqe->is_internal_cmd && !qp_event->status)
 			atomic_dec(&rcfw->timeout_send);
 
-- 
2.53.0



