Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796383893;
	b=pXF+E1bhcb0ug4kfMDOFr3XtvCWT7XClvVqY8XZmzxGtqtHVIyaWiuynt5MBGN0OEvmv
	 VRN+Cx+7cjgSQ25oAt9SCNSsdpS2JXfGruPmZAtiXOOzN4JaoXTkw5z6LgzFYRRrIhDMQ
	 R+Z6VlrbYopBOq3GidjI7XE7tljl1IDnxy5loZLAOfcE4iMTyFUtX5QJ4ZxE3cEJZd05E
	 Sq4t46Cf8/xlMAqECdgHCOr/yZbSifcYKHxbSUe2r7L2KoIftwFoZU6o7r7i8MVck1W1l
	 BwtT4t45kjv11VUYioPTEKPpn2/FQIWm409eK0SAtPiImOVvo7S50yFP6BypqjJ2vSQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796383893;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=RBxCCU0JA5ptgZE6mu77Xp+sywf7u6b+3DrbekMgT68=;
	b=x0FQUTfIJNdMyNxOhx1lousanePYwSfssf85+d/G1igKrcRqUQZqIvkXU9ZItz2FSSap
	 yWpebuIgAyPDlY4aagIsjQTQz/OAMBNgofWdMSpDMVY3gCle2PgR6oYrpvDnu4KY5kE2t
	 zcfuCpa3iFM9yt6GGuNP1UqL9p7fjNFm82HqcJejc8n4Wg9FHwR1BseCGOCZsdZDNmSbl
	 EoqrOAz7CvSI8l1Aj35AQ3fbur0hUjzMJTg8q68p9g+mZbaRjuEeGc6jyPaar93Veie5y
	 3Vdu2O7f1GQMZDOpSdGpWLPppHfDTxZb9hiRr9LEILJ+WXCg1hSH48J3GKiz63EGr+A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=S6GLeckp;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CCC51606A6B8;
	Fri,  4 Dec 2026 11:31:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=S6GLeckp
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4C5711F00A2C;
	Fri,  4 Dec 2026 11:31:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796383893;
	bh=RBxCCU0JA5ptgZE6mu77Xp+sywf7u6b+3DrbekMgT68=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=S6GLeckpZq8420vTiyZk9V16NIJlFSxJLrfjf7MBtYtfDMZLb6me/VxtYQPtMjAfw
	 vmHZwx5WLZngBRE2ICjK2nNYb+NXoIQ7bRytXGeEkSwc1T/jD59hEbuNd9HJdMlQQH
	 olyXYxzCX05dsdOY198QsMRbm/q+XWEMAhL1HESY=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Vega <vega@nebusec.ai>,
	Luxing Yin <root@tr0jan.top>,
	Zihan Xi <zihanx@nebusec.ai>,
	Julian Anastasov <ja@ssi.bg>,
	Pablo Neira Ayuso <pablo@netfilter.org>
Subject: [PATCH 6.12 411/555] ipvs: reject FTP control ports as data ports
Date: Fri,  4 Dec 2026 19:07:34 +0900
Message-ID: <20261204100625.380109892@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100603.988357525@linuxfoundation.org>
References: <20261204100603.988357525@linuxfoundation.org>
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

6.12-stable review patch.  If anyone has any objections, please let me know.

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
 


