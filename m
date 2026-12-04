Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796382483;
	b=E9pOMESJUWZdXbG9uN6ImQH5PgvBwtNq3KhaJ/z8D+M6wD2e8ZmAZiKbbY2bRWt8hsi7
	 fESDBlf/G7YGMkryJuC6R0jduwMBtkQLgVMQ+wgAmCqAv2dN2X6oE2uswmT6tgo+VovRL
	 QikLLf4rH8c0SqySu6FxkW7JR+tl+eSMktOotKBHZ6AUxA0Aqe1rEogtDrHBC6WGGea3q
	 ux2mUnXoBUj8UGc/gjpYGdC85bFrnP25N1tk/cC63PLI6WATsGtX0BAmwNWL8xfNPczO3
	 ae9AmpvcRuwTja/oAXrZxiFRM1liEuIw5GUKOwf1QoD5Mk7EGVc4YnAlWeI59fxkfkA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796382483;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=pBDnMXeJAWCIXhyaY1LBjTGuv1FwBc1dJR+CNMUn2VQ=;
	b=KN4UxR5HK/WymREz6FlIT0rS116rQ/CwaYqSrBSlgCzrQaD8WVXEOV7pZLfwztNxcF3j
	 ozYDTR4rA6i/VpBx8yQS624iQA4+2yyoHEGK2UHb07z0GAa0wSXxh1LpbX7s51DgOltNV
	 8xGXCAXgSvnXAb31bAU/xOO4/Ep8+OBvheisC5+OqreWHH/KdwMgT06X4DtzdKezYsc4J
	 bmNFHsu99WgDB2l8/qJvlcWS4ToC8H9o2+lAu92ebFYpsdZK6sHW+kclICgx7vgstSlxQ
	 z8vL22y3k1hJtPE/0fFg5r+odBVH1TMJh3OwyJAVgDVElWt4NNv38F7gdgZlqCA43wA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="H/dNDNpW";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D9B0C606A336;
	Fri,  4 Dec 2026 11:08:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=H/dNDNpW
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 55D2F1F000C2;
	Fri,  4 Dec 2026 11:08:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796382483;
	bh=pBDnMXeJAWCIXhyaY1LBjTGuv1FwBc1dJR+CNMUn2VQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=H/dNDNpWK3AYfEWmcRFDjmJv5E71RRttJQfPjx1o5tNFDSjCRbykiAyXNwcu2vbwU
	 29+0XlEvD+aFC+KtDgK4OBfM9ZumrwZBW2eh+66ku/8A2CmrZaYyhtJ/XnYlwqXHwm
	 9t3f50rkHJzPm4C4Z2B/Mv0hpKsD42zkkMaibhgM=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Julian Anastasov <ja@ssi.bg>,
	Axel Mierczuk <axel.mierczuk@1password.com>,
	Pablo Neira Ayuso <pablo@netfilter.org>
Subject: [PATCH 6.18 474/703] ipvs: validate cport in received sync records
Date: Fri,  4 Dec 2026 19:06:13 +0900
Message-ID: <20261204100640.400808482@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100627.522266145@linuxfoundation.org>
References: <20261204100627.522266145@linuxfoundation.org>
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

From: Axel Mierczuk <axel.mierczuk@1password.com>

commit 1d1e8bc81f790a48cd643b1b1762de43334d4f14 upstream.

Local templates have cport 0 and IP_VS_CONN_F_NO_CPORT clear, so
ip_vs_conn_in_get() cannot match them. A template received over the
unauthenticated sync protocol with a nonzero cport can reach the
protocol state machine. Before template state validation, this
could cause out-of-bounds reads, crashes and kernel data leaks.

Ordinary records with cport 0 and IP_VS_CONN_F_NO_CPORT clear, or
with a nonzero cport and IP_VS_CONN_F_NO_CPORT set, create connections
that incoming lookups cannot match. The latter also keeps the
cport-zero fallback in ip_vs_conn_in_get() enabled.

Reject all three cases. Continue accepting ordinary connections with
cport 0 and IP_VS_CONN_F_NO_CPORT. The companion commit f96e91748f63
("ipvs: filter some flags received in the backup server") rejects
template records carrying IP_VS_CONN_F_NO_CPORT.

Fixes: 87375ab47cd0 ("[IPVS]: ip_vs_ftp breaks connections using persistence")
Cc: stable@vger.kernel.org
Suggested-by: Julian Anastasov <ja@ssi.bg>
Signed-off-by: Axel Mierczuk <axel.mierczuk@1password.com>
Acked-by: Julian Anastasov <ja@ssi.bg>
Signed-off-by: Pablo Neira Ayuso <pablo@netfilter.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 net/netfilter/ipvs/ip_vs_sync.c |   19 +++++++++++++++++++
 1 file changed, 19 insertions(+)

--- a/net/netfilter/ipvs/ip_vs_sync.c
+++ b/net/netfilter/ipvs/ip_vs_sync.c
@@ -871,6 +871,25 @@ static void ip_vs_proc_conn(struct netns
 	struct ip_vs_dest *dest;
 	struct ip_vs_conn *cp;
 
+	/* Templates require cport 0. Ordinary connections require
+	 * NO_CPORT exactly when cport is 0.
+	 */
+	if (flags & IP_VS_CONN_F_TEMPLATE) {
+		if (param->cport) {
+			IP_VS_DBG(2, "BACKUP, template with cport dropped\n");
+			kfree(param->pe_data);
+			return;
+		}
+	} else if (!param->cport && !(flags & IP_VS_CONN_F_NO_CPORT)) {
+		IP_VS_DBG(2, "BACKUP, conn without cport dropped\n");
+		kfree(param->pe_data);
+		return;
+	} else if (param->cport && (flags & IP_VS_CONN_F_NO_CPORT)) {
+		IP_VS_DBG(2, "BACKUP, conn with cport and NO_CPORT dropped\n");
+		kfree(param->pe_data);
+		return;
+	}
+
 	if (!(flags & IP_VS_CONN_F_TEMPLATE)) {
 		cp = ip_vs_conn_in_get(param);
 		if (cp && ((cp->dport != dport) ||


