Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796911532;
	b=olTLr+L15pUNOuexEYaW1mrI3G1MUrspnnKNhjGeQy7E/r59HimnDA7LYNpVyuH1t5Dl
	 M1zGswT+vaBEXm61gn5N/17HwIVy5eCxi1wUHVsUvSL1S2gsjYxzRa/OtzxUYD0HDlSZj
	 YLKhQpEclwIlI9C1aqmZtc+Oikt5pDIaUUxkPeECFOxE8QkqLtfIoMPF2OJA1O67qKiVZ
	 Dndqj8Cv7iPbvznGAQrLDD75nMzbsE/3h6yJ5ifuebP3SB+E2xaIDRm7RiKxwC5G0kl3A
	 a0hyT4tJUwYjBBgrzR7HJ9Nk9TwV6XEqBwNAW6fDmyfoIbmZYWNlAlDiNeepshgz/ew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796911532;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=tz1rA66fPqWVCg3cy2Wv7gVZtXLoWqnz5oAc2zubE7I=;
	b=AIYXiMsRfKOvjyytgwbmoi/K3xm1z7IQcPfT2cn5a2csYdcqLc1xJ+oiW4a8QVXu/Ey/
	 HLwSL1hOpmg7RAPGeL0xFMEYHwxasr2fp/oM/A4g0tcLA/N4V7a7bEjounbYi6Aj9qWc7
	 PM6ZtF2sX3rm+kizQ5JhExh7dd5ASyELm5NRRU204X4fnuCAAA1fuqitM243c5wydOqVM
	 up0gfSsdErZ9PsiNeXN+GABQ56sLAcaNWFImXQbfH4foFBe93JzCcaeFrUOgdobYabvfR
	 BX302+/5TG3/tgpZMkJBsV7QbG4G4m3FQHnMNujTHKgkvZvIcgRPmEx7/ASFkpFaL5w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=0jScTBDS;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8281E606A69E;
	Thu, 10 Dec 2026 14:05:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=0jScTBDS
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D8C651F00A1A;
	Thu, 10 Dec 2026 14:05:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796911532;
	bh=tz1rA66fPqWVCg3cy2Wv7gVZtXLoWqnz5oAc2zubE7I=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=0jScTBDSZC/tPg1MCleCNL6ariSA2RXCG8oErxwMqwQtEWiUTgWe8gOYeQSZ6dnDA
	 ZLoiBqtMXUI9SZbyo5ez0mu0NbP4j6v+fxjRiSY+UCximdzTh5eUsMTGozYqWtBuOO
	 Vo1lqTBqQ1Pv7OBpshy2rfKAM6+EV2CKHikHBTIE=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	stable <stable@kernel.org>,
	Josef Bacik <josef@toxicpanda.com>
Subject: [PATCH 7.3 500/509] usb: host: oxu210hp-hcd: fix oxu_qh_alloc() deadlock
Date: Thu, 10 Dec 2026 14:40:47 +0100
Message-ID: <20261210134036.609701371@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134023.226654407@linuxfoundation.org>
References: <20261210134023.226654407@linuxfoundation.org>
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
@@ -1034,6 +1034,14 @@ static struct ehci_qh *oxu_qh_alloc(stru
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
 
@@ -1049,21 +1057,16 @@ static struct ehci_qh *oxu_qh_alloc(stru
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
 


