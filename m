Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796916784;
	b=INr6Co66D2GJioME5IpjkjTLfdRBAym9dKqbHFoP8pbRarX/2ZpfqnEMZo7sIXlQCqkA
	 XIYb/TJorTAYufAhMbNixErYwtzt9CRFbnjWAU3WG8+vBy/GVLAChWUWVpYipyVx9JPvh
	 XJgUf9bGZ+zNE6Qxtgfs4kq0ttDCzcBt/v9bX4LCM2aKLNjTBfTh8sib19nluzpvzAbb+
	 jFjX7GHjlr9PRw4R4GxUDDe0fGIAfhhWTc9Mjz5soz3mTKFTIElXq96aQYuDxLt7RP4AP
	 LniblyRb0vr0CPv+4A5ZQDwSeKRu4I5vTKm1pJF2rjZ6CtI8qEeN0FCRy5Len7KtCLg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796916784;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Wrj96z4KxB6UNJvxvsVBIciuT0hppVQy5G0tdH2MKCw=;
	b=gkqCNGK44IwU/cyxvE+mk9NfasRp8V+o1ObIK3L8t+MAqWcutgBYrD9Qs1X/yL4MVWXE
	 VHfEvAztFfa/2UYSRdMknZpFW/ETvgHSaeuF2q26uYKm3r4tBJFmII6H00CdyCgrExkNw
	 5J/AwPNNVAIEaQ8ZjA4yrrgrqny4g0mOwJCkGMqQshK7PcXJeCZPP8s5F7C+6F7CmFvvA
	 B9iAa7eO0jaRaEdM9Yz6mHL1XVdszI0FDgiM4qxEuUCVb7+2d9StgTpAB1XPlHhU0Xow7
	 YQOKzGnxVDJzQdXlYthzzcw5p64qOCh60rEYITiR40clag82OUjZiGDM8kDk3XDEgJg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=yTKG5wcO;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D3880606A31D;
	Thu, 10 Dec 2026 15:33:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=yTKG5wcO
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2F8651F00936;
	Thu, 10 Dec 2026 15:33:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796916784;
	bh=Wrj96z4KxB6UNJvxvsVBIciuT0hppVQy5G0tdH2MKCw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=yTKG5wcO/vDl46Yu8T1D5JtAbZziNjUPwGaYu8ABj5NuchEzccRp6gNZgy8N5gqt2
	 bN8v+EAKJ9JuAWDZcNPZX6IKpT3qZvpA21fFBNLbCHhePe4XFAFU2SdJy4QGUFhGh5
	 8Nxf6eDU2TN7gUaQxrvVnafwVkgzTJKnkxSp1FO8=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	stable <stable@kernel.org>,
	Josef Bacik <josef@toxicpanda.com>
Subject: [PATCH 6.6 498/502] usb: host: oxu210hp-hcd: fix oxu_qh_alloc() deadlock
Date: Thu, 10 Dec 2026 14:40:46 +0100
Message-ID: <20261210134036.320460509@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134023.102649807@linuxfoundation.org>
References: <20261210134023.102649807@linuxfoundation.org>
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
@@ -1058,6 +1058,14 @@ static struct ehci_qh *oxu_qh_alloc(stru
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
 
@@ -1073,21 +1081,16 @@ static struct ehci_qh *oxu_qh_alloc(stru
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
 


