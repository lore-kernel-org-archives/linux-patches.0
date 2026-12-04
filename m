Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796387296;
	b=HlDfasI0PHezbxjOQ/qLZU3l7hQrVpMoktMySDG3irMdQlGTtx8/ohxiqW8HEUgRjijS
	 vHnSR4MjQuAkHSNmS144wW9cVDq6tRBBWtTz+weMgHorS4uj7mItMmaLkkKTSmxzvCU8n
	 cHgFNaU23xFho0npntiXEYCxUxMMq+YAErCABudFsQAgNJf1nqK+TfYmiH1xIPrFhFE7p
	 SWgI+SwZ7JaBaBV+SUY33rd51uau3gtI1whZodAAa9InCEaHipxiHz6QpesEPrX0vF3pI
	 JM/J/Jn/ZsJ+jfrQGHFcg26cvSBk0o18IPq6esJItrJVmCEVApVJmpMIelET5QfR43Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796387296;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=tEzycQMuuior1ZUvxbVjSOyWdkPGOzbx8oA4LIK3RvQ=;
	b=jzONIw1DT3G2AiKxqdhQ0EBzw3GPn3fyNO1LJD9kdNwUblbOqBQVlrUKWuyRCxGyE1N1
	 5Fz9eQbRcxLH5EH4kg4mpwI156BoYVj5vi9ncn573J3AgX90kI1VlZUatYXx4+NG9QyWF
	 oxyv9onOCX2QUoEaShMp7EuWW9kff9rFCPV267aiMYfh5j73OwAdpOyenHdIuhBuEiuAj
	 lFGR2KT/p238Ia1PPJXyYGCVVGU5CGbgj8IR9WmnPu0LubNQMWkIRpa7iPOYDdjbfhrx3
	 jbzXPNa1uZnvAp1VDcLEH/SHNiWGu9zWKBwCzFxNLcc2LsQCHtobsTodr+J4dOFz/6A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=mB+biIut;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 929A8606A322;
	Fri,  4 Dec 2026 12:28:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=mB+biIut
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0C2BA1F000C2;
	Fri,  4 Dec 2026 12:28:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796387296;
	bh=tEzycQMuuior1ZUvxbVjSOyWdkPGOzbx8oA4LIK3RvQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=mB+biIutITdXoAKHeu3icELZrYssAnpdn+yU3afU7u1yWFftToJS22LTTo/g7wTgr
	 WTl1xuAUeJStCf6vTu7ObLvJoBx6dK8vEssHwnYoj+N1GZ+/7SdgUDz4T2g2RipDFa
	 4ub8QHmWaegU/kjWqO4mbtdgEo3ss6t7MZFKFVOw=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Kyle Zeng <kylebot@openai.com>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1 0184/1059] fou: gue: check IP version of held packets for direct IP encapsulation
Date: Fri,  4 Dec 2026 18:55:15 +0900
Message-ID: <20261204100649.046685356@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100643.980430235@linuxfoundation.org>
References: <20261204100643.980430235@linuxfoundation.org>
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

From: Eric Dumazet <edumazet@kernel.org>

[ Upstream commit c59f004734a2a7c0e427011db13aca524e781498 ]

For GUE version 0, gue_gro_receive() compares the base GUE header and
its optional fields with every held packet. For GUE version 1 (direct
IP encapsulation), it skips this comparison and selects the next GRO
handler only from the IP version of the incoming packet.

A held version 0 GUE packet from the same outer flow therefore stays
eligible. For example, a GUE/IPv4/UDP packet can be aggregated with a
direct IPv4/TCP packet, and inet_gro_receive() then parses the held
packet's GUE header as an IPv4 header.

Clear same_flow for held packets whose first nibble does not match the
incoming IP version. A valid version 0 GUE header always has a first
nibble between 0 and 3, so this also separates the two GUE formats.
The reverse case is already handled: the version 0 path compares the
whole base GUE header, including the version bits.

Fixes: c1e48af7960e ("gue: Implement direction IP encapsulation")
Reported-by: Kyle Zeng <kylebot@openai.com>
Signed-off-by: Eric Dumazet <edumazet@kernel.org>
Link: https://patch.msgid.link/20261106195615.2498766-1-edumazet@kernel.org
Signed-off-by: Jakub Kicinski <kuba@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 net/ipv4/fou_core.c | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/net/ipv4/fou_core.c b/net/ipv4/fou_core.c
index a28084603ba8f..3c42ebed7a963 100644
--- a/net/ipv4/fou_core.c
+++ b/net/ipv4/fou_core.c
@@ -365,6 +365,18 @@ static struct sk_buff *gue_gro_receive(struct sock *sk,
 		default:
 			goto out;
 		}
+
+		/* Match the encapsulation format and IP version. */
+		list_for_each_entry(p, head, list) {
+			const struct iphdr *iph2;
+
+			if (!NAPI_GRO_CB(p)->same_flow)
+				continue;
+
+			iph2 = (const struct iphdr *)(p->data + off);
+			if (iph2->version != ((struct iphdr *)guehdr)->version)
+				NAPI_GRO_CB(p)->same_flow = 0;
+		}
 		goto next_proto;
 	default:
 		goto out;
-- 
2.53.0



