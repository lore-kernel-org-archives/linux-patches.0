Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796385280;
	b=QT9ZoxSnBc3nGPRfDDsc+5Kwy6bC/7GTxUKALgBxmW5zIzCpSSgKUo+iuYy7pIU1iETo
	 wsqp32E70CEFtFYWs4Hwn1sRr3J+KfLEuHH5xKGaDkzzaqcCZl29poly+ak6ygtEYekGC
	 GaP8zYBeXFDlCQo4knImBhmDxE+wLGRtdobHJ5pYe3/M4YqilPZwXgbMz3lt/4HkHTRhd
	 wd+fbndFuMicyl+cw6kZf5b1Z80xk87my3cyYA+VLLUNOjcg2IAegg77nYnDQXN3IKNBy
	 HOEtAecymf4YbVL1CUdQ/vb8pttkE9KVynOoThd8q8GH0CLnoYUyDS2utBiC7rq4dEw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796385280;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=2fmF2sGoSCKL0+mhuA0pOvPW3u+yxMS5qCxR8wLJF7Q=;
	b=NKTliDrPB2KeyFNIxfBJLi/sFdcznfRecoLZZTtTa3sMD9XxqngxOApowAVqn+Y091aT
	 5atAMt2FN8vx/koh2thSIR1iquMyqw/qck7TPAuAdxxPJKXoHiwswQgAUJyzulk/FjEnK
	 gYKeC35bjA3Y6Mqy2LejgoFA9ZYJkbgBQK3Av9gyNtqHm5+D43f5fkoK6MzZAivGnzSk7
	 0Uuui8SO0mxmZCsbJpV57puZpELGsIZqX41Pnu1FLdE3dKHS+Z6FpLHAjZNMvg4gdmucA
	 lGa3c5nBVMGA2QFmlceug1nrrJHgkcwV1ZgJILn5/NQwUr67zbYsyQG63LvzLQmDn+Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=T8Xxf6bc;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 46C75606A335;
	Fri,  4 Dec 2026 11:54:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=T8Xxf6bc
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B31131F00931;
	Fri,  4 Dec 2026 11:54:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796385280;
	bh=2fmF2sGoSCKL0+mhuA0pOvPW3u+yxMS5qCxR8wLJF7Q=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=T8Xxf6bcp2msLtI/sRZimymEZhHnoPBWnmjQo0VsHawGRyaQn4i3mnk0d+9tnhsIk
	 /Tu4rgI9ngE4hG5xX103MFguyuFa1qGAi6yPXgXMVYpL1iVTaTsbB9cixqChoEYFia
	 3AEV4ZyZ/SsEXTcfR6/+o1Fqx0jx8K2S3W5JOBXQ=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Gichoon Han <gichoon.han@samsung.com>,
	Takashi Iwai <tiwai@suse.de>
Subject: [PATCH 6.6 0489/1167] ALSA: usb-audio: Drop capture packets with bogus actual_length
Date: Fri,  4 Dec 2026 18:58:36 +0900
Message-ID: <20261204100714.799737536@linuxfoundation.org>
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
@@ -1286,6 +1286,12 @@ static void retire_capture_urb(struct sn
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


