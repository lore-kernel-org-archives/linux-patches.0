Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796388420;
	b=Adzs7tvmMfcMeCpmO52nHY1NPZ72Jckx49/Kxw4ZiQ3GyXRyHi4FkHr72tqAbexGM+Hj
	 pK3PzO7RWF6J4mb4yDowUpH+pLDmhrqy37zCWRwv+Mg2OBm0L7lWNFxV859yKqj1rYSfI
	 eRypY3Be5/R9UrO01eVzKbbVTvSViW5kuJNujkcA1AcWJnRmLkgCIHJZh+2UrhsKngfrc
	 TqZUNKPpEIJwXUOCzkX66yx4b/RAw22uv4HZ3wabaffgvBtdwgG3AFTRQ9KIvRcqyUc9K
	 swBZp+Za5fZJXvyZ83hUCV26avc8uu/8bZTqdENLFuFQeYhGYsIV5+1VB0U7j4Zgxvg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796388420;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=AauzTTI+qtbJ3yzJz2NBnMEOUygQuKjhgAAhnYIou+A=;
	b=dE/LaPuYJpYbtiPG47QHtJoJqKhg99neRfrmMGapvsIFq/bEOw/O9YxUXjvZnzzc+JjV
	 o9ZNG/Df4Llu3au6RvMk6/aNvkodvxzbTgc9HQYKNa12ODIEplueXdyAXS/0L4uAiAtth
	 HMloeJ1M2FSrozI7Vu2pXXdnA7W/VrtcL5dbxG4Vl+xHpOQasuXjkWhkjBUOIH/AVGF9R
	 bMz6fGHBUbOaSqjGSSZgGNWkXY5jZtwkJo1xFtq3HurgG7OB1iY4q5GeQS369SE+kudW4
	 q6hmJQ7FpvVC3//7rfGwcllqhFBNHntc6VEmyJlru/mSPcVNal904eYgAOqaCk2Sa6Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=g2sDc5Ak;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 34270606A322;
	Fri,  4 Dec 2026 12:47:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=g2sDc5Ak
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A44071F000C2;
	Fri,  4 Dec 2026 12:46:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796388420;
	bh=AauzTTI+qtbJ3yzJz2NBnMEOUygQuKjhgAAhnYIou+A=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=g2sDc5AkUNle9fLH+t5FBQkfRCFfDxW2Cb+yAG7Eb87ccGPZAN8pQlI2fL1ianviL
	 5yGLElSFGZzgz55ymhN2Lpz/el1u6BQTr4F/5bn6qrzKvUsJ1N6kRy4eCUBL0IUv9S
	 8bYv4clsF+WysOmvKxk9JSmGhPnf6Bp91v0wZJV0=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	stable <stable@kernel.org>,
	Selvarasu Ganesan <selvarasu.g@samsung.com>,
	Thinh Nguyen <Thinh.Nguyen@synopsys.com>
Subject: [PATCH 6.1 0606/1059] usb: dwc3: gadget: Track a timed out End Transfer
Date: Fri,  4 Dec 2026 19:02:17 +0900
Message-ID: <20261204100659.817668947@linuxfoundation.org>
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

commit af91c6322e633504aa45de278f5d520f39d127be upstream.

If an End Transfer command with CMDIOC times out, the driver clears the
resource index but keeps DWC3_EP_TRANSFER_STARTED without setting
DWC3_EP_END_TRANSFER_PENDING. The command is still outstanding, but a
later stop issues another End Transfer with resource index 0, and the
next Start Transfer fails with "No Resource".

Mark the timed out End Transfer as pending so that no other command is
issued to the endpoint until it completes. For any other failure, there
is no outstanding command, so clear DWC3_EP_TRANSFER_STARTED.

Fixes: e192cc7b5239 ("usb: dwc3: gadget: move cmd_endtransfer to extra function")
Cc: stable <stable@kernel.org>
Reported-by: Selvarasu Ganesan <selvarasu.g@samsung.com>
Closes: https://lore.kernel.org/linux-usb/3fdda532-8181-48e9-b58d-cad7289408e7@samsung.com/
Signed-off-by: Thinh Nguyen <Thinh.Nguyen@synopsys.com>
Link: https://patch.msgid.link/5815c41a7e7923edb114741f29697cf0161f523c.1792542945.git.Thinh.Nguyen@synopsys.com
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/usb/dwc3/gadget.c |    4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

--- a/drivers/usb/dwc3/gadget.c
+++ b/drivers/usb/dwc3/gadget.c
@@ -1749,9 +1749,9 @@ static int __dwc3_stop_active_transfer(s
 
 	dep->resource_index = 0;
 
-	if (!interrupt)
+	if (!interrupt || (ret && ret != -ETIMEDOUT))
 		dep->flags &= ~DWC3_EP_TRANSFER_STARTED;
-	else if (!ret)
+	else
 		dep->flags |= DWC3_EP_END_TRANSFER_PENDING;
 
 	dep->flags &= ~DWC3_EP_DELAY_STOP;


