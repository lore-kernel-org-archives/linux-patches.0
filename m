Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796381027;
	b=DLdwUucFjiuzphp3TcF0A2tGm8lHtcPa5dJ2Di0DPfcnFE4b5V81NQgZccqty91FxBLB
	 RsttzjNXS2PhBcViKPvAPBjZJ3FpRiR8S87cZGwSzCgRCb4+LWuaHIWn/C+8KR0dKSBAD
	 CWAKlcqwNre4oV7aex2I7hIsAgvxXAU6oWBcfEg3Tcyjb7ICSv9yEFjsh9HYJnr/wf90N
	 FgahXPgnbzhxdqYoMH7QPu6ac7X+kbqdigsXv9TWrBITkzoU05/eq8xGVtTyHhmVh1kUb
	 fEycjovszbR7KTIxS4DnmPJIBAb/uAfxfyTWvM6r9j4FoOgY9oB82BQ4qEJc64+4mWQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796381027;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=L63MTh7azWVEYgUELxrgeYbdSJ0oBJsN09i8UPEjmsw=;
	b=vT1QUM1sCTR7MbvfTu2SThtyyXuPv8vc8/6e7v/xV8cP35WeMJeIEB4Gck04/ugA1X7T
	 pIBfCwrGkkUXkGonyv7lTng5EFLvNV0ZDV2lbuwUzsvlBQ/2mtNq/BWiJZ2Tu3IqZSqaF
	 T9HTT1LjgkBpFw2Mxl3MzLkO7+G7QAgsZbx6+DSUeyVGiy31DL+c4gbpHCtIkGYVWqWrn
	 pKFWz1868QndygIkfVCMIOMeOlp+Q+tkqudA0g6yrTFGVrp8MZeI/+lORIIXwrRmFSH4k
	 PQDXD3NX078CoPkdKEl+D7nuOKDAPjDeNY/S38X2my+ohvEoN02HRFLZnheWVO4ta9w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=fq5kcY3V;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E3970606A330;
	Fri,  4 Dec 2026 10:43:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=fq5kcY3V
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 62A421F000CE;
	Fri,  4 Dec 2026 10:43:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796381026;
	bh=L63MTh7azWVEYgUELxrgeYbdSJ0oBJsN09i8UPEjmsw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=fq5kcY3VkFC5RYs4U2JBP4vpOxUtMOF90niloW3BFRmlicPOAeklaLJzdEpgCw6PH
	 dpaV01o84QQ+tGBW8fWJNr8GP7vv62ZIN1uWgmv1lOvTLZx5xzk7nyrCr3BgEkLjBJ
	 f4lkr5hd//3rAA2bP0MEK7T/lq30t+wuSfUF6/AE=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Vega <vega@nebusec.ai>,
	Luxing Yin <root@tr0jan.top>,
	Zihan Xi <zihanx@nebusec.ai>,
	Julian Anastasov <ja@ssi.bg>,
	Pablo Neira Ayuso <pablo@netfilter.org>
Subject: [PATCH 7.3 524/742] ipvs: reject FTP control ports as data ports
Date: Fri,  4 Dec 2026 19:06:28 +0900
Message-ID: <20261204100649.090882679@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100635.034361255@linuxfoundation.org>
References: <20261204100635.034361255@linuxfoundation.org>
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
@@ -62,6 +62,17 @@ static unsigned short ports[IP_VS_APP_MA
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
@@ -319,6 +330,10 @@ static int ip_vs_ftp_out(struct ip_vs_ap
 		return 1;
 	}
 
+	/* Do not redirect data to control ports */
+	if (!port || is_control_port(ntohs(port)))
+		return 0;
+
 	/* Now update or create a connection entry for it */
 	{
 		struct ip_vs_conn_param p;
@@ -529,6 +544,9 @@ static int ip_vs_ftp_in(struct ip_vs_app
 		return 1;
 	}
 
+	if (!port || is_control_port(ntohs(cp->vport) - 1))
+		return 0;
+
 	/* Passive mode off */
 	cp->app_data = (void *) IP_VS_FTP_ACTIVE;
 


