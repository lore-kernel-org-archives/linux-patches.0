Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796386664;
	b=f9t2zl22bkaplU3Ey9cyxvf+vGYKmzwo7BLz++81qdkGzaxe6LFG3oxWjCasPCKb6qkK
	 O6rz43TgvvUIkMj2NqLHVJBx71HTiOO0wGMuQ6tiTanTrO5J0faIstqpnS/Xq8SFooElj
	 GnODypAFnKy9xHnudQAWLYzI07TEgEgNqV26fAUKen/V+kJBJuHP/Pu+FgHOHuFA0XHDx
	 LbedWdM/2xj3nxULIYiM/oKNks4gqHEYJsKYH0MM2V5dd6uRN3bM7bK4RdOvnCOCzbHcQ
	 eP8fuI+HcTQuHSIdYlZfM4OnX3gb3Hzxn3X2VB30gm8cZBM9+PELoAtHy9wlxfM2x3g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796386664;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=9clHf2jfQht423txe8M/EgvkkHoLgon32/ZdvikY7UM=;
	b=jqYYNk3UyINwM8ghCr7NC1XUabp4+Kba/WfUkXZv1LuaM++rJp9LYkC9hGK7eZHSTx28
	 jJv7ca1VSb7p4WlNOMfWiMQwvZCcmVEjA6sHZd/1/KhXvHtj9mp0IlKuQqD5kwstG/as1
	 SpLLAP9ECVMbsLKf9iEtanZvEfPSTdOh0rSqMD/FhaKIb8/5ZN3rAn5PWTuwDAJ+GiGY9
	 O1G1uul9D+WYLiVDZ10kwfeF2S4za00i9cT0bI0faJfD7q8lX2xk4ISyDt8L6EnoPKve8
	 7LcLYCyPWL2p0I1XGV9ma1H9k+9Risq8w8jd8/RS1gASsHvooxpFyKOhIF6K0I1ISFQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Y4xRhiR3;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4A510606A322;
	Fri,  4 Dec 2026 12:17:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Y4xRhiR3
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B9C501F000C2;
	Fri,  4 Dec 2026 12:17:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796386664;
	bh=9clHf2jfQht423txe8M/EgvkkHoLgon32/ZdvikY7UM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Y4xRhiR3NuTpUoRHuqh91HqLHnZ76W7PdP6M4QbMajBCh8T/SfVG3jqUy0PRCxO46
	 gfU9hA6pKZX1v/Qd4dTAtQxk0FMpkRf9dNY39/fsf5Ock4uhV++a9xYhyQGhI8J6Pe
	 /Upjo6iRP0UHRjExaKsuTXb5WYxS6xv0+cJlKgO0=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Vega <vega@nebusec.ai>,
	Luxing Yin <root@tr0jan.top>,
	Zihan Xi <zihanx@nebusec.ai>,
	Julian Anastasov <ja@ssi.bg>,
	Pablo Neira Ayuso <pablo@netfilter.org>
Subject: [PATCH 6.6 1059/1167] ipvs: reject FTP control ports as data ports
Date: Fri,  4 Dec 2026 19:08:06 +0900
Message-ID: <20261204100729.780499474@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100702.047403948@linuxfoundation.org>
References: <20261204100702.047403948@linuxfoundation.org>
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
 


