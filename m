Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796385692;
	b=dTiCCWN/LuGrLXnh8I++Dfp4kh5UaGfJSzsUbbRy+rO1fFlzR7yM4GyN83dGVNn9ACrO
	 xpF+xUtZGdNGacPMPnWw0aWu68d3IwWdXVo1FcTKzDMavRAwJ5GBDFo9b6tS9gM5/mug8
	 acXrauWhUBrszgjC0TtxXNeH4lJeB7JFpy12+OXOgKknNef+60Ea3R0VZrHpQt4QcY+gE
	 NWwEiFweaukb+uf24QIEw4j7aUWd23jjYOjTWI3Fglm8HBz4K3Xsl+gfv/EsLUD+4cx6k
	 cq2OBIgq+mftbqVwZQ6gm17yrUIgyH5m9/mGh7/p7Rgth23HUWniweo+yZgernP1Iog==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796385692;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=YG33Sr9Z+etWK0/ILYZ2FSHo8rBLnVydzu3T7VvYCpE=;
	b=1FLtq7EctB+adSNCoc+d9R9i8XVQWPK+ZcX7ovpXMajykIgvu4fR+snym5DvdE3rqqGF
	 /Cd4Guti9jr7JDRkD3ewSTXyB2nAWyhup8gCIL2FG5m+VTRHkE0dShF7ocVCvN0GZ3omY
	 /oJkuNoZDdiC0yihMd5hSMXJA3D5rf0SjQUKiq59YD0GlgKqpQwOldhOoUr55yYjVZkOy
	 PFjZGIHX8UX7ntjQesVaGcHMNDDEMXp+FTX8ToOLo1oSOdbIM014dUBF1GGGjqV60qARf
	 fyKWeC44RcUPLDM+WNCMjNatqrAaYEHliPVWsf5oGlTwHe69d0rqxfxU+UsXmZeO09Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=UnNL46j4;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 238E6606A32D;
	Fri,  4 Dec 2026 12:01:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=UnNL46j4
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 91DD71F000C2;
	Fri,  4 Dec 2026 12:01:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796385692;
	bh=YG33Sr9Z+etWK0/ILYZ2FSHo8rBLnVydzu3T7VvYCpE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=UnNL46j48w29PSYEIiEMb3MP9jgpsi6/xw5eMEsMt0iBK3kmOCjgZqSz5J8zNIDaI
	 O4vcc65JquIG0yk9t+zaWPagrG9wgUB5CAIPQ2rcNNKSg6lC99zZYGBw1EgoaK6pQS
	 OuUv0+zi70h3jIuTKAGPuCH+91uCT9BorNaAMzHA=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Thinh Nguyen <Thinh.Nguyen@synopsys.com>,
	stable <stable@kernel.org>
Subject: [PATCH 6.6 0654/1167] usb: dwc3: gadget: Recover from End Transfer timeout
Date: Fri,  4 Dec 2026 19:01:21 +0900
Message-ID: <20261204100719.091310758@linuxfoundation.org>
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

commit 61575534fb05d52d36979f38976ece74649f091a upstream.

If the End Transfer command times out, the endpoint resource is never
released and every subsequent Start Transfer to the endpoint fails with
"No Resource". Schedule an error recovery to reset the controller.

Signed-off-by: Thinh Nguyen <Thinh.Nguyen@synopsys.com>
Cc: stable <stable@kernel.org>
Link: https://patch.msgid.link/7523e9a11303a33acd0b92a092fb0e8218d509d2.1792542945.git.Thinh.Nguyen@synopsys.com
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/usb/dwc3/gadget.c |    5 +++++
 1 file changed, 5 insertions(+)

--- a/drivers/usb/dwc3/gadget.c
+++ b/drivers/usb/dwc3/gadget.c
@@ -1745,6 +1745,8 @@ static int __dwc3_gadget_get_frame(struc
 	return DWC3_DSTS_SOFFN(reg);
 }
 
+static void dwc3_schedule_err_recovery(struct dwc3 *dwc);
+
 /**
  * __dwc3_stop_active_transfer - stop the current active transfer
  * @dep: isoc endpoint
@@ -1788,6 +1790,9 @@ static int __dwc3_stop_active_transfer(s
 		dev_err_ratelimited(dep->dwc->dev,
 				"end transfer failed: %d\n", ret);
 
+	if (ret == -ETIMEDOUT && dep->dwc->err_state == DWC3_ERR_NONE)
+		dwc3_schedule_err_recovery(dep->dwc);
+
 	dep->resource_index = 0;
 
 	if (!interrupt)


