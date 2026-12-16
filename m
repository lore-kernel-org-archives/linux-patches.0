Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797434873;
	b=JcYEGFvcKByNVNFUp6Sr7j0glHwHsliD8JmWBv3YaDyvN6cwKpmKxxTYr4rQ8a/jZJC3
	 lx/QjvhC4gduqif/ipBpp6x9llFsATHMEQixklbvIqTPVnYbiF1vrcdNznHl+e5bRQET9
	 aMTSZYcBKCns80qCSx9z1JrLHvC362YKDuO1go5EnpT6Aa9kvnFU5MGriyDeyzG5GLk9p
	 veum2SPBBv4eh2N5MEgKc4KTLAhVhOecx4GfHW7y6mro8+4cR1BGtoxA0WJIuyocIB4sh
	 fkcqIZW1pcdDZOh2Fz+CxWizYrFQ4rhJ6y8+06sl+CmDYVDvWPCArRljnfWoyer19vg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797434873;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=whAuyRti1i1hCkkWcO9eeORH32QIsoUXigDMuxe8Ldo=;
	b=CITWcisM3dcxNxGTBS8I7IVL0v8HaIXh1zkorTPG8ZgNBF6UjylubcS9fEOouqQnhetn
	 G7EdBEexpw6eRjzvhqxz0QhNc3ZgSMDrFwsYi2Hs/Su2yZoaWnS2HWo4EFKzyNXBjJqkJ
	 WZx4gLCLytETsdxsdax4K01hoO8vgk7Xne5uPplWaVn8kiZT4Q7Ag1D47ZsqP25OnZ7j7
	 s+ASihlXIiD5lTT87jIBX/BUj6Yy5OZBuRJMZL+2OsrBwwxR7MKE5cpzSU8wdL+lPiOO0
	 YZXlSuC4NM+QfMOioMOppmyeiT1AZDf74RLJ65Tdwa0qsUwvpvI0eaaa1pPRRPHom+w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=b0fqYIzf;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ACF91606A31D;
	Wed, 16 Dec 2026 15:27:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=b0fqYIzf
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0D95B1F00936;
	Wed, 16 Dec 2026 15:27:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797434873;
	bh=whAuyRti1i1hCkkWcO9eeORH32QIsoUXigDMuxe8Ldo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=b0fqYIzfUlpySY+aRXb9SXf55CJMBhrngLpQsweO1YcZKJobWWAnD3lggNP2c0b84
	 494rlKX+R7/iq+v1aUKsJus0syYwrDovudRGbDqGV9tYISfx+pdHSis7Q6Z4CnVj+O
	 FiNG8gLksDskbuF4IfuYoEwcWtsJ/OmHfpYhbV2Y=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>,
	Takashi Iwai <tiwai@suse.de>
Subject: [PATCH 7.3 0500/1124] ALSA: us144mkii: Do not submit a MIDI URB when there is no data
Date: Wed, 16 Dec 2026 15:44:01 +0100
Message-ID: <20261216145355.006361219@linuxfoundation.org>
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
 sound/usb/usx2y/us144mkii_midi.c |    2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

--- a/sound/usb/usx2y/us144mkii_midi.c
+++ b/sound/usb/usx2y/us144mkii_midi.c
@@ -252,7 +252,7 @@ static void tascam_midi_out_work_handler
 			bytes_to_send = snd_rawmidi_transmit(substream, buf, 8);
 
 			if (bytes_to_send <= 0)
-				break; /* No more data */
+				return; /* No more data */
 
 			if (bytes_to_send < 9)
 				memset(buf + bytes_to_send, 0xfd,


