Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796918048;
	b=FFXMYWn74Hzz517kUe9QvxdaIZ0Y9oJEnhizna62DVSXiRVm8xYfD8ONEqRwsBMlgptA
	 jr5krn3Q0iMyxJd430RcfpUL8JvMcVyOk7vG3mvzBgjxHxfXMH9SAVCLkWM2qva5cIPkw
	 iLJoULXduQ95uyi9U+Cc3T9cAaU+58+9+r/dU9becRM2f9iN66TxOI6T+MduYj0+PkumJ
	 NRmzau/yD2vxaTD5IoW+o9CibVTI2+t2WyDBemES0u9Gq9BKu7hONTldLoalMY1/d9JYS
	 kFQ/jM+9AwTTq9pYHqbKHenXL4kgD8DV2FTiN3a3+qT368ixLyT2R0dMhOmt0FW3ECA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796918048;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=pOmgZKZEe01rTSq47Psez/9lZX/H/5RWJ0dof2mcv2c=;
	b=TG7TQJAAPhxTnkGt84CkJICy2c8r98QiwFYQcTGIJTa99e/cBbOz80tj9EWQ+ZwIDDG7
	 DGuTnsEuezUS136DyJwlcPq0SINewcReTLCWc4wa6B1O+xPJjc9h37lFXFxX3wLXaVVpU
	 aXZdvFqGlDDKSJZDLB7S2gsemmBMkOprlfnm/RSUC2TpifjrZKqb2Hl+sBuZ11yMyVZxm
	 2V3DepFKsllUEha49PE85xKazKJ7v4XfAH7ZVk8vQK3WlaVRMp+e3EtzsD/XQ7XMHjiXh
	 3ThbIIfy3+WldZYj963gzenuIUmAwqgWwpdseCA0RdFAWRvpt2xR8NrrcFZzcQ8hpFw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="j/RR7Fu8";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F2CD5606A325;
	Thu, 10 Dec 2026 15:54:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=j/RR7Fu8
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4DA871F0092B;
	Thu, 10 Dec 2026 15:54:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796918047;
	bh=pOmgZKZEe01rTSq47Psez/9lZX/H/5RWJ0dof2mcv2c=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=j/RR7Fu8PLn+JCZIo6GVi3/VI4H0c8iQqYEVqLPW0dYUqZ8/qcp+oV258YwfuVKZI
	 F+BoSyeaUNvGDIaA/xXZoDIgUwzpBYn/Lh/+OLzw0pJyQBsINF0jxfBm6W7OPYwXPZ
	 M1oUFcLN2Es7qhMaIM76CU4s/UgSGW4eZNVddV/U=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	stable <stable@kernel.org>,
	Josef Bacik <josef@toxicpanda.com>
Subject: [PATCH 6.1 439/443] usb: host: oxu210hp-hcd: fix oxu_qh_alloc() deadlock
Date: Thu, 10 Dec 2026 14:40:42 +0100
Message-ID: <20261210134031.743821344@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134019.829754986@linuxfoundation.org>
References: <20261210134019.829754986@linuxfoundation.org>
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
 


