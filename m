Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797442827;
	b=QnyTjBKOGoZbD8ZlRdyOUyAno5skoO+NaTTsEWV/KpKUUu4cyNHbhGARb49jfQFKYhA6
	 Fo5yN6c3vaLuVoovREB3JSqESQmf9fotoIPeDV3SQkn4z1VYpdn0+YwGafm/g68CN6FQS
	 /tmIohEoKEwBOLXNHHEhobCQ4mmNLU/ad09crppFPuIXNeOk2N3zL+GCmcWt5MLqVkPcV
	 f5k+tG0+5pCunQPmJlL9an6OlipTUg44oDhvQNNHgEMLaNh2lEtmQI1MVh0kjKPo6bufb
	 7v2sFVQs3gqIpcV6LfunQsyXTtQF30nfMbNSNOzKUO3J+Wa4FN6nzfNw2QofBsnmByw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797442827;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=UGtYJISZRRUvAXIVAbj8+SglmzCBsXWmcQ9YVYmJhuc=;
	b=iTHYl5vhqFN7ytlYtXL42crppyBXFAGzN31eolCbcDV0evif6xkyPIVXYpzC/35SgBbg
	 SnvEPmU+Ul4yLxjCdbDQVfCcBY3umdNn025bsFAuBYrr9CKh40XashfxjtOLXLPXBLK5y
	 erdpgRZYa1KMdlhQ0e0MTlsrBCPQMwQVL7DCOIxLx4sujQ7NuXYjtz4XDod0oyGCYCXqW
	 cpdhB2Z4es+rO6spC5TOwV0DPdm6/dVF8lAN39YkCAGwMn4V1WIGj+wWnnHNELG8Y7h1q
	 3/cgcB6ioQ9OWfAryPz0FpQzy8R0WDL3rNb+HTp5FmsJfq+itguLo1iv5S60JjMvbNQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=i8Esj9Iy;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BCDF5606A31D;
	Wed, 16 Dec 2026 17:40:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=i8Esj9Iy
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 113901F01562;
	Wed, 16 Dec 2026 17:40:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797442827;
	bh=UGtYJISZRRUvAXIVAbj8+SglmzCBsXWmcQ9YVYmJhuc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=i8Esj9IyTObA/fbdHDZjtVyaOLctHnHa7rZxaD+bnQ3gfASo1JJstcYcFZLoQuOuI
	 Ep2QaA+D6zineP0+YhyQU0n/w6AYZH1+YOzSOwS/Z/RLtdRE786QLQN3XAppwFeMmJ
	 C3bI/niM7nYVlZUOVacawYUoJO+hYN2mOSjKeCAs=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Saravanan Vajravel <saravanan.vajravel@broadcom.com>,
	Selvin Xavier <selvin.xavier@broadcom.com>,
	Leon Romanovsky <leon@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6 158/631] RDMA/bnxt_re: Drop RCFW completions for cookies with no outstanding command
Date: Wed, 16 Dec 2026 15:45:34 +0100
Message-ID: <20261216145258.338578544@linuxfoundation.org>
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
index 5a07b6ab4b5f9..f2dc814c62c64 100644
--- a/drivers/infiniband/hw/bnxt_re/qplib_rcfw.c
+++ b/drivers/infiniband/hw/bnxt_re/qplib_rcfw.c
@@ -711,6 +711,14 @@ static int bnxt_qplib_process_qp_event(struct bnxt_qplib_rcfw *rcfw,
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



