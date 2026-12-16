Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797439788;
	b=rn/Y5FLye2zQtyQIDmCyTL+nVtkUP2KuGaV1XWBXp2BqKQIkdS4jJ8P3gTt3kEJi5yUX
	 cIsmHh6mhq5FudAoYlzAUABd8QdQAtmFOpeFzsgMncKcHJJDU6BfeaY1xtRPqAUKu2xIr
	 jZD9SHGu2oOkSt/nJM7/jOxmQn/qI157+Md3eAGfBDVzxDmTMrHxyW0CbKZ2bh9zLO+di
	 rVJ0VWslg3MIvpk9WSeksvsEZsjN/Xf0DwMCP6+HSJp0jpfR6cy5jQyAfZmVm/VoPzWVG
	 fqkxzmnhcqL/g/3x+WDodgPlSyWc4xvXnyyKYa9YfzfD7UEzjd2cjZQ2vNGJD1B4LKw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797439788;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=nQKlp5bKQn/QyAqaQ29gYqTMUQ01vRhmRHHEtfc1zR8=;
	b=S1PvvDoJF2sEUvFT0stOUgpTymxcUMbx5hgfU30f4gyqEVceM6nQvZAd+dQfzImuYYF5
	 lPHj5Hc9ht/5np5rDfFYRvj9h5sn0GGkD8a0FCx1zNpXqNFUh1y+EZqIUd6c30vjVyDJG
	 aIWZvgDJsFJp0lLKVxHwsghDg0GFCT83r7Lnat0QdzdcNhdF9HAs+Tv508cAT5NeMN28A
	 tOUEK5DzWvifa+f7y8IFxOEmHQH0YQk7u8DXerVVHqbHjzwpc8QBNMJdZDLvXxsvClx0m
	 GY/LZDxyg4oGbSl+ASBeCTZnFh28PK48+xGIPP/APWo1Yz4+1bycCGMugGiAf0/jrLQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="D/DCsGAn";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 552AE606A31D;
	Wed, 16 Dec 2026 16:49:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=D/DCsGAn
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A76161F01566;
	Wed, 16 Dec 2026 16:49:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797439788;
	bh=nQKlp5bKQn/QyAqaQ29gYqTMUQ01vRhmRHHEtfc1zR8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=D/DCsGAncYyw6nel1oCWvSpZlDj9DFLHJSJ04pOoJ7BpNP3C3MbV0qVgkjSfCwsJ7
	 nf78cNa27X6KjaPsSXzZesTJIMkSft6J9pOOH7EHrcuNTYtD8PU+JGyzrV6NO1Rvbn
	 3uwuHi66Iw4HsN9P6ncMdNov58pnXhpo0g20McI4=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Johannes Berg <johannes.berg@intel.com>
Subject: [PATCH 6.18 821/986] wifi: mac80211: fix TPE in channel switch wrapper parsing
Date: Wed, 16 Dec 2026 15:51:20 +0100
Message-ID: <20261216145348.600718043@linuxfoundation.org>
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

From: Johannes Berg <johannes.berg@intel.com>

commit d160663ca2fadfa0ffbb674f8b3141c064c1d546 upstream.

WLAN_EID_TX_POWER_ENVELOPE is a regular (non-extended) element,
but I accidentally used cfg80211_find_ext_elem for it, and it
should be a loop since multiple can be given. Fix both issues.

Link: https://patch.msgid.link/20260928193832.a3deb0415eaf.I8b07b323ba83173b570bc07ed61f4130b8aff04f@changeid
Signed-off-by: Johannes Berg <johannes.berg@intel.com>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 net/mac80211/parse.c |    5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

--- a/net/mac80211/parse.c
+++ b/net/mac80211/parse.c
@@ -626,9 +626,8 @@ _ieee802_11_parse_elems_full(struct ieee
 						IEEE80211_PARSE_ERR_BAD_ELEM_SIZE;
 			}
 
-			subelem = cfg80211_find_ext_elem(WLAN_EID_TX_POWER_ENVELOPE,
-							 pos, elen);
-			if (subelem)
+			for_each_element_id(subelem, WLAN_EID_TX_POWER_ENVELOPE,
+					    pos, elen)
 				ieee80211_parse_tpe(&elems->csa_tpe,
 						    subelem->data + 1,
 						    subelem->datalen - 1);


