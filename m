Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797436190;
	b=LtiC0n3CR+2e8hYc4DbXAQ6rTYLBiG3TE7yIjarqCMLeiIS0njsx9it+po1+tnLsozKG
	 UfSs48X1R1vZv8LqaKvdOLkebDr6N3jxdefqIti87C5fRKdid0bOBz3bIm3CyRa9y9vtQ
	 6AyROsoV9ZNvFQabNOIEiQrlNrr/3rKe7gPhYbvbvnwJig8dL+qlGI/YFHOBzPkoeJsO2
	 4xOsuEo8znjpZgD6p7/5FLm5mYMY2AmtQD8YtDnNLP++PwiwmBTGnKddcusQXiaYdhrf6
	 Pb8GRJruzZfYaowi7zSHQzZklUMlFabhUO0tO9KxlFq74C0RTddfA1WV06y2943Ls6w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797436190;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Zy8VyGcX360VJPxesj587/151iqtbk5q5p4FSahMRJU=;
	b=JV0tL7YCR0sEw5Nj+dFIKIwBZeOuTBk/bzqwcA0y4SQRTkXz38w8nLOrEghzJ3xjR4yF
	 jf3YaL3+60d958wDwdHT6JAyhemjifsjZmfDXADKFNxPJhTGwt5ztn8v0zY9f31XcVj1r
	 /XQKCoPfWsQuuNoMojUzJSaPzHa7k22aRyL46AAE59UNdOXjsBtOuviblViw4+KRCCjEw
	 AiN0YFjPz/AlpSqbB8dwiVmdlUJHfJGwXvbAF/rGdqC5t2VXo2vFgalUTPAkhCfullLPw
	 tsMtmhsDzLr1AuUTweXew3ukL9RCDYVrUyRnQEaW/4IHiruMW1TtnK4Z7Pbmjl3uWRw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="VrbpM/VP";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7EE84606A321;
	Wed, 16 Dec 2026 15:49:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=VrbpM/VP
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D42131F00936;
	Wed, 16 Dec 2026 15:49:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797436190;
	bh=Zy8VyGcX360VJPxesj587/151iqtbk5q5p4FSahMRJU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=VrbpM/VPyoDcewojCu67AxiQl8OtfK1ua3lmdqAzgC4g6SuGA0lAgPsvbs35FTY71
	 ToobNS/m8NW0PLziYLRU5RBSFhEdzOB3OjRvfeJqI5aLH6wjbUYqyQV6G8D6Z2GEjx
	 xeEALv1dJHMgKkuB0T0taWoZukTeb/xGck3iXWxo=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Johannes Berg <johannes.berg@intel.com>
Subject: [PATCH 7.3 0967/1124] wifi: mac80211: fix TPE in channel switch wrapper parsing
Date: Wed, 16 Dec 2026 15:51:48 +0100
Message-ID: <20261216145407.030556693@linuxfoundation.org>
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
@@ -688,9 +688,8 @@ _ieee802_11_parse_elems_full(struct ieee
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


