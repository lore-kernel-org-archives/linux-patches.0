Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797439185;
	b=S1oYUdNijGFZ2pLGGY3fv2K7IGPYJ0dMUGZ/GqVjeCQRnLch12NB7BWBedQrCwRFMARW
	 6NR8rDTjv/rx7F8VImpxeP0X07kOAnO+WbxUAyp/828ObT+9dKKrGwcU9gpAAYWkyUANv
	 YXRLSimMgVukfMnswgukrIRBaeWu8BF+9d7VAZLETY5vTaHZefJUyXZ+WPkDZOKO7dbF5
	 4rBKDvlxiQvX3GP4y5Bpg4/8OvPpAiDYktgAxgAg/PDvqO9vZOtQ8GuZM0ds4WmLbVD4c
	 qwOR74TE2kJz06+KIA1qwxtX6UhIGXPs0HVGIKhG2oziZofIoBnnTU3Xtsu2ZURgEFA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797439185;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=GMJvvRRjcmLObSK4cU55XskVMCCGKAeYTlBskBUnxvs=;
	b=4Num5+XzdQCkqfG23TPKccBUK5wnay0HPTDkwwVf1/q3J74JE3c8M2GkGigVJpIGEuge
	 SKFnaFw5SbYM9wCm3K4tN5GiTusbFtdup/nMKwSZhxZSBsq5xN0yFQP4VzCjP1ItVuk8E
	 /yrCZ0f17Facpk0XNwYVKCODAQqOzvrqBzAw1nkVC0wd+c9t+ZS/QQe5Hst93wC2JeOgk
	 EdDnAPnNmHzBdgMVKIdk8C1W3iyinklwdZJdjFJ1yz1WydEEf83Ev1es/+gBFL7zvHH4f
	 Y09iQJenq4QPDKxlnih6GhsudmGtxssnAaIHJoFpnHv38OAXiTCbMJY3e1HBYvPmQ1Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=kvUQmMlk;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 763E7606A320;
	Wed, 16 Dec 2026 16:39:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=kvUQmMlk
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F070F1F00936;
	Wed, 16 Dec 2026 16:39:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797439185;
	bh=GMJvvRRjcmLObSK4cU55XskVMCCGKAeYTlBskBUnxvs=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=kvUQmMlkaLi42bXw2B6B65MdnPJecJyfm2dS88aYPo+irSpXAGKwmrGjRIu7Fvpkc
	 utzbz5SS+4hU2y+9ylgfxf341o+P69US94lxhcs9JYysxfhODOhWX0uRCpQN+SLXoA
	 JCdrGGbGtyCbLSlZNVE3TX+bGn5qsz5ESfr7ZPro=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	stable <stable@kernel.org>,
	Kyle Farrell <kaf@nwlink.com>,
	Neill Kapron <nkapron@google.com>
Subject: [PATCH 6.18 608/986] usb: gadget: u_audio: dont exceed maxpacket when adding a residue frame
Date: Wed, 16 Dec 2026 15:47:47 +0100
Message-ID: <20261216145343.477955889@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145329.350441726@linuxfoundation.org>
References: <20261216145329.350441726@linuxfoundation.org>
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

6.18-stable review patch.  If anyone has any objections, please let me know.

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
 


