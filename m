Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797444410;
	b=qnW8p8zeEggEbSXDInQTBQc/w3h8+knvO4hfA406TAMU9Zzkm0okLJxh8fewzm2MZzbH
	 1xbDsSKn9hIRNYqbnH6oyYp5E2R+3Zr6Y8YRFkIBBGHEbkPxj2QAV0BNKu7J3I+dnRrez
	 oHaKoc8Ddbm4ExZreBLgpgWDQidEuYazQ3W8Z+BCMKQ7i0yOQVtPMCvyRyxHzC51X89Xc
	 KohKHeBnQryU+srz5sWpKHJQExDuyZv328PFE09Q1VbFJp+08wirpMF+MN3v7DCpSYQ48
	 oI63DrRiMO7y3Nj5pyYUuAXmyX15dAkePnBkSkTqqBK06SR8m1U71DIS5wPsfv2U+rg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797444410;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=djMiIs+hQcZeRWyIW5R+NuHtxUFBO0NunRFKxDIrFWk=;
	b=zzYi70t31865x2VdxuGSO9P3AajBJ6a4+CdAzMWD8Nkrfdv91WXWRVTSLutbn7e7B0KZ
	 yRYai1iNJMK1bkk5Voj8DYNS0eFE5xYy1x5tDfTbHH8bprUfyM95WOYGpC/Ut8AF3tvCI
	 QLNDwC2yQXYyyXwu1jGVV78xfCZgB7ZG60mPnHqpQzluJ+btzIjOlhCp1Y/26jeynAVB9
	 KMRIwQdpfwI79QPUg+XZegI254OPL1h5eipXLv0vOl86YGUilIrHfVWObyZYsLs1K5bf1
	 KbF+/AAev83tx0u4JU/HoW0EgI1+JyOec0OyyG/9WripzBUgFnI/xX2OtKm2oGAKUFg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=AUhGXrLM;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AF900606A697;
	Wed, 16 Dec 2026 18:06:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=AUhGXrLM
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 062FC1F00936;
	Wed, 16 Dec 2026 18:06:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797444410;
	bh=djMiIs+hQcZeRWyIW5R+NuHtxUFBO0NunRFKxDIrFWk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=AUhGXrLMttLcN8lxoj4ESSlwFx823Z9W/6WhGFG5417lfLsEVYsdrXe0KpZ3txvfw
	 ZRY9Rw7582jn2GS618+mYf8wlDr10jvSQVxO5dX9rG8a2M5ESGyHVD520i/YHDlrgg
	 7cqC0mYTfHuVEC/FLROvcVCLIlALBFu5Bp10YkR0=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Ido Schimmel <idosch@nvidia.com>,
	Kyuwon Cho <kyuwoncho18@gmail.com>,
	Willem de Bruijn <willemb@google.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1 099/540] ip_gre: clear the optional GRE fields in ipgre_header()
Date: Wed, 16 Dec 2026 15:45:56 +0100
Message-ID: <20261216145248.808951919@linuxfoundation.org>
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

From: Kyuwon Cho <kyuwoncho18@gmail.com>

[ Upstream commit 480e4c7108fbb9f6487ccaf7d3ca1b7cbfbb3224 ]

ipgre_header() pushes the outer IPv4 header and t->hlen bytes of GRE
header, but fills in only the IPv4 header and the base GRE header. When
the tunnel sends a checksum, a key or a sequence number, those fields
keep whatever was in the skb's headroom, and a packet socket bound to
the device copies them to user space.

Clear the whole header before filling it in.

Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
Suggested-by: Ido Schimmel <idosch@nvidia.com>
Assisted-by: Claude:claude-opus-5-5
Signed-off-by: Kyuwon Cho <kyuwoncho18@gmail.com>
Link: https://patch.msgid.link/f47cbe20b0581760174e281f0b457d2cd8f57337.1795755931.git.kyuwoncho18@gmail.com
Reviewed-by: Ido Schimmel <idosch@nvidia.com>
Signed-off-by: Willem de Bruijn <willemb@google.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 net/ipv4/ip_gre.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/net/ipv4/ip_gre.c b/net/ipv4/ip_gre.c
index c10b77afb4804..11c65aacc33f8 100644
--- a/net/ipv4/ip_gre.c
+++ b/net/ipv4/ip_gre.c
@@ -865,6 +865,7 @@ static int ipgre_header(struct sk_buff *skb, struct net_device *dev,
 		return -needed;
 
 	iph = skb_push(skb, needed);
+	memset(iph, 0, needed);
 	greh = (struct gre_base_hdr *)(iph+1);
 	greh->flags = gre_tnl_flags_to_gre_flags(t->parms.o_flags);
 	greh->protocol = htons(type);
-- 
2.53.0



