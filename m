Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796388418;
	b=aXcs/ZV+3z/s3aqQkuLOKhbHPD0aOzVv8tExAxbaq2IILsNwG2fkRHH5zswajM4hWD7q
	 sb2UietpvWjEGsF5b/9VZQIi7UI4hfWSGU/uNZCFrpdxNxox78CHMF7xSr9Txb6Sft610
	 8Cqx/8Uaquf9lxkss4tSVNRvh1X33hZRFNM0+TLh1Bt0B5inwIFL/1gj9GFZ40xV7MpD5
	 lW62ns873VRuIFg0JrUrCbWHqE/gWs4WTP+K0tMLtzp71+BPRDYKi6OgaZRCx1j35j3Ea
	 r0nrpWevgSeLnmsYxs6yecUweF/tkRkyQ5BcrtEtQy/bH1rHFMEROVQ90Wf+zA88//A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796388418;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=uRjI6v2MmwaCLMHXaNlk6E52skDSQ/uKauNzqyKGcNg=;
	b=JYf4cPwGIYb3ZKXQxu5osiJ8nMrGj4hzpgmOGNrbvrS1Xk2zDlU0UYHwn4fXc6Oedpu5
	 jz/++fx4as+s8H6d+JKr2aYRy2AYzYaOHSAkrYs3yjS6QKrpInKkcv5CTuEbzD/GgV7J1
	 1kcQ/aTBxdv5S0OKE1vnNfQRjK14i/vB9rpyLZ9WYpo9T3kjs6BCRMeOqMpEGX11Nh7Jf
	 rG7GFWzLQXx+d71rQY3YJfdK8Z99mq9a2ZjUpHZRkWyNdZunxFZVkE2XGsRPUmRE+tQTQ
	 N9nfWSoy4MO1WM6z3knZvEpn4ajqLQYkL8qX9MK5lmjaTV+9AYaT3rp98EshG8tUbSg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=cgUkucO2;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 02105606A322;
	Fri,  4 Dec 2026 12:46:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=cgUkucO2
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6FE8B1F000CE;
	Fri,  4 Dec 2026 12:46:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796388417;
	bh=uRjI6v2MmwaCLMHXaNlk6E52skDSQ/uKauNzqyKGcNg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=cgUkucO2Sw0nDmR2Sx38BrexhjaqoXYWSWQY+ECc/p2PHdOADNrem4B3C5VMljT8k
	 RviN3HIT+t1F27bqtwVGjvLwu9nHG7XGSPnMfoz/y6ErdTT+2fmfUpTwNotNcLrcf8
	 HU6HySt6o4/8oAHWVB7Z/qkqWHb0cJzXSZ0LC1ng=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	stable <stable@kernel.org>,
	Thinh Nguyen <Thinh.Nguyen@synopsys.com>
Subject: [PATCH 6.1 0605/1059] usb: dwc3: gadget: Reset endpoint flags on controller start
Date: Fri,  4 Dec 2026 19:02:16 +0900
Message-ID: <20261204100659.792079689@linuxfoundation.org>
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
@@ -2824,6 +2824,7 @@ static int __dwc3_gadget_start(struct dw
 {
 	struct dwc3_ep		*dep;
 	int			ret = 0;
+	u32			epnum;
 	u32			reg;
 
 	/*
@@ -2881,6 +2882,15 @@ static int __dwc3_gadget_start(struct dw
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


