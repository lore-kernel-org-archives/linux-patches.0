Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797440825;
	b=SBw/52+UoOMK63hZpd6KCnOmPMCpfo2iS7LVZvGDt89A4W+g6G3eHU80czWCpJrEPAD7
	 UgkoWW+XU/sOhLtXJLltNX1p4QpYN/VyjLZS2ZYbtXIwnDDpqsA7pBWMK8uiKeXRPwRZ5
	 smJfVdgYcjg91aQn2YQBeIIK24UZD2IYKtXJxbqKNJ9TU8rYMFVMJqYiIyf/kfOGb/3LX
	 +EC1BLBSJJw6KZFIXyn4RmKw+4Bx+ZJDk8+5JHZLfuOyR4qysQf2Po5gmi/1PT21UbbUd
	 S7u8SjUcchtZGQBqIaHyTgofDSkx2YcnMh9lVPd9aDSKKJJT4jKREPXL+d9ig1zbgKw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797440825;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=t6S5UZ7n21qSdbftJgw0lvGOqiphPTd2KYp7wE/A9zo=;
	b=TYRqnHfSulQ1yqdLRyu7zW+wBIijiTUY8tDWnszOapzUGbyQmxZr/1ItzWUgodfKdX2u
	 +uBuwAzDzM2CesSk5gQvbfcpSTDPiuvSmir0AWcZod73zfUynmWv9tHjjSWywLeHTpqar
	 yKcBHfDUE73ZaUNm/V18IV5nB9rxLmEyA8oTJgnGn5Xek3TtDq/uqSw5Yf1eHV0dhYR4h
	 O//2cNv5LSC3DQpRwPMaZbBVHq4gEilLZ4cWK7UOtHYZO8aLm4mjRd9Q78s19Et56TldI
	 XjIh+JthBNjkyN3XjzSDxoWMLoB1LUX4RlUumXi62RPSsunGg/BWogYWMkHxAoCX6zA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="X863KA/u";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 03389606A321;
	Wed, 16 Dec 2026 17:07:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=X863KA/u
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 56EF41F00936;
	Wed, 16 Dec 2026 17:07:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797440824;
	bh=t6S5UZ7n21qSdbftJgw0lvGOqiphPTd2KYp7wE/A9zo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=X863KA/uR+ngeT5T/hLIw4GX80ssu7GbiesQkZao6GoyhdxtgYsQVk8MxN/wJ/EDK
	 vxhBHPdlg8x68rQERDtnvsEs1HnNuKDHbjV8xteCHFkrcHMK1ux+V7oowFJXUpnuzt
	 oEh9dHqEamMUQT5alLYjQhlXzu4wgpWJKxXxT+ZU=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Saravanan Vajravel <saravanan.vajravel@broadcom.com>,
	Selvin Xavier <selvin.xavier@broadcom.com>,
	Leon Romanovsky <leon@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12 206/747] RDMA/bnxt_re: Drop RCFW completions for cookies with no outstanding command
Date: Wed, 16 Dec 2026 15:44:36 +0100
Message-ID: <20261216145311.373810414@linuxfoundation.org>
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
index ed999c1fc8fbb..122958af963df 100644
--- a/drivers/infiniband/hw/bnxt_re/qplib_rcfw.c
+++ b/drivers/infiniband/hw/bnxt_re/qplib_rcfw.c
@@ -712,6 +712,14 @@ static int bnxt_qplib_process_qp_event(struct bnxt_qplib_rcfw *rcfw,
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



