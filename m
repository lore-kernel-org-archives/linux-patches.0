Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797434879;
	b=TZIfMSTFdseTZk1POd0/poihLqNfpecW8JsYnNaMo+S87Z2JVuUZQJ3rVUq90JAIekGJ
	 wICme3Klsi25619VE4hQH/dsPzPpeH716oQW0qXoyo5oL2/Ct4DWvwHqb0ZivOuRr+3RJ
	 C+9NevfX8Kzwu6NQ27+tmI0a74yhreSuuBT078pb/4SJ1Ke1o6CVJstX6WhuNz5sqSiFn
	 GJToXD1uQbMHx1145HLhAa86sFtb03X2p3Vom4Qrxw8/fGoBeXqUnpFmwLQ7VsTZVFbjo
	 /Mg+AX7vfC+Ly8pKo55QHFTHCdWF9om6xsueYfQZMLlRJu4/NBCOQCDVmt5qMpgmPrg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797434879;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=b59EGnqzXTtUvSpsSIJntVc3A+Izj2l8aRMY/8Bdgzo=;
	b=b5HlO+OyUPu/XTlCctUfn4W9jkVPb0ZqLed+RAhbl2IbeF7AIJq+yhuXiadx+rIBulLH
	 0VG1ufiv13Bmip6ztNfwh3oWN5fB3YFfL3L+MaspN12oES6a5IxD6XDLzuDz5r8tQELyI
	 fUo+mCtTbS04SPkIlhDl70kjIxOP0m9Gptrun9EyOQoD8iKev+JGxsKHdI7uRFVBDvFXj
	 Sr+cIQXQMI6nu/lzpUM7wgT435XTyRr5jtRY0roMrkSkdYDJpVkJyeNqbchCc5js14VG4
	 5546xm7DNH+9fQm8bpoq+j5IpwCFb5dhgh2UsDK38EoTW52e/nadFV3GGR3DpcnZBSw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=TwrircYV;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3FF7F606A31D;
	Wed, 16 Dec 2026 15:27:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=TwrircYV
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 93CAA1F00936;
	Wed, 16 Dec 2026 15:27:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797434879;
	bh=b59EGnqzXTtUvSpsSIJntVc3A+Izj2l8aRMY/8Bdgzo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=TwrircYVcqzy0m6hkF9KjzzVp0UUw0ymz5gNLPBxRaqYv1qg6AXlGQF1bhbyqjyck
	 17YWCtCGIqi0c4SD9KC/ktExedTGRhi5O/b9/+pxqk2V/xAhIaGjoT6N8rPLmDFJi7
	 9d2YbkVLMcE9qYLGbnI0KvsqnsV7O1dUfv0WklUI=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	London grad <londongrad@gmail.com>,
	"Suto, Masanori" <suto@geek-masa.com>,
	Takashi Iwai <tiwai@suse.de>
Subject: [PATCH 7.3 0502/1124] ALSA: ua101: clamp playback packet sizes instead of rejecting UA-1000
Date: Wed, 16 Dec 2026 15:44:03 +0100
Message-ID: <20261216145355.055984345@linuxfoundation.org>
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

From: Masanori Suto <suto@geek-masa.com>

commit 322021fca80d71464fc49df9d46227383fd55845 upstream.

