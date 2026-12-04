Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796384310;
	b=NLZV2OWgeEUFtOSUqGOTo37Hjn3wwfJYnMks1nYmH3nDIQL0ShGzblxAGK73uJIBppiw
	 696Eo/n/pj9ZIS8NZPF2GvslqEzAiI036oNQqQh8H0e8UBt+cGcOU7oHvmQPn5prHItiN
	 FPRnr49Y8UGoZ9LlzFF0YIs8qraP26IXGA5RjlR+5EmIUWuyl2KitT19sHdOQOKio4mWe
	 6D6TBsnT3JMvteBDjdWp/BZ36D2lrhwEYeWVxLGtgckIC28GSJ/s5AcZP0zEWr+htGzsA
	 ZMNFM9OJnHa6FKwC89Ty3ejtCSrSeCO6X5PdICRnm/5aWt8W7NGIbLsPKpliSvkT2mg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796384310;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=CjtOViFA2de+37NcrH0dWWsDoW93IxPwKMY6qdqylBw=;
	b=Bav7u5iVDnXBezIcM8F4mQrPj8h3Z3Wq97wSRMDkdaAkzXvnBN+1l8CaNr9kptqQY1qb
	 Ye6BCRT6N73Y/UQ/WPHOvNn25DReicNA2nuZ+n5124z+kslPvbE2GQFgGfNMNJJhKOoIa
	 GPwNyU1xMab9Sacn+UWc+ZYBulm3ccwNMGw31ZTRTnDAO3lGtPbv5tBAz1rS6HZNCRd8d
	 5IiwPacHa/XK0soQw1cY7l3Svs+n90k/342F1PB9Wg/fpTA6pkBhRLIVaZ/nL+S3qjfjo
	 HUxb7qxk4SOhGDff3Y2/IsADEfGFM4+jSWVk13BzgaUO3xP/Gr8U71qRGmUXZUihDQg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=G4bVUpNO;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BC50C606A32C;
	Fri,  4 Dec 2026 11:38:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=G4bVUpNO
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 374601F000CE;
	Fri,  4 Dec 2026 11:38:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796384310;
	bh=CjtOViFA2de+37NcrH0dWWsDoW93IxPwKMY6qdqylBw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=G4bVUpNOz+zuKvxRaLvx15cmRBYxw7gx/aEhRAOaA/TQ5trMQS61HwEyAXkz/Xp9w
	 IaWzh9aXppNxLA7UV0QMlquZ5cXMwnEN4k/Iy2U79e5jkFY1p8L+koB9Ya3iDsmn/C
	 oud7gQ0/eg1PB5rrVW+jOYkRmi6wnrGoWMZ01PFc=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Jia Jia <physicalmtea@gmail.com>,
	Mike Christie <michael.christie@oracle.com>,
	"Michael S. Tsirkin" <mst@redhat.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6 0096/1167] vhost-scsi: preserve event ordering
Date: Fri,  4 Dec 2026 18:52:03 +0900
Message-ID: <20261204100704.599088654@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100702.047403948@linuxfoundation.org>
References: <20261204100702.047403948@linuxfoundation.org>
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
index 29ebb83b52ca8..48c1a2518466e 100644
--- a/drivers/vhost/scsi.c
+++ b/drivers/vhost/scsi.c
@@ -504,7 +504,7 @@ static void vhost_scsi_complete_events(struct vhost_scsi *vs, bool drop)
 	struct llist_node *llnode;
 
 	mutex_lock(&vq->mutex);
-	llnode = llist_del_all(&vs->vs_event_list);
+	llnode = llist_reverse_order(llist_del_all(&vs->vs_event_list));
 	llist_for_each_entry_safe(evt, t, llnode, list) {
 		if (!drop)
 			vhost_scsi_do_evt_work(vs, evt);
-- 
2.53.0



