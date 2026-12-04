Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796385694;
	b=QBU3EiNh8Qq1lBuLwvCMUNvRrNbrLhrBxCGXME1nd+Yn4IPEh1/37T8tdqDJ0vZt/uDZ
	 mbl0UfGoko8Sq41sk2B/zF5G5oraJnC4YdNBjBvIZRiJ/c+v5tP91Od5qrWIhZCnDI/dU
	 anUqObhdS4CT95EXkzBoL/I1XsePIx7F74rsCT7CDDn6OSef4Ccu22Ew+r3VgU1HIQ5Bm
	 zp/qL3Pfc4SKLk+I8XpW+A38MkPckc/ZrTbC7zJYLwox0h3Fo5E5R1elk4J/zQSDCH95N
	 HlSoHHKnaQOqWDx03OSWVUleSYRwOnQtqzQshJo3CR14+er77XYVBJMxy5xSwsbi/Mg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796385694;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Dm6IAqQsJplYJR8rGBzHI9cqdb+Tb0LuTI+u6/HJieM=;
	b=bEIXDUtPO0XgfOmV7cdPtNIlglF2lvlA+xFVVw+j32YfogipPcbKdQeSW7eKSXi8zDtU
	 02eJ6dLXJdL9KoNCVjZ/3s451tfRzvKhPeraNX6/CVdbn7w74k8WzcWJAHcK7+ARiwBui
	 VIiUiexsW3MUKfs8wpd1FupeFxgmQ43Ch8ven70vNpvXzqjFvE3ecTFLV5/EwnB3b12vY
	 zfkY4cSymgY4Ifarb0x0Awwf0oHjSLt1bppQwcvhsZ2DrqpSWkewjOaR5i8MIMyE4JpDq
	 MNTB9+BplC46nrLYPaGNs8w4Ui2IzJrbc/n7Ced5GNr8NW0XGll47tUnfRSPQP5aeRA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=TQO3uEcN;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A16AC606A338;
	Fri,  4 Dec 2026 12:01:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=TQO3uEcN
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1A57C1F00933;
	Fri,  4 Dec 2026 12:01:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796385694;
	bh=Dm6IAqQsJplYJR8rGBzHI9cqdb+Tb0LuTI+u6/HJieM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=TQO3uEcN41zXElf24wmJfzCU91tI1/X7xMFTV0a5VR1CkBW6NjQHIVk+l326rbRVp
	 ZjL81FPnZan1zFmFx40xhbXvB7OQ7NgAjgtwb7vB+w1TqTanW26Dkbgv9uJhhcHMv1
	 ROKjhEveK7FRlFKKZzcy2l2vQuAaRo7xSHlAaHqA=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	stable <stable@kernel.org>,
	Thinh Nguyen <Thinh.Nguyen@synopsys.com>
Subject: [PATCH 6.6 0655/1167] usb: dwc3: gadget: Reject requests to a disabled endpoint
Date: Fri,  4 Dec 2026 19:01:22 +0900
Message-ID: <20261204100719.115773655@linuxfoundation.org>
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

commit 5eb11b1647b0534b3a61a21473d77ebf4ffbed7c upstream.

__dwc3_gadget_ep_disable() releases the lock while giving back requests,
and DWC3_EP_ENABLED is only cleared afterward. A function driver can
queue a new request in this window, and the driver would start a
transfer on an endpoint that is already disabled in hardware.

Clear DWC3_EP_ENABLED before giving back the requests, and reject
requests queued to an endpoint that is not enabled.

Fixes: 72246da40f37 ("usb: Introduce DesignWare USB3 DRD Driver")
Cc: stable <stable@kernel.org>
Signed-off-by: Thinh Nguyen <Thinh.Nguyen@synopsys.com>
Link: https://patch.msgid.link/4ceab6aa5d6af0e4780f9d3a964fd5d8168a0a02.1792542945.git.Thinh.Nguyen@synopsys.com
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/usb/dwc3/gadget.c |    5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

--- a/drivers/usb/dwc3/gadget.c
+++ b/drivers/usb/dwc3/gadget.c
@@ -1076,6 +1076,8 @@ static int __dwc3_gadget_ep_disable(stru
 	reg &= ~DWC3_DALEPENA_EP(dep->number);
 	dwc3_writel(dwc->regs, DWC3_DALEPENA, reg);
 
+	dep->flags &= ~DWC3_EP_ENABLED;
+
 	dwc3_remove_requests(dwc, dep, -ESHUTDOWN);
 
 	dep->stream_capable = false;
@@ -1989,7 +1991,8 @@ static int __dwc3_gadget_ep_queue(struct
 {
 	struct dwc3		*dwc = dep->dwc;
 
-	if (!dep->endpoint.desc || !dwc->pullups_connected || !dwc->connected) {
+	if (!(dep->flags & DWC3_EP_ENABLED) || !dep->endpoint.desc ||
+	    !dwc->pullups_connected || !dwc->connected) {
 		dev_dbg(dwc->dev, "%s: can't queue to disabled endpoint\n",
 				dep->name);
 		return -ESHUTDOWN;