Commit 86f86e6fdedc ("ALSA: ua101: reject mismatched capture/playback
packet sizes") rejects a device at probe time when a capture packet of
wMaxPacketSize bytes would carry more frames than fit into a playback
packet.  It assumed that genuine hardware declares proportional packet
sizes, but the UA-1000 does not:

  capture  EP 0x81: 12 ch x 4 bytes, wMaxPacketSize 720 -> 15 frames
  playback EP 0x02: 10 ch x 4 bytes, wMaxPacketSize 560 -> 14 frames

so the UA-1000 now fails to probe with

  playback packet size 560 too small for 15 capture frames

In practice the device sends about rate/8000 frames per packet at high
speed (6 at 48 kHz, 12 at 96 kHz), which always fits the playback
packet.

The out-of-bounds write has a single source: capture_urb_complete()
stores the received frame count in rate_feedback[], and both
start_usb_playback() and playback_work() take their packet sizes only
from that FIFO.  Clamp the value there to what fits into one playback
packet, so the playback URB buffer cannot be overrun whatever the
descriptors say, and relax the probe check to require only that one
packet at the nominal rate fits.

Tested on a UA-1000 (0582:0044): the device probes again, and playback
and capture both work.

Fixes: 86f86e6fdedc ("ALSA: ua101: reject mismatched capture/playback packet sizes")
Cc: stable@vger.kernel.org
Reported-by: London grad <londongrad@gmail.com>
Closes: https://lore.kernel.org/all/CANd6Td+b6ituLFzkhvX09vricCY541fQapNOk3rTa=74zWA5LA@mail.gmail.com/
Closes: https://bugzilla.kernel.org/show_bug.cgi?id=222261
Signed-off-by: Suto, Masanori <suto@geek-masa.com>
Signed-off-by: Takashi Iwai <tiwai@suse.de>
Link: https://patch.msgid.link/010101a21bc150d7-627da1ea-4ebf-499d-9ae0-edf88db3e063-000000@us-west-2.amazonses.com
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 sound/usb/misc/ua101.c |   30 +++++++++++++++++++++++++-----
 1 file changed, 25 insertions(+), 5 deletions(-)

--- a/sound/usb/misc/ua101.c
+++ b/sound/usb/misc/ua101.c
@@ -371,7 +371,7 @@ static void capture_urb_complete(struct
 	struct ua101_urb *ua_urb = urb->context;
 	struct ua101 *ua = ua_urb->ua;
 	struct ua101_stream *stream = &ua->capture;
-	unsigned int frames, write_ptr;
+	unsigned int frames, max_frames, write_ptr;
 	bool do_period_elapsed;
 	int err;
 
@@ -402,6 +402,21 @@ static void capture_urb_complete(struct
 				goto stream_stopped;
 			}
 
+			/*
+			 * The playback stream reuses this packet size, but its
+			 * URB buffers hold only playback.max_packet_bytes.  The
+			 * capture packet size comes from the device, so clamp it
+			 * to what fits into one playback packet.
+			 */
+			max_frames = ua->playback.max_packet_bytes /
+				     ua->playback.frame_bytes;
+			if (unlikely(frames > max_frames)) {
+				dev_warn_ratelimited(&ua->dev->dev,
+						     "capture packet of %u frames clamped\n",
+						     frames);
+				frames = max_frames;
+			}
+
 			/* append packet size to FIFO */
 			write_ptr = ua->rate_feedback_start;
 			add_with_wraparound(ua, &write_ptr, ua->rate_feedback_count);
@@ -1031,12 +1046,17 @@ static int detect_usb_format(struct ua10
 	ua->playback.usb_pipe = usb_sndisocpipe(ua->dev, usb_endpoint_num(epd));
 	ua->playback.max_packet_bytes = usb_endpoint_maxp(epd);
 
-	if (ua->capture.max_packet_bytes / ua->capture.frame_bytes *
+	/*
+	 * capture_urb_complete() clamps the packet sizes passed to the playback
+	 * stream to playback.max_packet_bytes, so only the nominal rate must
+	 * fit here.  wMaxPacketSize of the capture endpoint may legitimately
+	 * be larger (e.g. UA-1000).
+	 */
+	if (DIV_ROUND_UP(ua->rate, ua->packets_per_second) *
 	    ua->playback.frame_bytes > ua->playback.max_packet_bytes) {
 		dev_err(&ua->dev->dev,
-			"playback packet size %u too small for %u capture frames\n",
-			ua->playback.max_packet_bytes,
-			ua->capture.max_packet_bytes / ua->capture.frame_bytes);
+			"playback packet size %u too small for %u Hz\n",
+			ua->playback.max_packet_bytes, ua->rate);
 		return -ENXIO;
 	}
 	return 0;


