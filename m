Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797435498;
	b=UwMmSYNoHruomYA20waJF6rRfHMVqS2EKMtUzHOYeNubSIVglHf69Q4qMgYmNxw5E6cq
	 dz4CR3lWzFzsx9EWTzg3o4M6R2iKHZ/F72469OSNgrz5idS9EwpBrlq/X6zmbFs1ZXx+j
	 5kXE0PG3WfQzhgEOPuAw0bLds3Tv6a2eYC7pUeMI4mUYJVrGr5m4Fq+y8sksrZWoa0O1n
	 kn6ZM0IkgEC9ODIuNfuSRs1uh1tuLJIP/4c2IXHjzmXERGGnFbJS21/bbaplczsnbxl6W
	 zMkuBgpNvR9zXsgWqiy8FXfhqOUvPV3d7AzHUEUDOkQViUa/hw8KK2jUpn2RDCofqZg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797435498;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=x8ymVhLMb0iQ8ZvhCy7S6S/B1fIUP/F7xFdYp+SzIas=;
	b=vD/nSu/fs5pYR2wHiX1yGpOnUZIOTnnAehqpUfDIgQ7Yayusqz+rRiu6J7qS64zieACL
	 c4yA182GWVvAox1ccVYgc4jVm0aspthZCd1Fu8/Gzhh2SyBW5Yps6Jr4QyKGwB5CENQaU
	 WEJpKlqQPbSSxZ61F8RNkE2ppajVGJz3S1zYW6i7A0fYUsyauCWuShbOjwJNexNEYHXua
	 ZkqvcbbOasVJcv6SMnE0X212Y7lRGk7HvWAR0b/V58E8K7r2GG5dPKh8ZIvdIHqqPi7K/
	 /L0iw7ZBoq2HpIYGe+CET7DDV/MiD9GvU39DGEGr6YOTe5ApWWeF8IC4lAAwjdiE7+g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=RADDM5ux;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DC271606A31D;
	Wed, 16 Dec 2026 15:38:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=RADDM5ux
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DDC3C1F00936;
	Wed, 16 Dec 2026 15:38:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797435498;
	bh=x8ymVhLMb0iQ8ZvhCy7S6S/B1fIUP/F7xFdYp+SzIas=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=RADDM5uxLpWl37K3hkO2E7zLJG8u0pgp+WpKWFAjHQ3qcliO1Yn7E/pzpjbZiX2s2
	 RN4HtekIjSmQiky5httxvzyATOX6aLWpHiwP9ZL0Z+414YNAp2MdvUeZrQC1f8maig
	 8f9IiL5Un0Eov+qWfTEx7gs8stJUi2+yQp8l6BIU=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	stable <stable@kernel.org>,
	Kyle Farrell <kaf@nwlink.com>,
	Neill Kapron <nkapron@google.com>
Subject: [PATCH 7.3 0721/1124] usb: gadget: u_audio: dont exceed maxpacket when adding a residue frame
Date: Wed, 16 Dec 2026 15:47:42 +0100
Message-ID: <20261216145400.843495888@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145342.712504757@linuxfoundation.org>
References: <20261216145342.712504757@linuxfoundation.org>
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

7.3-stable review patch.  If anyone has any objections, please let me know.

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
 


