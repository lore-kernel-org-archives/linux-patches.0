Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797442246;
	b=hc+QK6+lSELVj4BuX58d9MR26DebpcgckVbKKEj8nMYh9MKhr2FLjq0AIrAk41CANDoM
	 znh5ccg09giTJT9Of1Ve9HhSm6iSfo/xDpI/Dxr/P2EDQvjr4pY26pxyE3C31u8TJ0oLY
	 Ci/6O8i8O0ydtYi1B+PFZi1nOQPl7nhJLHkVoHRV13lGZ9PBWb9RGVWTzxiJzLUXhVw+D
	 ukk6KfxT68Utk65DwtYZ7GBb7zN8eBUgOve+cWDeedcmqqLQSPMwKlSE2XY8bYWgz0uq7
	 F+cENDQX+XJ7KUtgrfUaT/fRMn1EDmm5MbKoWpehmYnxUsXqn3PJNmNUt1YnmnwwMpw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797442246;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=PNm/jUcxSJyhHkgc7QKPabFQeO0qXCY54tIzttewAwg=;
	b=QL/RxLMyQnZ4f0nqiIUf/DEw2oyD8zb1jQftgNYX0tlI2Se+5nedB615PItJnUwKRDbV
	 5FqHzj+C8DY3ZSo+gSVfhykZFEvlHQLuoAbyHmaDgGCtOyNBK6IWXPCjZ9k1MQg9LoO8o
	 6He3BTmdUojN9tu8J1nQng9DQwdDy98XZW9wZEIwCCVLrSKjEOOdD0+x7Q85qDfMLjn0I
	 pwjgzp9CiXPtlUrP1A6O3dScuMZ4ZGZmeTGWRnGQwjzhC/SYj5ocB9AGqD9GjW8hXFzZS
	 Z2YKLnT4DC0kl2k1ZGEhc+uyQHw+MPLUD3/1oAvDn/FiK5gWacqbvlP2JXeaavLZ6JQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=U2TtGqnT;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1C86C606A322;
	Wed, 16 Dec 2026 17:30:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=U2TtGqnT
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 71B2C1F00936;
	Wed, 16 Dec 2026 17:30:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797442246;
	bh=PNm/jUcxSJyhHkgc7QKPabFQeO0qXCY54tIzttewAwg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=U2TtGqnTlxAz+/5eIXJl22tn96L+rMny6+dAeGwFjA1PB2PRbbN2MA9ff4eWqWbLl
	 1ZPy+nZfNU63NSZNR7NnU+hBwvRrfLyjEhxMdt4lNBiFaBo7wxThi91bh0s38BZuAn
	 o8Olh3RsMLrNMnqCuSVjURaAw07ToIAN07RK1ZWE=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Johannes Berg <johannes.berg@intel.com>
Subject: [PATCH 6.12 710/747] wifi: mac80211: fix TPE in channel switch wrapper parsing
Date: Wed, 16 Dec 2026 15:53:00 +0100
Message-ID: <20261216145324.381906957@linuxfoundation.org>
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


