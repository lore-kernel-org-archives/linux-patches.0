Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797442366;
	b=VpzUsM9XRT+uf6AWB+Gsb3ZjiAc4b6INb4gRghywyCy7NOR2XMLAHFR1iLLwckWFMhse
	 XAdQ2ScEIyBKhz7wvwefND+1SDInP4Or2x2FSsiwu39wtePxdyPyb0rENnFUZnk3l+R5z
	 K2otpD+TVlWV27VKuj1uj2nCfmVUw+/m5xrkwEXxCszOBrfmkSr60+GUBqG1hAT3tHwrR
	 lT4JWMuTh1iUVwiAElRJQrsXF5lx3FNUfL9nR+wJIZrXJGnshKocOhYtK13kpOG6ex43n
	 G0cV1TYapeCsCsA4M5OgHjHfF5ebqRgO956Nf1EI4u+rFxHoBrPR4qbYcYgInOgGl9g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797442366;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Xk9T5WZaJunoPxxkuWYsEbWkWqgiMItQenJLmpGg6EI=;
	b=3+eCYeXV2x/Z8MDcM1b8ZinjBazO7xnok6Ljv9yQ7YBm6xVOFqyK3mNnE/vYEGMfCSJS
	 I1ECPLX8pKdnlIwuLxj8S5ejXNEE391XTuDcFtrG7arus5+3Z1KfcgMSpOHMVzNHMui3+
	 XL6A72pZ586lvJAqN2W+0ofplKKCaqRwXTiMBqbzxYqatJIWAtxER6wpQi36qLUDmnIOC
	 QT7Lav4A6MGqlmIf81pet5rI6mPAqAXLBnLUmfUY1yxwulAnk6O+6rGAE+tLRgQAd3fmL
	 8VRgd9IdyZBdJKoWIZquU2hPoputM42x2lWxoKXoEajc7KVekOhtgZQZTSlr4H4KQ+g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=XVsBNmVb;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 00236606A31D;
	Wed, 16 Dec 2026 17:32:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=XVsBNmVb
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4BD881F00936;
	Wed, 16 Dec 2026 17:32:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797442365;
	bh=Xk9T5WZaJunoPxxkuWYsEbWkWqgiMItQenJLmpGg6EI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=XVsBNmVbh/Hee/eKL2BoKKrm3zxFHjGmXdipkLXvsp9htRuFvsUrVxIt4Dc8ftain
	 9/s7TZpqAB+xm0LnNJvIQ+s6wq10QUvg5JO51KuJgGfukmozkbozjTXtW60Zmmy+bj
	 NMKvRP6W+Idd+3QyR0kaDBO/j4cvAu1Yc1HKJkRs=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Zhao Li <enderaoelyther@gmail.com>,
	Johannes Berg <johannes.berg@intel.com>
Subject: [PATCH 6.12 711/747] wifi: mac80211: parse wrapper TPE elements without an extension offset
Date: Wed, 16 Dec 2026 15:53:01 +0100
Message-ID: <20261216145324.407281913@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145305.510565757@linuxfoundation.org>
References: <20261216145305.510565757@linuxfoundation.org>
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

6.12-stable review patch.  If anyone has any objections, please let me know.

------------------

From: Zhao Li <enderaoelyther@gmail.com>

commit 14ab0b8767778b8f6a277a5f21d1d7a0e5184fe0 upstream.

Commit d160663ca2fa ("wifi: mac80211: fix TPE in channel switch wrapper
parsing") replaced cfg80211_find_ext_elem() with for_each_element_id() for
Transmit Power Envelope elements inside a Channel Switch Wrapper, but kept
the offset that skipped the Extension ID. The parser now drops the first
byte of each element and misreads the rest.

ieee80211_parse_tpe() takes a u8 length, so for a zero-length element
0 - 1 wraps around to 255 and the parser reads past the element. Received
beacons are parsed this way when the BSS table is updated, with or without
a connection, so a frame sent over the air can trigger it.

Pass the element body and length unchanged, as for a top-level Transmit
Power Envelope element.

AI assistance was used.

Fixes: d160663ca2fa ("wifi: mac80211: fix TPE in channel switch wrapper parsing")
Cc: stable@vger.kernel.org
Signed-off-by: Zhao Li <enderaoelyther@gmail.com>
Link: https://patch.msgid.link/20261115155000.82185-1-enderaoelyther@gmail.com
Signed-off-by: Johannes Berg <johannes.berg@intel.com>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 net/mac80211/parse.c |    4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

--- a/net/mac80211/parse.c
+++ b/net/mac80211/parse.c
@@ -629,8 +629,8 @@ _ieee802_11_parse_elems_full(struct ieee
 			for_each_element_id(subelem, WLAN_EID_TX_POWER_ENVELOPE,
 					    pos, elen)
 				ieee80211_parse_tpe(&elems->csa_tpe,
-						    subelem->data + 1,
-						    subelem->datalen - 1);
+						    subelem->data,
+						    subelem->datalen);
 			break;
 		case WLAN_EID_COUNTRY:
 			elems->country_elem = pos;


