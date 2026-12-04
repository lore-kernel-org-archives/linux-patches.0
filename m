Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796385734;
	b=KwRvHPScuihq8mT4/zFCtuQDVM7cCa5e/qgoLWjICPRdto7C4g7VZMKhwiTuu+b4qp3A
	 ifZas7oDSGwBWTrDWA2UBlRRuc71Z3k9znS3uzm7UHorcEJOwU9P21DOW3vonBZL0IKqJ
	 RmDUiDj2/9PPmiv48P04Iz/Bs6EaP/ImPl9IMkY4cVDTTrJ2XHIgLMLgbIH3MhtYg7D7r
	 +SBt0zdexTAzF5Yq80GcNfVSKglkftJDlXX+dCOlNu6L5YFB3STfJiKCTkLZTEBfCIM2n
	 OisOzI2oBs5LWmDXYUGZl6D5faCR9LQIQzS+R5roKQlyKfyHY/HdZ41yUHPa3E0xF3g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796385734;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Spc162KlkVP3XTMsgVKqfMr2S0Mg2bse7/CijVLkeec=;
	b=sR5u2kFhxqCGYRMYc9sUN6babtrL0EqKcoGewYfm/WBaORFJUa7vq1kjjQVkpEulAoP7
	 9VOAcK08fH4d7tJAInT+uGEEL9SaM5yrSmTNNzxbwziOMrOME2asaxCKUW0kr7rgOBOl4
	 CXfPIh1gQmtFIBIBB77VL8cGh3iy3fwtIbidyL7ZZhOlGZFk1sdFukHfw1mLdLIaRbShx
	 /27T8wDJ3VC+HtjnzqiIlUmIXbGTaGONWqDJopo9pM+3oj8aiJwupnrlk/5LeWmZDXauC
	 7UFVJVHoJMiHkgM1ir1HRzQVyw6KWzGyhL5siNiSDbxuqQHbnfAdRvHVe3vFihGAksw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=BogKJIHv;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 70E61606A322;
	Fri,  4 Dec 2026 12:02:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=BogKJIHv
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E29B01F000CE;
	Fri,  4 Dec 2026 12:02:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796385734;
	bh=Spc162KlkVP3XTMsgVKqfMr2S0Mg2bse7/CijVLkeec=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=BogKJIHvssn2+diMQr1MrYprZpNMqXFJfnvAzR7WKQpQss+E1MNh7FvWXfmHQjm1k
	 K832xNoIOAJ7ZsARGufJPlPgP5R8NVHhEmhhR2gx6iFLZmpo45TP02kPjbd+1j8ybD
	 pNnAQAA2T/+SjM+bMtKLIp5doM2NKeEDkwcCMlJc=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Tristan Madani <tristan@talencesecurity.com>,
	Johan Hovold <johan@kernel.org>
Subject: [PATCH 6.6 0670/1167] USB: serial: sierra: validate URB length in instat callback
Date: Fri,  4 Dec 2026 19:01:37 +0900
Message-ID: <20261204100719.508291170@linuxfoundation.org>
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

From: Tristan Madani <tristan@talencesecurity.com>

commit a3d43b39032cc5565a5693a10c581844342372cd upstream.

sierra_instat_callback() reads request fields and one byte past the
usb_ctrlrequest header without first checking that urb->actual_length
is large enough.  A short USB interrupt transfer could cause an
out-of-bounds read.

Add two length checks matching the pattern already present in the
option driver (option_instat_callback): one for the request header
before accessing bRequestType, and one for the line-state data byte
inside the serial-state notification handler.  Use dev_err() since
failing these checks causes the interrupt URB not to be resubmitted.

Fixes: 033a3fb980b041 ("USB: Sierra Wireless driver update")
Cc: stable@vger.kernel.org
Signed-off-by: Tristan Madani <tristan@talencesecurity.com>
[ johan: use sizeof(*req_pkt) consistently ]
Signed-off-by: Johan Hovold <johan@kernel.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/usb/serial/sierra.c |   18 +++++++++++++++---
 1 file changed, 15 insertions(+), 3 deletions(-)

--- a/drivers/usb/serial/sierra.c
+++ b/drivers/usb/serial/sierra.c
@@ -575,12 +575,24 @@ static void sierra_instat_callback(struc
 				__func__);
 			return;
 		}
+		if (urb->actual_length < sizeof(*req_pkt)) {
+			dev_err(&port->dev, "%s: short transfer\n",
+				__func__);
+			return;
+		}
 		if ((req_pkt->bRequestType == 0xA1) &&
 				(req_pkt->bRequest == 0x20)) {
 			int old_dcd_state;
-			unsigned char signals = *((unsigned char *)
-					urb->transfer_buffer +
-					sizeof(struct usb_ctrlrequest));
+			unsigned char signals;
+
+			if (urb->actual_length < sizeof(*req_pkt) + 1) {
+				dev_err(&port->dev,
+					"%s: short interrupt transfer\n",
+					__func__);
+				return;
+			}
+			signals = *((unsigned char *)urb->transfer_buffer +
+					sizeof(*req_pkt));
 
 			dev_dbg(&port->dev, "%s: signal x%x\n", __func__,
 				signals);


