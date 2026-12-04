Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796389355;
	b=cdSjrSuLnDrOqnceoO5g4WN/f/O+dUbWQV8cwHsbGDWt/LyyN5imcdtwl8b/6mZvHXCr
	 Psnv7oJVDMVV5ELGxfmT8cAfvwdXAYcUn4sGUCrHTe+zDNS+h4lOJ+3h62jmEMvISvQqu
	 2HjUTHJPLpxVWitrMhAFStEn7gjCr2gx3CDRBL+3h9tICKj7lcPiJy0qHM6qTy/nRgJrC
	 YVUvBERC7Cp19RRbapn6Jk8m8H1DhGQgf7urZqDLi5czWBp36iZya+sh1ar5ce/8UnLZ8
	 ohu5riwYpqTfJM7BUboFdcInXKoPLLL+zAuAjfpDxrXvImLb5Qws4OvsFHqYrFtHVJg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796389355;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=/5ej8lNaplCX63HVtTseqNbkbV3JJEFXXNHja5t/s/Y=;
	b=cG+8wEBaVLuZwCryym3QYgc5Uh+ZBmp9e+QBKmwAVWC2Yi4pL/xWFqMntjHnYUVFAXNI
	 eE9L7UdY3f2X31PeK8dg0ES7fdM2Ovy9Jct9SlMKphSC6UzGlfcmqMF8+Vb3DZURM603J
	 nU+zf70IfUFrH0jCn0/r9i/TaF4aV6+vho5U7IFhIlHL94ADn2wtMku5I/KZUMR8RHaUh
	 iSuFcW4tJpjyxsBM1nTUUU2REEpTEV9Vp1jcys4MEzEtVZLwkeZXf5k/LlGDtRmHZYRFm
	 Yh0BHy4o560qee+Y2MqaAyc8mm74Hx5vwCuoCH8DB4z0oHpAEX1QV1GG7gB/nKdWg9w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=aFDmhmu0;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C356F606A32C;
	Fri,  4 Dec 2026 13:02:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=aFDmhmu0
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AB0A31F00933;
	Fri,  4 Dec 2026 13:02:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796389355;
	bh=/5ej8lNaplCX63HVtTseqNbkbV3JJEFXXNHja5t/s/Y=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=aFDmhmu0xSEDbjbqtrgsppPqKw1u0noDVoaD+IaACF30JfvNlP7W7urf6ZpknA1re
	 TM5vMrBqYtYRo2xiB8b++oWCXnCWHVZIYAi12+OGbnGZ8NWKKaMvsO4CrK2INvDV2b
	 PVTaTLM7aBZkhI0fAMz0RogIbxPUakrhInLsLUMY=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Julian Anastasov <ja@ssi.bg>,
	Axel Mierczuk <axel.mierczuk@1password.com>,
	Pablo Neira Ayuso <pablo@netfilter.org>
Subject: [PATCH 6.1 0960/1059] ipvs: validate cport in received sync records
Date: Fri,  4 Dec 2026 19:08:11 +0900
Message-ID: <20261204100708.884030978@linuxfoundation.org>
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


