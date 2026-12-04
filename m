Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796385697;
	b=mUZpjLrTxJ4f64S8Gn+m5qSndeQYXI3BqlYzjMj6HlxGbhP1ugMFJ1Vt+bO/acvpxwSV
	 tnn64nr3iNMhlRRIt2R5XsQoTml/47DPe8KasoSks45Jp1HCVD55t67tUe8Zd2qbTzYOc
	 Dw8n2Qm2FhaJ76i7SLR3p5iN8R2BpEkwoF+mB/i37oUB3Em8NtOXjcM8x0KaG/XaLHYCU
	 uj5KY7XHgmZNUFrJu5PnKBodFc0cTQiD50J/rJViH2aVLAbchQlyDgft3VRfX8pWE8k+R
	 qWSgAtIkk+hhN8cNzDvWB2njwwc27g0gspMwJu6c5iFbTlBzx69Pmjgm+qZEp2WQaPA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796385697;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=VuRLQBqpjtxp2brmAGy99ztGhg/kwVJ2uGeJ+sCBX3w=;
	b=w3O66or/GBHz2upueonO4KDNQFLk/0vk65Azd8c8Tco03eUrhgcumGPYaYhe3XFuuIlG
	 AGjkSeSQ/NJhM022k7QnAZokIKVyq+njGXIySd+dQhWpZBRKm0BJVDzetMDOsG8G5mbHT
	 VQoU5eKCCyTTwBE8kEup0uMUUwOdwZVODVfkpqHnce/Hef05kgRFEOK+GCoiQ8UR74S0v
	 wZSp8I7J7Ytf5YKG3fFNzOZzsAurAJ4YbwCXwwp5H7ZESCbHr89MvqUbRHbtncNcAbI0j
	 lNaH+XJlY9gv87Jsztvb7vK1fFiVbdsDen6ujwBoWt1UbetwHUUf62N2Jtwv9YnC1UQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=lcxOwmzn;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 009DE606A322;
	Fri,  4 Dec 2026 12:01:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=lcxOwmzn
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6AE4D1F000C2;
	Fri,  4 Dec 2026 12:01:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796385696;
	bh=VuRLQBqpjtxp2brmAGy99ztGhg/kwVJ2uGeJ+sCBX3w=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=lcxOwmzndX97DF+dqULAEzNqCGOTRrSEqi+hy0HQ81r0Km3lnXiWDIRLV9w6WpfFr
	 4NTTHFvQC+5AFAHRU6FfrRqdBGFgXnfGOWkoW0Fu7ayZ67EWlnePuzzmgnBXbOQojt
	 zcGNFTDYqXMucyjuZYKEhakGqV38f/Q2NLcIczGc=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	stable <stable@kernel.org>,
	Thinh Nguyen <Thinh.Nguyen@synopsys.com>
Subject: [PATCH 6.6 0656/1167] usb: dwc3: gadget: Reset endpoint flags on controller start
Date: Fri,  4 Dec 2026 19:01:23 +0900
Message-ID: <20261204100719.142821885@linuxfoundation.org>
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

From: Thinh Nguyen <Thinh.Nguyen@synopsys.com>

commit 7c9bc134e5b3315e0456cda9e8e59c752309ea78 upstream.

The flags of a disabled endpoint may be preserved while its End
Transfer command is pending. If the command never completes, the stale
flags persist across a soft disconnect or an error recovery, and the
endpoint can't be used again.

Reset the flags of all non-control endpoints when starting the
controller.

Fixes: 76bff31c7fba ("usb: dwc3: gadget: Do not clear ep delayed stop flag during ep disable")
Cc: stable <stable@kernel.org>
Signed-off-by: Thinh Nguyen <Thinh.Nguyen@synopsys.com>
Link: https://patch.msgid.link/21cd189962b9d32a4f9df381df4947d35341d5a9.1792542945.git.Thinh.Nguyen@synopsys.com
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/usb/dwc3/gadget.c |   10 ++++++++++
 1 file changed, 10 insertions(+)

--- a/drivers/usb/dwc3/gadget.c
+++ b/drivers/usb/dwc3/gadget.c
@@ -2972,6 +2972,7 @@ static int __dwc3_gadget_start(struct dw
 {
 	struct dwc3_ep		*dep;
 	int			ret = 0;
+	u32			epnum;
 	u32			reg;
 
 	/*
@@ -3029,6 +3030,15 @@ static int __dwc3_gadget_start(struct dw
 		return ret;
 	}
 
+	for (epnum = 2; epnum < dwc->num_eps; epnum++) {
+		dep = dwc->eps[epnum];
+		if (!dep)
+			continue;
+
+		dep->flags &= (DWC3_EP_TXFIFO_RESIZED |
+			       DWC3_EP_RESOURCE_ALLOCATED);
+	}
+
 	dep = dwc->eps[0];
 	dep->flags = 0;
 	ret = __dwc3_gadget_ep_enable(dep, DWC3_DEPCFG_ACTION_INIT);


