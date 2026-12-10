Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796917583;
	b=U+8cjWEKNlTeEgfKZJRqOlFVB1bNhKzQmS3P6z9J1N2+prYq8weu3FjJpUSdmFjeek2b
	 6yyipWsrt/hem/Tfchlko3eidTuER8pCZmfqBMeOXYPSSY7ZjDRHBIDxk8m7y0Wo7F1Rd
	 c8xAVUmVgGMUq2UJxDsaOYxXDPs4Hd3uoBBiNWwHYTxuq6h1RzzI3Z30EkNSwkkMayAhU
	 LGwzAZpHIz0d5UxXf/bJJAjeXLSXOeqYSmj2oGxX7pAtt9I7Sj1GDTtz3WBP9Acc00nSy
	 TG4SYzEPFi6DmMg/YYmqMKSXckh7/mIVHd5SjjLaxXSQ1qVdNG1fQ1AMYY38jg9dHVA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796917583;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Eiun3gW2nnvTmV8j7CdID5TWssc6QAzglDHGV2ThIE8=;
	b=mDrkTAJ7l2sGRDzmZCMfRiXgqTGcbl342jYjDPFv/Xf3zHX2qjZoWsAYVjb7CL8r4bc8
	 X4y5IoNebX+CmfqyEiYs3ppFISdueij8r9qSZW3eMvUaDi/j8dwBvjPSlnYLJTNPEP1di
	 JHTO2ngEhd/o6JtKUM71NHHSt4tm1aDJ6KHHjbSlWLFbOucO0DiVMLiiEOokXkxf/tJ1G
	 it4GVBKbPdqee6Sr6b2klNqz3WOYefZGZrq66eKu4JJ3HZ00p/eE8ueZzDNeRadsz2q5g
	 g7rrVrIJatvAzNXEI1bLWZZUxDmPW4gy/4eR2UnQd7CDakvlMiS1Ya5IA0NVTNt+wmw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=zonICT0F;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7860B606A31D;
	Thu, 10 Dec 2026 15:46:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=zonICT0F
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CF0341F0092B;
	Thu, 10 Dec 2026 15:46:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796917583;
	bh=Eiun3gW2nnvTmV8j7CdID5TWssc6QAzglDHGV2ThIE8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=zonICT0Fbyg9fz6ecRipvHEcg3BvG/MAFizaaYbmOkqPmUDr6U5qI7IDfMpr1Z1MD
	 lSpgl9acFvs8rMj7B/r9AY+ErHFzqMYK2kzxyQaZ7iF7R2sGgFRnQ/lQt4L6oMlHiY
	 vHj8v2scCl1XfjHM+XZ36yEm2ofp1izNbhq+jzjc=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Xu Rao <raoxu@uniontech.com>,
	Niklas Neronin <niklas.neronin@linux.intel.com>,
	Mathias Nyman <mathias.nyman@linux.intel.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1 282/443] usb: xhci: disable the correct slot on alloc_dev failure
Date: Thu, 10 Dec 2026 14:38:05 +0100
Message-ID: <20261210134027.609549191@linuxfoundation.org>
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

From: Xu Rao <raoxu@uniontech.com>

[ Upstream commit 2f2fe3201029ffc215b46ac40a0a9587715bc43a ]

xhci_alloc_dev() stores the Slot ID returned by the Enable Slot command
in the local slot_id variable.  udev->slot_id is updated only after
xhci_alloc_virt_device() succeeds.

If endpoint resource reservation or virtual device allocation fails
before that update, the error path passes udev->slot_id to
xhci_disable_and_free_slot().  During initial enumeration this is slot 0.
When reallocating a device whose virtual device is missing or belongs to
another usb_device, udev->slot_id may contain a stale Slot ID.
The newly enabled slot can therefore remain active, or the wrong slot can
be disabled.

Pass slot_id, which identifies the slot enabled by this invocation.
xhci_disable_and_free_slot() already handles a missing xhci->devs entry.

Fixes: 3ffbba9511b4 ("USB: xhci: Allocate and address USB devices")
Cc: stable@vger.kernel.org
Signed-off-by: Xu Rao <raoxu@uniontech.com>
Reviewed-by: Niklas Neronin <niklas.neronin@linux.intel.com>
Signed-off-by: Mathias Nyman <mathias.nyman@linux.intel.com>
Link: https://patch.msgid.link/20261105175106.241182-3-mathias.nyman@linux.intel.com
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
[ sashal: Replaced udev->slot_id with slot_id in the open-coded xhci_disable_slot() and xhci_free_virt_device() error-path calls, since the xhci_disable_and_free_slot() helper doesn't exist here. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/usb/host/xhci.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/usb/host/xhci.c b/drivers/usb/host/xhci.c
index 6cfc8205d10db..7e137f671e056 100644
--- a/drivers/usb/host/xhci.c
+++ b/drivers/usb/host/xhci.c
@@ -4210,8 +4210,8 @@ int xhci_alloc_dev(struct usb_hcd *hcd, struct usb_device *udev)
 	return 1;
 
 disable_slot:
-	xhci_disable_slot(xhci, udev->slot_id);
-	xhci_free_virt_device(xhci, udev->slot_id);
+	xhci_disable_slot(xhci, slot_id);
+	xhci_free_virt_device(xhci, slot_id);
 
 	return 0;
 }
-- 
2.53.0



