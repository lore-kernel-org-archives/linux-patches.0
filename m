Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796913674;
	b=o7S9eA396zA6mwgqxXXPnuIJ6maG1j0feup3akFpGr/ZqUwbd/nIVp6wXErMlapmqgYU
	 BUJe1LwaQvr5jgcpX3tlrbsUAb5iYsfrEYrKbWH6VOCeh7H24t1r50IfK/u/Dhped4PRx
	 zLX2J4zVxviV+jUWfjY43W3RKrL+J0ySiD92Jlzrea7TBFkAVYZA4MuI2Wtje5luVcDK/
	 m+4Uk1udnJYBczil6hX7enryeYvFMPOzLnLRWC75EqOZTEPQ4xa97RF+6Nru4+QXO9PqF
	 GBQULzCtPZ5NALNAEzdNb+OuJKVf4wT7mzZvYZU7UsjRFKSkB8FgtFEQGq87qQOg9rg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796913674;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=cumVY+xxBobzrqOnS8KvjVJ+PnpMdVIzlE0kGCyIxcw=;
	b=QGZjYJi7c3PmdkcJMikeiMDWlubogNg+DAl6jIt7qRGFj2NmSYJcKaZUcAeUKrj27Kka
	 jY0EOyTiWQFDLQRC8pVB8x/rm5vqzgLjyYN+f5bNQwFIoNj8gKmVnCi2KVAvALD8DdtF6
	 UdtatP+LKQ/RDrIMIzVXUrraz9+xz32zeu9Lij5N3BUuMvHfH0EBa6bMicNzlhti8kW39
	 RRG2KnkmUmkCrc0kR4FFD7zHtGkfXo0LJ42GHeBph+TKTGZTUvCrgmQzfnzEuG28SmW1D
	 iNcdzDgbdZFxIY2LaabwAqi6sBBnX1QgnhDA1WH+Sg7BPI6PoRSs5u0aG5H7vDdSdag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=a6QjhGmO;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A3727606A31A;
	Thu, 10 Dec 2026 14:41:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=a6QjhGmO
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 061941F00A12;
	Thu, 10 Dec 2026 14:41:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796913674;
	bh=cumVY+xxBobzrqOnS8KvjVJ+PnpMdVIzlE0kGCyIxcw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=a6QjhGmOWi/Lzlq13fe5JkkCpY5O1FQSqJb7IaTEacmSfuEUMA6NojhY4bk8kUiVS
	 O0jJpz6rvaOsx6vnynbVO3v4oLGL1FKnVkuQba3f+4dk2BP77cV2JPq7tVA5FBMGiI
	 qVAFS5huxePBvh/14OMuhaFaH2ydD7P4APhs5QkI=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	stable <stable@kernel.org>,
	Josef Bacik <josef@toxicpanda.com>
Subject: [PATCH 6.18 581/588] usb: host: oxu210hp-hcd: fix oxu_qh_alloc() deadlock
Date: Thu, 10 Dec 2026 14:40:53 +0100
Message-ID: <20261210134046.591585704@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134031.977578958@linuxfoundation.org>
References: <20261210134031.977578958@linuxfoundation.org>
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
 


