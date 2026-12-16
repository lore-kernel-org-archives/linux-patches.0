Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797443641;
	b=hRYadQ0hQj08UaFFobLln2SQ7bM4DsiL6dTu5pv+SM3ApFUeJje03aM2vD1zWRQih9d2
	 +a9jz9sgq4VygqSF+pb6H9NX7U+EKMy8SPXh4Mv6E/o1gU1OTniJLLkjtVNPhzd4oyWyw
	 Sm3m71iZRsXUk6/9JWoiD430ocpNkMmcbP93fgDKn+WEprVYRaL8Cg5rNkaKmqV9FAal4
	 YbOuowwfbcUt6/xMM4gRUMhT0IY3DPO5bt5jY38simvq78mV5tSKY6/xuUy4sllB8vY8D
	 Il+aJmobMr7fUfp3steWz5s9Ovhsaqobcfea1uzG1+m9sdBgfOcTTlOiKbiWORg3XQQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797443641;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=oI8Sl3ATCf3694BGHQwpKFW8y2cj/jWGWMBZWEiIS5U=;
	b=yotLy6WkugGYMKQvQBIQggto3vROzUXDcqyX0E3YzbhhmCh1T5k2Iq4rm1KraeXY25ka
	 VgN70QcJikH5YytELcqBJsWnZ5v/EoMvNYFaSGiRpXpu3/F9nWqi8cXzJSizObf+W6nTp
	 HnPGhyIhie3K2zL4+umEVu+YbDaIydyadIBIs8DddILg2KT2zmm2WQIReKz1Cuc7cR4UU
	 M5pgOLbppuQO4u0G6gUcKOn/xkU/VdBjhD32l57AI0gMnCI9iNIgVdmyHGBwyyh5cKeNG
	 RFfIYzeWKpL7sj8YN0imqieBySyq6dZz4RRaeD+QMRmWk2QwO2/1u4sxKxzL6ALSrZA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Xr9oJ0S9;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 10B43606A327;
	Wed, 16 Dec 2026 17:54:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Xr9oJ0S9
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8FE311F0156D;
	Wed, 16 Dec 2026 17:54:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797443640;
	bh=oI8Sl3ATCf3694BGHQwpKFW8y2cj/jWGWMBZWEiIS5U=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Xr9oJ0S98Eo9EwcuxyCffxN1OeLITAVYgA9RpDFkJwqCB8oQYie1puRGXOT6e8BzW
	 7SZ3ScPRxtUF0HI1mob201SucUEmR6SGAWaAcN/gF9HAHeoCdyVlrhzS6TYu906oeX
	 igIL+NmeDV8IkcOaDm4G33oLVcelssBaLNuNhuNY=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	stable <stable@kernel.org>,
	Kyle Farrell <kaf@nwlink.com>,
	Neill Kapron <nkapron@google.com>
Subject: [PATCH 6.6 459/631] usb: gadget: u_audio: dont exceed maxpacket when adding a residue frame
Date: Wed, 16 Dec 2026 15:50:35 +0100
Message-ID: <20261216145306.258132403@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145253.832805489@linuxfoundation.org>
References: <20261216145253.832805489@linuxfoundation.org>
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

From: Kyle Farrell <kaf@nwlink.com>

commit d14ac98f16a6bcb9d0b8ec49bfd39e4eef793c7d upstream.

u_audio_iso_complete() clamps the base packet size to ep->maxpacket
and accumulates fractional-frame residue in p_residue_mil. Once a
whole frame has accumulated, it is appended to the packet without
checking whether it fits within ep->maxpacket.

Only append the extra frame if it fits. Consume the accumulated
residue whether or not the frame is sent, preventing it from growing
when the additional frame cannot fit. When the frame fits, behavior
is unchanged. Otherwise, the stream cannot sustain the requested
sample rate.

For example, with 27 channels of 32-bit samples at 19200 Hz on a
high-speed link with p_hs_bint=3, the required packet size of 1080
bytes is capped at 1024. The base packet is 972 bytes, but appending
a residue frame increases it to 1080 bytes, exceeding the allocated
request buffer by 56 bytes.

Fixes: 9bb87f168931 ("usb: gadget: f_uac2: send reasonably sized packets")
Cc: stable <stable@kernel.org>
Link: https://lore.kernel.org/linux-usb/sashiko-outbox-174688@kernel.org/
Signed-off-by: Kyle Farrell <kaf@nwlink.com>
Reviewed-by: Neill Kapron <nkapron@google.com>
Link: https://patch.msgid.link/20261026231026.721536-1-kaf@nwlink.com
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/usb/gadget/function/u_audio.c |    8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

--- a/drivers/usb/gadget/function/u_audio.c
+++ b/drivers/usb/gadget/function/u_audio.c
@@ -230,9 +230,13 @@ static void u_audio_iso_complete(struct
 		do_div(div_result, uac->p_interval);
 		do_div(div_result, 1000000);
 		if ((unsigned int) div_result >= uac->p_framesize) {
-			req->length += uac->p_framesize;
+			/* req->length is bounded by ep->maxpacket above. */
+			if (uac->p_framesize <= ep->maxpacket - req->length) {
+				req->length += uac->p_framesize;
+				pr_debug("increased req length to %d\n", req->length);
+			}
+
 			uac->p_residue_mil -= uac->p_framesize * p_interval_mil;
-			pr_debug("increased req length to %d\n", req->length);
 		}
 		pr_debug("remains uac->p_residue_mil %llu\n", uac->p_residue_mil);
 


