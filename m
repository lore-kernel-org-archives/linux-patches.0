Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796915333;
	b=179dPW0jjFD2gan5n4UgZeo5tXY99hvuNVkj4jQHSMPjWel74N9EUtNyrv6wr7RR0Krn
	 yiq+i//sM2FteeJKKj4HHzWErp335kBRyz17m9R2YcnOyJDtZKmI6QY4Fe1bK9hpu3uNb
	 kgrlYjvtb56m4YTQjq4JIlhaxiaFJ3B/R6BX8fX/5TbRWMIbXgPuXA4Dd0iMx4jB7ijgH
	 rZmDxIeP/NlyoIHSwXgO/J6oZl18W/GJkghtP49q/v2R2hSOEw90YPvj0Z+TYDs//OxIp
	 3oCkGcxqIcbulj8MIwGQa0Gu/so7Ds72sIX+Ks/ECVgiWLx1TQV6k756TR1oxBlHxFA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796915333;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=WPfD0eZPUDZ3bFQrzppMMexRZIVhfZGMFoVw49R9ztM=;
	b=O0QiLkhK7tZI+u4wrS1Z4yh0XSl4owhENv1t1rBlwzINlmbzH3Ed21IsdsUtmIR2h1Z3
	 D3BqgVa+FZWjPlUW954fVzPQ8A5g7cCSzfOSxgtDa/uuVvifaUp8KOvDHgygxQ7d1Vl6i
	 9MRAbddb1dBVX2IXT3mOlC4WATVuU61wD/Y4y2OCPzWzzMGXxttFGGVf+ssJn9LQB5YM+
	 MKSH/WLdWzC1FseugZUMp0xJcFebJJ0T1dfgqTXHcXDCjC2W9d+cNnonyoXaFWDj2huCK
	 WHzLy4FCfWejmN7A017HXtbkdHBxna5VMWYJ/c1l64t6Pa29xmoDSiAuhNqxpIGmq9A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=PYr4Fw48;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A656B606A31A;
	Thu, 10 Dec 2026 15:08:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=PYr4Fw48
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F1BD41F0092B;
	Thu, 10 Dec 2026 15:08:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796915333;
	bh=WPfD0eZPUDZ3bFQrzppMMexRZIVhfZGMFoVw49R9ztM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=PYr4Fw48JXpI6lwE0XaZuhpX++IhwAY5vdDmogZ4srtc02+CnpH/32HF5GZAI4iTH
	 teN3EKUK3KS5H1iE+VIYdNd43HoU5tf3+CnQasGWXxDPGdLQK+ZqzV7aPtjtsUkGh3
	 pLAdBSLFIfO3/PkkQ7ZFvVGyEkxKqkMrWa1PI7Wk=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	stable <stable@kernel.org>,
	Josef Bacik <josef@toxicpanda.com>
Subject: [PATCH 6.12 585/592] usb: host: oxu210hp-hcd: fix oxu_qh_alloc() deadlock
Date: Thu, 10 Dec 2026 14:40:56 +0100
Message-ID: <20261210134046.968859925@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134032.263532301@linuxfoundation.org>
References: <20261210134032.263532301@linuxfoundation.org>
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

From: Josef Bacik <josef@toxicpanda.com>

commit 97002d33afe7c66aea1c76c783fbb2e8712a9564 upstream.

oxu_qh_alloc() calls ehci_qtd_alloc() with mem_lock held, and that
function takes the same spinlock.

Allocate the dummy qtd before taking the lock, and give it back, without
the lock, if there is no free queue head.

Fixes: b92a78e582b1 ("usb host: Oxford OXU210HP HCD driver.")
Cc: stable <stable@kernel.org>
Signed-off-by: Josef Bacik <josef@toxicpanda.com>
Link: https://patch.msgid.link/20261027-llm-usb-v1-4-b9751ddb9c7c@linuxfoundation.org
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/usb/host/oxu210hp-hcd.c |   23 +++++++++++++----------
 1 file changed, 13 insertions(+), 10 deletions(-)

--- a/drivers/usb/host/oxu210hp-hcd.c
+++ b/drivers/usb/host/oxu210hp-hcd.c
@@ -1033,6 +1033,14 @@ static struct ehci_qh *oxu_qh_alloc(stru
 {
 	int i;
 	struct ehci_qh *qh = NULL;
+	struct ehci_qtd *dummy;
+
+	/* dummy td enables safe urb queuing; this takes mem_lock */
+	dummy = ehci_qtd_alloc(oxu);
+	if (!dummy) {
+		oxu_dbg(oxu, "no dummy td\n");
+		return NULL;
+	}
 
 	spin_lock(&oxu->mem_lock);
 
@@ -1048,21 +1056,16 @@ static struct ehci_qh *oxu_qh_alloc(stru
 		qh->oxu = oxu;
 		qh->qh_dma = virt_to_phys(qh);
 		INIT_LIST_HEAD(&qh->qtd_list);
-
-		/* dummy td enables safe urb queuing */
-		qh->dummy = ehci_qtd_alloc(oxu);
-		if (qh->dummy == NULL) {
-			oxu_dbg(oxu, "no dummy td\n");
-			oxu->qh_used[i] = 0;
-			qh = NULL;
-			goto unlock;
-		}
+		qh->dummy = dummy;
 
 		oxu->qh_used[i] = 1;
 	}
-unlock:
+
 	spin_unlock(&oxu->mem_lock);
 
+	if (!qh)
+		oxu_qtd_free(oxu, dummy);
+
 	return qh;
 }
 


