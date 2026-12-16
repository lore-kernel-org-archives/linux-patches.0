Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797433853;
	b=iXNTiLKQ/3+RE6G2kQD9RaDtTfpk5XCXgEfhmG+wwZKvZ9OTzhVqKDfF6ktUXnMrK02x
	 uz6IfetuXLoP1oEyYoGkZItlp/BdS+8jbBZ5gcjCk0B3sH+5AsNfwYxyWRax4W/mJVGT4
	 r2/dcz+QbdxVXQlpDiyMLNfNVhQBVUSw3J0yHGZjxNocTFovvsfMXZa+1IYu3cK6Ku4O6
	 gmPn88sWv8ZI+ZEh4v1NfP4WpdvHiJ88/CUpR4AaRG5PyCNy4xcrSXAFSRchnxYUcyaMn
	 uRlH5BcqqtnRVn8v4RhCiXNqt3aJUSooCyfnFObqah1I3uunmdtDQRXp/TFeomPsV8g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797433853;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ce5pkKSdeuJaKGB/B2igS3xoN0pXAWsKaRrMMlrDDIM=;
	b=yB97kow+eAiz8tmj2b9Z97IJPVAlru1wwrtQG1MH8I6hYjxQY69QYjqQslaukTdDY6Yo
	 0ACZqqzLrS7+mJyYKBq2uCioEkWmUi7ZzKCtWtc8it5g2MjNuhjPScTATvyVCngjpKxCQ
	 m8MQ5X2pRHl/zYQzM6QkgH4aANbImRfup1DvS3xxj0VbPTczyeIdo1N4eZE0SbPAGlNl3
	 gn5CAZ7BKC8hakGKqCslUnXKrpJG0GJwc1osvMnhUZJbwsQMgucY3z9BEzw1OkkhgHRew
	 o3XcTI+HuoSdNQsKUWunHpwcVrEZW657DeKMiDE4TYtARStjWah1tjGN7oWfzOMgkgQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=piPNaxCZ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9747A606A31D;
	Wed, 16 Dec 2026 15:10:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=piPNaxCZ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DF45E1F00936;
	Wed, 16 Dec 2026 15:10:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797433853;
	bh=ce5pkKSdeuJaKGB/B2igS3xoN0pXAWsKaRrMMlrDDIM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=piPNaxCZAqgb/RBWwZISa05TM+9jkhuHVCwBHwaCydNMZlB13Tu4NIpb+nuuQ1/fV
	 t0ezfFgqKMcLAFuo+2l8p8JcAZ+Nbw61KaRX581/luIwFdAOgzuQIFXmwFq3hC7DzK
	 n5pP09kpfD1DOcOntm59CBVEPM87Sgz55BlRkpS8=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Omar Ramadan <omar@blockcast.net>,
	Jakub Kicinski <kuba@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 0344/1124] amt: require an exact IPv4-sized IFLA_AMT_{LOCAL,DISCOVERY}_IP
Date: Wed, 16 Dec 2026 15:41:25 +0100
Message-ID: <20261216145351.052675825@linuxfoundation.org>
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
index 2ef1153563d2d..8c3f6521c5864 100644
--- a/drivers/net/amt.c
+++ b/drivers/net/amt.c
@@ -3348,9 +3348,9 @@ static const struct nla_policy amt_policy[IFLA_AMT_MAX + 1] = {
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



