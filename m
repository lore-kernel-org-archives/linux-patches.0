Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797445322;
	b=bvkLIMG4nXQGfpshjBJ8FILJ8CNEAjPxZHEJb0asqdjmbS0sY4CRjpzBSeXqVP5UL/Ch
	 5fyHIvvA3ZWktr+a9fnduqhS6bnxaIKBoaRSdDSxOdQwELhWEyn+BsgYgL0NPCULS9JU7
	 od4shApNccvHsWLBpzlFrsK42J7bEKKiUa0mWkJPPYtiZNFkveVkFjWmqK7ibs78ypxI0
	 Cy/QoVu+AvJBlHADePjUpktTMvA/WUVgKE1O866uOLQdOoWqT6hlNPG8MK9lqnLkb8zV7
	 BOnDr7PeOUVKK26vbnj6UqsKRU9XqqhP3CbjFsPnRp9UHhQ3GsvvD4kK8OexVXFYJUQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797445322;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=6fBA8IOJ7p9wFKI+iVVPvy5vJq+tmO1AWE3YVIqcnWM=;
	b=pfXXNsuKXvaGgx84W1g2JcjKZqZgVJxXC0671HJ9q7ubqY7YMXkiuu3DDBVqXZ2yr87R
	 wT/Ho/9u8n1+ZVqNUhwU9Mntk+y0PiplNJuZUkV2fm1KgcqNHz+4P5iriT9zgsifhOg49
	 6aHeH8EmHSnmMVfakIsTHPLAhnYq8XbM6A3ApD2NJ+BZr92tHC6/l6tRNMrZyFmaGIdeo
	 li2kVCFSHLUs6GObgFKdZkan96cg7CDzd0mYKSkNT9f0GA345/WINwaZ9hybQJZVtwMe6
	 AZ8sWBgZM8IZQjqVWh+7V8GR5q0tViucHw8S0vHq75qPWI9s7EXVvxPv9SLibYPPwsQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=UzPBiU89;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 025ED606A31D;
	Wed, 16 Dec 2026 18:22:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=UzPBiU89
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5706E1F00936;
	Wed, 16 Dec 2026 18:22:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797445321;
	bh=6fBA8IOJ7p9wFKI+iVVPvy5vJq+tmO1AWE3YVIqcnWM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=UzPBiU89NFCNdh3rO0j8KVDTab8KGUMd6xWQJ68fz5gNaGqTfY/zSY4mVWBTSKAtJ
	 utB0vCyqgM7vIkS5h3us97O2do7F5dmQJFjnyoreqe16NvqJvpo7bZZZemRfIzeeoJ
	 6Dgm0DZ8/q4fYpDEi4X8M6zSBIclCDl7cHi65i3A=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Kyle Farrell <kaf@nwlink.com>,
	stable <stable@kernel.org>,
	Neill Kapron <nkapron@google.com>
Subject: [PATCH 6.1 420/540] usb: gadget: f_uac2: prevent invalid bInterval auto-selection
Date: Wed, 16 Dec 2026 15:51:17 +0100
Message-ID: <20261216145257.925504298@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145245.998752809@linuxfoundation.org>
References: <20261216145245.998752809@linuxfoundation.org>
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

From: Kyle Farrell <kaf@nwlink.com>

commit d44e9ddadf4ef9a8ee72da8350d3f3cdef1830b0 upstream.

When p_hs_bint or c_hs_bint is 0, the driver selects the largest
bInterval from 4 down to 1 for which the required bandwidth fits the
maximum packet size. The original implementation intends to keep
bInterval at 1 when required bandwidth exceeds the single-packet maximum,
but the search loop instead decrements bInterval to 0 in that case.

A bInterval of 0 is invalid for an isochronous endpoint. A Linux host
reports it and substitutes a default:

  usb 3-8: ... endpoint 0x1 has an invalid bInterval 0, changing to 7

Stop the search at bInterval=1. Maintain existing clamping of
wMaxPacketSize and warning about possible data loss when the required
bandwidth cannot be accommodated.

Fixes: 355a05dc8367 ("usb: gadget: f_uac2: Optionally determine bInterval for HS and SS")
Signed-off-by: Kyle Farrell <kaf@nwlink.com>
Cc: stable <stable@kernel.org>
Reviewed-by: Neill Kapron <nkapron@google.com>
Link: https://patch.msgid.link/20261028222800.782988-1-kaf@nwlink.com
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/usb/gadget/function/f_uac2.c |    6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

--- a/drivers/usb/gadget/function/f_uac2.c
+++ b/drivers/usb/gadget/function/f_uac2.c
@@ -741,11 +741,11 @@ static int set_ep_max_packet_size_bint(s
 			bint = opts_bint;
 			max_size_bw = get_max_bw_for_bint(uac2_opts, bint, 8000, is_playback);
 		} else {
-			/* checking bInterval from 4 to 1 whether the required bandwidth fits */
-			for (bint = 4; bint > 0; --bint) {
+			/* select the largest bInterval that fits, or 1 if none fit */
+			for (bint = 4; ; --bint) {
 				max_size_bw = get_max_bw_for_bint(
 					uac2_opts, bint, 8000, is_playback);
-				if (max_size_bw <= max_size_ep)
+				if (max_size_bw <= max_size_ep || bint == 1)
 					break;
 			}
 		}


