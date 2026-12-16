Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797444759;
	b=06BCfTF+iyQeE6HEMbQdO51D3FVHOnG/VjBN/9HP5pZozXXznHSLr72TDxsisETtCM7I
	 L7jswrx6scAQQ7aUdmL1Yzr/FfUkAW6vO3pDAYU94/Ar3fJuCt2SGcNt9O0PfsjRXk36n
	 Hms9j2zev6DyvSlLwDDFvEuoxXGrLUtyn8mwYoritpjftmjVp8PbClBvDxPRKn7tbSXNC
	 RPzRUNTEe73ov6prLu7qmGMgpPba24WsWdf+PfxOyo3x+srD3B1GUdQEfFPS2GtRMz15Q
	 49Tmup23SiuwOVUdcI/9KRNcoGmMLjkeKCXhBOYbcuVo8x0lyHrW7q4nXhhBhtGjVVA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797444759;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=fs/rKQ2A/aRYGrC1SJltFdRNO6XkaAvSGK8ag9YzWcA=;
	b=ugRyQ3rFmZdaeWInDVcGxR22rMvgW3O0YIedvQ84+Pf8Ccq9RQMTiwgfIJjxZXvpA7JV
	 ApSTRh0RvieXsZeCYDJDoKe2lYbm4er7T1atc/oan0/AeIN2YM/3Vm6rkBPl8M536btVy
	 WVcL5yIjuDQ35jWjGsldyfgE4MAQJoMdwdE12o8O5QmbUIeO36QM3YJbUNXZNHEEbgY6+
	 zNDB2P5UMVmNtr8RH5mI3rR6iR2xrlZBOumf9NYQ0fLxuwQvdfitiBh9cT+uxmJndieVr
	 64FArYBry+gn7lPVYJNg/pr/T1mL3OSv4BMZN/hBQW6STAn8Xeym9L40/vxpRsnRtlw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=w2pG1aRC;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D7DBF606A327;
	Wed, 16 Dec 2026 18:12:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=w2pG1aRC
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2F4811F00936;
	Wed, 16 Dec 2026 18:12:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797444759;
	bh=fs/rKQ2A/aRYGrC1SJltFdRNO6XkaAvSGK8ag9YzWcA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=w2pG1aRCoZSutFv+CakLEpRzzOTUOYWfOj4IE+d1WmKZf+/Fd1toodqe2XhrwenDs
	 P0g+NU1iDliywZZca3w4h8dFWGAVDAD0iLopVDkkXn+1Mkx0aGc6iZV1aKiz/nhiVl
	 vnF9sKGvkcHX2BMpmu75+eTSc5VjrwNd7HlFTKqg=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Omar Ramadan <omar@blockcast.net>,
	Jakub Kicinski <kuba@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1 221/540] amt: require an exact IPv4-sized IFLA_AMT_{LOCAL,DISCOVERY}_IP
Date: Wed, 16 Dec 2026 15:47:58 +0100
Message-ID: <20261216145252.281630653@linuxfoundation.org>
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



