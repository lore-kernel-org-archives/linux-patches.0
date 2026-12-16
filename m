Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797443147;
	b=IAVc3uMBQolkLonpL8bKBXhQfJTOVxYkduBB0/Dcrpy0IpO1EJo/7PrWn0pjIMO83uim
	 oB2DWInB2ph+qKJHT7R6Z/P7VQvzGwJOAOWki2wt8RTseNJsAo1cTG2VQ9tw3sZbALrq2
	 AEDOs51cCHU0osPIf+VcwIt0EJmYwktJvy5L7fZQ8eYVjIN8xTFTgfeihwyNrVZk5mMLH
	 6W8S3Q+xQ+PZ790Tq0MPxPaREG3h43OHSKq3I/N93csLUKDPw81+hDtvOsz0uWM0Mr/J1
	 pw/a2G5P9bfENqLHRdp3QMljKHzWtN7nnDOPImQTsj3Ddk/e0Z18aKPmiUV9jNRsIug==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797443147;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=/4pVhrZf0oRhgkd4UOuLYIT6DCDuyrx8tR9S7oS5JQk=;
	b=NBfZ6tKZvqsbRc6/qeoRwxiVHOUoNzfQJUKrFYyYFNdT3V01HZC2kGrHGfWcVebelrqV
	 zSL5zYnJ+uV7TMaw810uWmCQQ9hlSX6wqMk2ALiOrVFCChIO5Qd7B9bkuK/rmyjJYFYfl
	 c4tY5YR9hOE1RDDlfKY3Caemlge0/maou8u6ENPvdv2624aViT2MItr7ssNW4u43WEFcA
	 50QBBeLcfBazVyuLfN2LUJ9VbzI48J5O9RyXwBIlXTCMK+87/+mM/Do5xg39BYrHZxI3m
	 BBgMaNviS9tPRwBNKgcP4NifY7VXbBSnSYKhmdNhQZ9v/9ItqqcSSk0K3rQT7Fff9/w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=R3zG8jv5;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DCFE8606A31D;
	Wed, 16 Dec 2026 17:45:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=R3zG8jv5
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3C5021F00936;
	Wed, 16 Dec 2026 17:45:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797443147;
	bh=/4pVhrZf0oRhgkd4UOuLYIT6DCDuyrx8tR9S7oS5JQk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=R3zG8jv5gpnUvQUBZf0IAoPaaHRkGRks3JPBc1M+nffavv9ft99bp3zqAHBlF0B08
	 AjW5aptSGJgp8dJi9j2OGRT9GSlSe5nuKhCrVPlI5yuD675eDqOeBlAYNzs43dZi5F
	 MWss3fnaPZnuU5nflUazzFD21U4eqx9YbqEAiUcE=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Omar Ramadan <omar@blockcast.net>,
	Jakub Kicinski <kuba@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6 238/631] amt: require an exact IPv4-sized IFLA_AMT_{LOCAL,DISCOVERY}_IP
Date: Wed, 16 Dec 2026 15:46:54 +0100
Message-ID: <20261216145300.458391512@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145253.832805489@linuxfoundation.org>
References: <20261216145253.832805489@linuxfoundation.org>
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

6.6-stable review patch.  If anyone has any objections, please let me know.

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
index 6d115a20a1a0c..81a30a719c261 100644
--- a/drivers/net/amt.c
+++ b/drivers/net/amt.c
@@ -3145,9 +3145,9 @@ static const struct nla_policy amt_policy[IFLA_AMT_MAX + 1] = {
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



