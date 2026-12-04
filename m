Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796389352;
	b=O+suRhXGz3irACGjsjLMb6oyQq+frCLzyLETo42PkUH9eQnALvIwX1Twjy/oASW7C1+A
	 1xhEZK9K5nRDHLyJR29BoYMq4xbEqsh4AHC3FkWoVWh1hnqpgZn1pfkBa1KT+/jK2yxzQ
	 aEWC42u5YyEf0o/hAhV0JETc6D26O6vn5zdI7AzF5reepIeLrowFBTuNdFa4VKBBu2u4d
	 8bPq/SpWp5pX60NIxmChPjqjHGuJe8FoJxC9fZI1WJgxqE2ApwgPLw+mvpVCHg+huudAD
	 QUEg1UX0YxwO3Kl/Ka7jNuNkyIR/rl5Gy21PeA/UmdV92yaKveYwxilFQKoKEXuP4Sw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796389352;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=DviHbMFsggbSxUEt0btaLXr+uy7Fsn5BS2qpbpAr4BY=;
	b=qm+78r2psTzhUu2xpOVv1M/D592Zk+wDr3esHxpqvLueCfEFpiMQiX1kmbWuE9MFUMU5
	 C0/OsuGXsIzZbzbsxiipuFQ3vnTLzHlNVsAjQQf+1n35CAcVv12zma5+fB7Hw7V8Wxzgk
	 +SkSFdDe00mC/V2BMqOWPWcjyD+fWnMFbp+RCkRaCCu/76pu5kTsNDAvlwzFMRLJjI7LA
	 IMMoc0u4BsghD0npe1j0babnenzyqRMfPM1iiqtiTydb0D77knupSqjlqnf+ce5yvMN6J
	 eolAWfhvXFrhiErUroKUzQIoMXnZloOTpE2yBHv/qMsayWjmK1SRHgoXfAe9OoyEPzw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=kdbtfMpO;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BE975606A322;
	Fri,  4 Dec 2026 13:02:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=kdbtfMpO
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1D7291F0092C;
	Fri,  4 Dec 2026 13:02:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796389352;
	bh=DviHbMFsggbSxUEt0btaLXr+uy7Fsn5BS2qpbpAr4BY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=kdbtfMpOkbl23Igc3kbByJxMHscmY6iS182fSl/p+0u0xNcVcAgy952mzcP9QvwVx
	 nARPYzV2QtBVOOK/V80IgJpqPpV+7YztYTh/fL7D2qZUG54zF6djZ4IGaUPhYTmeFG
	 LPDK/1ogQvpKTpim8CXT7WEzpgHg07E6u21sjZvg=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Vega <vega@nebusec.ai>,
	Luxing Yin <root@tr0jan.top>,
	Zihan Xi <zihanx@nebusec.ai>,
	Julian Anastasov <ja@ssi.bg>,
	Pablo Neira Ayuso <pablo@netfilter.org>
Subject: [PATCH 6.1 0959/1059] ipvs: reject FTP control ports as data ports
Date: Fri,  4 Dec 2026 19:08:10 +0900
Message-ID: <20261204100708.859093843@linuxfoundation.org>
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

From: Zihan Xi <zihanx@nebusec.ai>

commit a107e150e105836bb5349cdee14541d4995009ea upstream.

The FTP helper must not treat a configured control port as a data port.
Accepting such a port can leave IPVS connections in a state that leads
to recursive expiration and kernel stack exhaustion.

Reject zero and configured control ports before creating passive data
connections. For active mode, reject a zero client port and a derived
data port that is itself a configured control port.

Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
Cc: stable@vger.kernel.org
Reported-by: Vega <vega@nebusec.ai>
Co-developed-by: Luxing Yin <root@tr0jan.top>
Signed-off-by: Luxing Yin <root@tr0jan.top>
Signed-off-by: Zihan Xi <zihanx@nebusec.ai>
Signed-off-by: Julian Anastasov <ja@ssi.bg>
Signed-off-by: Pablo Neira Ayuso <pablo@netfilter.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 net/netfilter/ipvs/ip_vs_ftp.c |   18 ++++++++++++++++++
 1 file changed, 18 insertions(+)

--- a/net/netfilter/ipvs/ip_vs_ftp.c
+++ b/net/netfilter/ipvs/ip_vs_ftp.c
@@ -63,6 +63,17 @@ static unsigned short ports[IP_VS_APP_MA
 module_param_array(ports, ushort, &ports_count, 0444);
 MODULE_PARM_DESC(ports, "Ports to monitor for FTP control commands");
 
+static bool is_control_port(u16 port)
+{
+	unsigned int i;
+
+	for (i = 0; i < ports_count; i++) {
+		if (ports[i] == port)
+			return true;
+	}
+	return false;
+}
+
 
 static char *ip_vs_ftp_data_ptr(struct sk_buff *skb, struct ip_vs_iphdr *ipvsh)
 {
@@ -320,6 +331,10 @@ static int ip_vs_ftp_out(struct ip_vs_ap
 		return 1;
 	}
 
+	/* Do not redirect data to control ports */
+	if (!port || is_control_port(ntohs(port)))
+		return 0;
+
 	/* Now update or create a connection entry for it */
 	{
 		struct ip_vs_conn_param p;
@@ -530,6 +545,9 @@ static int ip_vs_ftp_in(struct ip_vs_app
 		return 1;
 	}
 
+	if (!port || is_control_port(ntohs(cp->vport) - 1))
+		return 0;
+
 	/* Passive mode off */
 	cp->app_data = (void *) IP_VS_FTP_ACTIVE;
 


