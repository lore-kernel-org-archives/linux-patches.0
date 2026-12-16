Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797438818;
	b=sbsXmP/iHJrU9/vN1vJRH2zAWAd/pOCQkJmUOzwI7aJ5GJ0+/JyGjkgaw3VFO9qvOl/H
	 VTU+eVCCTTrRHbXk9kSo/YZJ+ofPz8g1medJiIeTAaz3uUVMOpex72eHQZwNJvVggPmWk
	 bFmMsB09oBkYGMt21LYce2nshYIdd/F3Mpg6Gju9/FcYKKNwiUrgnQoWiUjOCxuDXO6lD
	 R9qpUfHXr2H8ye+sZid1b6+6euNWylM0fqMHH/4xKjTzQ46hBX/bcuqjAG3Jai+i2SJez
	 gwev62+z7m6pwGKkTZAkzIYn/U8cIooD9JT3FbpcMo5XCuDWI4LjsYIeCVyxrew58dQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797438818;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=R1DvukeByAdJmiZFtIOxbH/Ll1a52+xcSMDJGaXbGeY=;
	b=ciKOLprbtSmuY7tqLjRlH+0STLYd/xSphU5Y+2B62/FZ9N7yoUEmbpzo3aCOHL3FSsHS
	 aH5r69ubs23YpW24O3s8zVtxJWQ3sZhMYzUWL9Th48gKJVLG7/2ItpHy5IQrEJT4vslFe
	 BfPn8QbUmpXRFJM+U7JK2qjmC1F/F4PInKRggUXy75dan6GvZRNtzAb1H2jlONKG6Ah+y
	 cGTm1do2ZGp5fNR2QlmLsWk2pyOGkLk8XVCcQ6YV/kwCdqsL20u/e0p3bWUYToyVxqk9r
	 4hvp2dxfCL2+9zWRxNR7HvqvdIyWV/9Yhg9ejXpGSizmUvvJ4eL6OwLinSkABvpEv4Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=bPd0Tu9C;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 12B90606A31D;
	Wed, 16 Dec 2026 16:33:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=bPd0Tu9C
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 668361F01567;
	Wed, 16 Dec 2026 16:33:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797438817;
	bh=R1DvukeByAdJmiZFtIOxbH/Ll1a52+xcSMDJGaXbGeY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=bPd0Tu9CEntLlCoBPy3Z3CViV1DJa3Dgfj1lwgALdgrLPyBX+O00Hj3AWwTNN0rqo
	 ez0Vwdo6UuWqWv6U/azbAAxTnYaegbMRxqlzGFlL1PNaP4rbMgHCwJ864AH7AaQQI7
	 aeAfVBwHXcZcdNPvtfrrLinRlZKMdEHcTMevsySo=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>,
	Takashi Iwai <tiwai@suse.de>
Subject: [PATCH 6.18 430/986] ALSA: us144mkii: Do not submit a MIDI URB when there is no data
Date: Wed, 16 Dec 2026 15:44:49 +0100
Message-ID: <20261216145339.427627726@linuxfoundation.org>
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

From: Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>

commit fa538061ca584f76bc93ba5c249e75445ed712c9 upstream.

In tascam_midi_out_work_handler() the "No more data" break sits inside
scoped_guard(), so it only leaves the guarded block and not the while
loop. The URB is then anchored and submitted with the previous buffer
contents and length, without its bit set in midi_out_urbs_in_flight.

Return from the handler instead, as the "no free URBs" case already
does. The guard drops the lock on return.

Fixes: 67afec157fe6 ("ALSA: usb-audio: us144mkii: Add MIDI support and mixer controls")
Cc: stable@vger.kernel.org
Signed-off-by: Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>
Link: https://patch.msgid.link/20261129-s2p-c02-v1-1-b697e1fe317f@mbzuai.ac.ae
Signed-off-by: Takashi Iwai <tiwai@suse.de>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 sound/usb/usx2y/us144mkii_midi.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/sound/usb/usx2y/us144mkii_midi.c b/sound/usb/usx2y/us144mkii_midi.c
index 4871797b1670..15299c27dad8 100644
--- a/sound/usb/usx2y/us144mkii_midi.c
+++ b/sound/usb/usx2y/us144mkii_midi.c
@@ -252,7 +252,7 @@ static void tascam_midi_out_work_handler(struct work_struct *work)
 			bytes_to_send = snd_rawmidi_transmit(substream, buf, 8);
 
 			if (bytes_to_send <= 0)
-				break; /* No more data */
+				return; /* No more data */
 
 			if (bytes_to_send < 9)
 				memset(buf + bytes_to_send, 0xfd,
-- 
2.56.1



