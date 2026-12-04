Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796388449;
	b=dtKNj+QsUSEKk0K1oCm/kto8q2N8j2AqFl6zpGFXqb1v8vK3zkAnLaoz6U1iaAWMFc79
	 LTB0dS/96OCpoqfwkbUDE361lNzQZ14aDGqpPoz0K655ZHoPnjp/gFOFj3D8XJp2bE8s6
	 Gxa9Gh5/RDafxqtH2cD61WLjEgPngtXX+6Daiw74uBLEQqmqoF0qgvuDSJazp9jDWfzDR
	 xwdCRwCQKVzIjTKdqcPo7ctbuHPaytl7XvbyomSnpT+r6QtcwRqYKrVv08wgiqIicVAi7
	 t+fyDpdg0hI/uXsb3WrV0zeYtyKPAKYZg6X++v9NlCMVydZRt6lWbbZHAXlJIWrmoPg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796388449;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=fv+c1ChrpRGKU6X9NSzjw5UypY6yF8yIfkhILQv+2zU=;
	b=2gwPN/uq58SV8VFdqjLmb+QeXaSHiaWraoZG3xfc7LaRkQREHTXbkvgvUEclN76va0lf
	 RVzws8wbaQGR4U+g4Lawi9isWM7UcG2GJe+9CtQmxEuuKoeoSObHbZE2X2sW0PKBHj1Fi
	 Y61LwrplYqFJ+VxO7Kpp4INtiaJozMgm/zlyPiyQByXz05gbwz8r2dNc73BlMYst8ZBkx
	 jc+UY8S1jPyqHdp7nDGBJE82u774aHaIXt3ND3nw/lOoSPZE0hhmQW+CYvo81uw/4ASER
	 NjBEpb2l0ZaJ/yqM/Mlhx9lxgRu2uZzK03bImI9TXp/ldNqoowoy6Cz7qb8MKr6w0GA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=DsjKENk3;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D41FA606A32D;
	Fri,  4 Dec 2026 12:47:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=DsjKENk3
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 495D01F000C2;
	Fri,  4 Dec 2026 12:47:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796388449;
	bh=fv+c1ChrpRGKU6X9NSzjw5UypY6yF8yIfkhILQv+2zU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=DsjKENk3C9f92wG++w09Nmw2dXDgf1lYy4xZ+Vc2ffhBGYsWlcyj3+ojBydlaMI8+
	 fIcDNDEKr38pzHlvGNoRBJ2EYWpieeLPoomNO9PycfXgqJQTmrbaClfG1ajspJDIIw
	 2V6JvoJ837uirfWgjtRSwJL1AZYh+qTrZxUYpCJ4=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Tristan Madani <tristan@talencesecurity.com>,
	Johan Hovold <johan@kernel.org>
Subject: [PATCH 6.1 0617/1059] USB: serial: sierra: validate URB length in instat callback
Date: Fri,  4 Dec 2026 19:02:28 +0900
Message-ID: <20261204100700.093721106@linuxfoundation.org>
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


