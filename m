Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796388066;
	b=bLdzzD8n9IQnscZqbg6Ds8DAWxM0O2yogHcQ6DKp8LRkkmGk1ZIIgz3rPPtT0oqL+OhD
	 /ZliH0aRdMB43Ep1ngmLEnVZJdDnfUEJbV/+7RxBDwSybtmkiYTM90IfNdkqafNKJ9ssk
	 kTyg8/1kP8D287IqzYbhpeuSPj92BUERFinUEl0HRMAj17zEZab6NTofdJgSUKB5UnbC8
	 R2TYQUHs0OHKkXWm9MEkYPsLXohbIxievVYrUwTHmHcqPRKToweZjvZnNHHddQ445kyVK
	 Ai+mEtgeUjGiPBDZNWtDEOuSIamyiyw/OUR1P4A2afUuYHtW9QmrXmlZfLqooy1v5sQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796388066;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=kV1UqWyGaXdn06VtF2w5V7LMxNeKDxaSo15C7sSFrTI=;
	b=Ashot3FbnQj8iI5ozqaDpCYdygIgVEioaHmBd7erWBcyEHwFElWC2yGuV8OwYgCOCbNy
	 2vxqbwjUioIOfBlkY+ZPT59CFdwtACHtMOWGpNwlTeXRmRz3BXlhLkRb3DpY/EtM0VBdR
	 J7sLaWMtKetubCIiKtIXpoHMFTVGppvCUQ7TJqY1toMs5NCQHHK03odAq5hRkslLiJF2G
	 78aCo5FmkMKWBYBna+MdPD68L/hhO8WalrZXsAcgiBmqLoC18oPNRzPzCPUIQuNkP/XJm
	 wn+0DBnAK+TJ5O/Rou0JKhNwg36dsR51cP2Ti8Qt/6LyGfRjcETgatriWvgE31a+8lA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=2uhUKtSW;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 47F97606A322;
	Fri,  4 Dec 2026 12:41:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=2uhUKtSW
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B6F131F000C2;
	Fri,  4 Dec 2026 12:41:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796388066;
	bh=kV1UqWyGaXdn06VtF2w5V7LMxNeKDxaSo15C7sSFrTI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=2uhUKtSWq/3GX8CpzUa2RtOOROPz1eNLvh5jfAGsHjkpJawAe/dLWq3nfJqYpl+9g
	 IIWdSk+YSrS0a5aZC8N5+E4ntC/BfG70Z7BI9djYDmNIRjCTUfC3a7ck1WJhghXCvc
	 014wr/+AoF7nft/BHT0LhMS5QsJ2zZ9BZdJOn/nI=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Gichoon Han <gichoon.han@samsung.com>,
	Takashi Iwai <tiwai@suse.de>
Subject: [PATCH 6.1 0471/1059] ALSA: usb-audio: Drop capture packets with bogus actual_length
Date: Fri,  4 Dec 2026 19:00:02 +0900
Message-ID: <20261204100656.457089278@linuxfoundation.org>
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

From: Gichoon Han <gichoon.han@samsung.com>

commit eed0e9583a290e6adbe3a8480bdae911f31e1ed9 upstream.

retire_capture_urb() copies urb->iso_frame_desc[i].actual_length bytes
out of urb->transfer_buffer at the packet's offset, but never checks
that value against the requested packet length.  A host controller
reporting more data than requested makes memcpy() read past the end
of the URB transfer buffer.

Commit 06be918062ad ("ALSA: usb-audio: Bound packet copies by the PCM
buffer size") clamps the count to the PCM ring buffer size, which
protects the destination.  The source slot is only ep->curpacksize
bytes per packet, though, so the over-read remains.

This was hit on an ARM32 system (vendor 5.4 kernel; the code path is
unchanged in mainline) with a full-speed UAC1 microphone behind a
high-speed hub, i.e. the EHCI siTD path.  sitd_complete() computes
actual_length as desc->length - SITD_LENGTH(t); the controller
reported a remaining length larger than the programmed one, the value
wrapped to ~4G, and the capture copy faulted on the first unmapped
page after the URB buffer:

  Unable to handle kernel paging request at virtual address e8756000
  Internal error: Oops: 7 [#1] PREEMPT SMP ARM
  r3 : 00000000  r2 : 0001e700  r1 : e8756000  r0 : e878fc80
  Code: ba000002 f5d1f03c f5d1f05c f5d1f07c (e8b151f8)

A packet can never legitimately carry more than its requested length,
so warn and skip it instead of copying.

Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
Cc: stable@vger.kernel.org
Signed-off-by: Gichoon Han <gichoon.han@samsung.com>
Link: https://patch.msgid.link/20261110060021.2146383-1-gichoon.han@samsung.com
Signed-off-by: Takashi Iwai <tiwai@suse.de>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 sound/usb/pcm.c |    6 ++++++
 1 file changed, 6 insertions(+)

--- a/sound/usb/pcm.c
+++ b/sound/usb/pcm.c
@@ -1242,6 +1242,12 @@ static void retire_capture_urb(struct sn
 			// continue;
 		}
 		bytes = urb->iso_frame_desc[i].actual_length;
+		if (unlikely(bytes > urb->iso_frame_desc[i].length)) {
+			dev_warn_ratelimited(&subs->dev->dev,
+					     "packet %d: actual_length %u exceeds length %u, dropping\n",
+					     i, bytes, urb->iso_frame_desc[i].length);
+			continue;
+		}
 		if (subs->stream_offset_adj > 0) {
 			unsigned int adj = min(subs->stream_offset_adj, bytes);
 			cp += adj;


