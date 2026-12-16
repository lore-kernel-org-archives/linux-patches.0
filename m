Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797438366;
	b=bctTQyomIgHUkyjSG+GksSs7wrKxDxWxS4tR6FC8765bo7bB9+Y/FCIxUDH0eEhqdLiO
	 WZXMrahTrbPVBL51d62RswKZcH4H46eQae79z8RXp6D/v4NfYiWJUHLYWjoeEOPG3LufM
	 +ahs5ddmItLDaxrWbFFmGwRJdEMICdWtTIuDfl2lsYw31OXCsQTI9LE/4rZYnTHegZ952
	 8J2OJKnAatLJqpabnOb5zkF/+bHekY73mDrinuHu0MNNL2rsohWPFvEhbnKeZwQlpahf3
	 LsdHzQqJ/RwV+ut0VDGC9Ju2qhjzdomVZrYXXYjtxsBn5gJ+yPKWG3d4+KNBbueQbMQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797438366;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=2aFDsBcJYbudbYqNikGa7EC4xxeVY1vafi6LJhj1TPU=;
	b=Ym2tpYfcpp0whOgyis/Axd1+E1b5haCGDuV5apyYZAX617HVGPyfgmfwMQkiCBwyZjE3
	 yxdelh89IsDyPN44naE3lEdmNMFeor1bdD/iduEr0M8VoDlTKv64C6GsUKHPXTrC8UORU
	 fVvIyMCJQ8boqOAXP6clwdEoxKr5HQTWj9cc2R0DKY4kdGaWQcH9mV0/Yg0RAOke2Yijz
	 mardWjas8gr1sap/zxA80SpycD1/EYWrlG8fCxR5YVIsFqWiv1708iLMDCt2Pna2IFh3X
	 PsNjFwTbHcPPcF0XXPpss64h3XPaZ227Aob0sK+4lD+HTvp8lXIrQZActUnrUOzA5FQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=o5h8x5nK;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3A3FB606A31D;
	Wed, 16 Dec 2026 16:26:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=o5h8x5nK
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9180B1F00936;
	Wed, 16 Dec 2026 16:26:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797438366;
	bh=2aFDsBcJYbudbYqNikGa7EC4xxeVY1vafi6LJhj1TPU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=o5h8x5nK6+QHu6vw/5AyZiC1K0mK9+me4ojt+Dhmpu5OM5PPGT4y84P3unOBlnTDc
	 an8XXhxAsH+reWiydvIXwP9gPrygrMeB8J7j9tEj9hzhkZJSYAbOL34/9b51TW2h79
	 YDUwyU0rV+6nA9Hua9NV+wRMY1ecdLVrk85SKbzw=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Omar Ramadan <omar@blockcast.net>,
	Jakub Kicinski <kuba@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 318/986] amt: require an exact IPv4-sized IFLA_AMT_{LOCAL,DISCOVERY}_IP
Date: Wed, 16 Dec 2026 15:42:57 +0100
Message-ID: <20261216145336.957336686@linuxfoundation.org>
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

From: Omar Ramadan <omar@blockcast.net>

[ Upstream commit 144183ab4b053460ccbe7ca462e1b0527a617cb7 ]

The netlink policy for IFLA_AMT_LOCAL_IP and IFLA_AMT_DISCOVERY_IP is an
untyped entry with .len set to the size of an IPv4 address, which netlink
validation treats as a minimum length only.  Any longer payload passes,
and nla_get_in_addr() then reads just its first four bytes: an iproute2
that puts a 16-byte IPv6 literal in one of these IPv4 attributes turns
"2001:db8::" into 32.1.13.184, and the device is created with an address
the user never asked for.

Use NLA_POLICY_EXACT_LEN(sizeof(__be32)) for both, so every payload that
is not exactly four bytes long is refused with a standard extack instead
of being truncated.  The range check this expands to fails the attribute
even under the liberal parsing rtnetlink applies to IFLA_INFO_DATA.
amt_get_size() and amt_fill_info() already emit exactly four bytes for
these attributes.  IFLA_AMT_REMOTE_IP is only ever reported, never read
from a request, so it is left unchanged.

Triggered while writing a selftest for the AMT IPv6 outer transport:
an iproute2 without the IPv6 attributes put all 16 bytes of
"discovery 2001:db8:a::2" into IFLA_AMT_DISCOVERY_IP. On a stock
kernel the command exited 0 with no error or warning, and the device
came up as an IPv4 gateway with discovery address 32.1.13.184, the
first four bytes. There is no oops or trace; the symptom is the
silently wrong address, which fooled the selftest's capability probe.

Fixes: b9022b53adad ("amt: add control plane of amt interface")
Signed-off-by: Omar Ramadan <omar@blockcast.net>
Link: https://patch.msgid.link/20261110210538.217936-5-omar@blockcast.net
Signed-off-by: Jakub Kicinski <kuba@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/net/amt.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/net/amt.c b/drivers/net/amt.c
index e577b205f37b1..9482083ab2793 100644
--- a/drivers/net/amt.c
+++ b/drivers/net/amt.c
@@ -3150,9 +3150,9 @@ static const struct nla_policy amt_policy[IFLA_AMT_MAX + 1] = {
 	[IFLA_AMT_RELAY_PORT]	= { .type = NLA_U16 },
 	[IFLA_AMT_GATEWAY_PORT]	= { .type = NLA_U16 },
 	[IFLA_AMT_LINK]		= { .type = NLA_U32 },
-	[IFLA_AMT_LOCAL_IP]	= { .len = sizeof_field(struct iphdr, daddr) },
+	[IFLA_AMT_LOCAL_IP]	= NLA_POLICY_EXACT_LEN(sizeof(__be32)),
 	[IFLA_AMT_REMOTE_IP]	= { .len = sizeof_field(struct iphdr, daddr) },
-	[IFLA_AMT_DISCOVERY_IP]	= { .len = sizeof_field(struct iphdr, daddr) },
+	[IFLA_AMT_DISCOVERY_IP]	= NLA_POLICY_EXACT_LEN(sizeof(__be32)),
 	[IFLA_AMT_MAX_TUNNELS]	= { .type = NLA_U32 },
 };
 
-- 
2.53.0



