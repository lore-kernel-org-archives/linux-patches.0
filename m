Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796387033;
	b=jT4cPHb8+u0bucPAPkfXL2TcGVImfP+en1A+9uEP8iUBSXhPDWpuLGJcyajFLOjq7n0r
	 e9SCOU24iLnvS/SJtOuokXI5AIldMy0k8Wz42gc/W9k4xKzbRlvXZNpmHSeM73rt8YHiZ
	 zv8sKlWDT8oH+pOUS3PBEN5p8yQ10PQvwz2efztc/Lx/OudDAhmqutdTZG0wKlzPJTNIe
	 v9tIi0XYNLgO5mSqYI4b5NvWb7100XWKQYarlau68whaTX0dYHuHTCSZETNWG2B388Mh/
	 67N8kCMEk+AlIvwfi4TX5XAGOhsQ50m/M6CGvYmooaCGaW32OJpcVoMGSGOKmh1E3Sw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796387033;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=evgGTxUYheJfRUmEWFXlRCBYGdFJWLJkvaXpOcRxQ1o=;
	b=SLdONVTJn1wDC5tHUHt/F2IKzJZX+Ki02TUNGvKJVhC1m05U9gnSGrODqegpK4yoh8ES
	 p42PiEOz640xb7J9Gcesux4GOIuoLfZhdkD4i809xbgUs2jXYTplu0/dilODMNaiYosm/
	 +5BueYc4/wzKHzl0axBKGnExPLocOkWRCWFXw02LHvxb6teC7NKes6HoOpLiHiDClabFx
	 uWpavO6YeEcdkdE+okiHq3BTMmwAurFjkQFV3yIJBMHOZIVaHUIXDslrK1ovhGaSkKhwc
	 IRme7WwWJA2xwjqiOEMI2O7yPn+XA23Lr85wb71benhS+fvnUMGhZdAf1kn4ipIQjPw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=0+rWO+B3;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 03134606A322;
	Fri,  4 Dec 2026 12:23:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=0+rWO+B3
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7063B1F000CE;
	Fri,  4 Dec 2026 12:23:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796387032;
	bh=evgGTxUYheJfRUmEWFXlRCBYGdFJWLJkvaXpOcRxQ1o=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=0+rWO+B33YtMol/xXTGTVs93huoWwo57DgHTFg5IYC/ZxxD6C8v5WRFug5+ImTxnI
	 m5SE4rCLC4tId8MGhvwHI7A6UOzQrnaXOTtpP1z5APEP1ZDuy9kLTZsVn6KvmtFKC9
	 xf703Y97ulwBMmihh7/3pQ5S7gATiVA68n1QeDVk=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Jia Jia <physicalmtea@gmail.com>,
	Mike Christie <michael.christie@oracle.com>,
	"Michael S. Tsirkin" <mst@redhat.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1 0068/1059] vhost-scsi: preserve event ordering
Date: Fri,  4 Dec 2026 18:53:19 +0900
Message-ID: <20261204100645.853414070@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100643.980430235@linuxfoundation.org>
References: <20261204100643.980430235@linuxfoundation.org>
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

From: Jia Jia <physicalmtea@gmail.com>

[ Upstream commit a9a428115b7d8aa45e12e41899f90f60551bfa82 ]

vhost_scsi_send_evt() uses llist_add(), so pending events are LIFO.
vhost_scsi_complete_events() walks the detached list directly.
This can deliver a later hotplug or hotunplug event before an earlier
one.

Reverse the detached list before processing it.
This keeps delivery in enqueue order.

Fixes: a6c9af87363c ("tcm_vhost: Add hotplug/hotunplug support")
Signed-off-by: Jia Jia <physicalmtea@gmail.com>
Reviewed-by: Mike Christie <michael.christie@oracle.com>
Signed-off-by: Michael S. Tsirkin <mst@redhat.com>
Message-ID: <20260915094244.7900-2-physicalmtea@gmail.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/vhost/scsi.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/vhost/scsi.c b/drivers/vhost/scsi.c
index ade822a8c1a3d..8d33e694d318e 100644
--- a/drivers/vhost/scsi.c
+++ b/drivers/vhost/scsi.c
@@ -522,7 +522,7 @@ static void vhost_scsi_evt_work(struct vhost_work *work)
 	struct llist_node *llnode;
 
 	mutex_lock(&vq->mutex);
-	llnode = llist_del_all(&vs->vs_event_list);
+	llnode = llist_reverse_order(llist_del_all(&vs->vs_event_list));
 	llist_for_each_entry_safe(evt, t, llnode, list) {
 		vhost_scsi_do_evt_work(vs, evt);
 		vhost_scsi_free_evt(vs, evt);
-- 
2.53.0



