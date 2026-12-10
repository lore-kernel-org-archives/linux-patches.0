Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796911334;
	b=RDswVJUDmmjT4IxG5aj9UqsDKflzszt7k8hxD0E4n+h0i7l1LwkjCsg6TslRgyE6idvX
	 2ejFuyOiA4XipInwS4qtmuouzqql5BzrANYK6D/TphfLAKCcKlHXlB7Msd2r8Bg3QcHXT
	 LDq42MH8a4NuBs3ZR42pM3q/6DD3zm3yTUOs9N+E93IPDYNGt3fLyqe+Q+h1MDTUjWoW8
	 gPmemOTg/lfvF0aZ37suP2orcJkRjoeyGDovXoKJPWpvBSSBw4mKLXVdwvykYmYL8cRBG
	 BFDTKsXPu29VqHZRM/rURr0f8ei4djMd5uBICFAQAHoyzFfKAHBn/97Fyhf2gClvHkQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796911334;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=XwATn2THeqbk5RBK5hOWluWgl2oofNR/1mwPYcY8Vis=;
	b=Eb1wKwyB4RlM5kaxCLMhW97Zw8wRHkORjl9urFSqkxN4O1YKqD/DJXbHkKjhU46BJvmw
	 0BSdztol33TGdaHQqzOH7BLBX+1mpDkGahhHKTaCRtQcK6SjW4TssEW7nRWXCiAq9z/yY
	 BsN/IAem6uu5IdriSYWQyKhW8dGwPNs/e/YknED8mzR/JiSSZiqgm0hSkbUe4qvW80bxn
	 Ex6ezhuxCJRxCYiDqR2QM309iSsixaA5I9s0ry//rDoVToQa3BhwaXNGTWua+1hl6XTtV
	 jAPRU1vAEd2r75k/IN1BU/4d/cUyh0IqSBvkfE3LC85y3Q3fKOYo+2zJpCc3zaLgwow==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=CBUeYIwL;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 121C3606A31A;
	Thu, 10 Dec 2026 14:02:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=CBUeYIwL
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5F01B1F0092B;
	Thu, 10 Dec 2026 14:02:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796911333;
	bh=XwATn2THeqbk5RBK5hOWluWgl2oofNR/1mwPYcY8Vis=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=CBUeYIwLepmvzfc9qg30jox3j+K9PyeTiC7th78mov48SpNSDkIqHS1Cc+Af8iwCT
	 TJbysqf1GGJFtK1cgFttMYH0hGD/ea2EgTnlhrm+R7UP/WRgMhYCfSrbmHbI2Fftri
	 FWxuzlYPNvLLb5BG7mmp58hY+1TAdEabGxJr4Ggk=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Vega <vega@nebusec.ai>,
	Zhiling Zou <zhilinz@nebusec.ai>,
	Pablo Neira Ayuso <pablo@netfilter.org>
Subject: [PATCH 7.3 429/509] netfilter: xt_IDLETIMER: restrict to init_net
Date: Thu, 10 Dec 2026 14:39:36 +0100
Message-ID: <20261210134034.743045203@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134023.226654407@linuxfoundation.org>
References: <20261210134023.226654407@linuxfoundation.org>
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

From: Zhiling Zou <zhilinz@nebusec.ai>

commit 9f841ee30156dbfa9c3f4430be49c0ec4a5da6b0 upstream.

IDLETIMER keeps its timer registry, reference counts, and sysfs files in
module-global state, while Xtables invokes checkentry and destroy for
rules in individual network namespaces. A matching label from another
namespace can therefore reuse and control an existing timer.

The sysfs interface is global and cannot represent per-namespace labels
with the current target design. Reject IDLETIMER rules outside init_net
so that global state stays in the namespace it was built for.

Fixes: 0902b469bd25 ("netfilter: xtables: idletimer target implementation")
Cc: stable@vger.kernel.org
Reported-by: Vega <vega@nebusec.ai>
Signed-off-by: Zhiling Zou <zhilinz@nebusec.ai>
Signed-off-by: Pablo Neira Ayuso <pablo@netfilter.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 net/netfilter/xt_IDLETIMER.c |    7 +++++++
 1 file changed, 7 insertions(+)

--- a/net/netfilter/xt_IDLETIMER.c
+++ b/net/netfilter/xt_IDLETIMER.c
@@ -28,6 +28,7 @@
 #include <linux/kobject.h>
 #include <linux/workqueue.h>
 #include <linux/sysfs.h>
+#include <net/net_namespace.h>
 
 struct idletimer_tg {
 	struct list_head entry;
@@ -308,6 +309,9 @@ static int idletimer_tg_checkentry(const
 	struct idletimer_tg_info *info = par->targinfo;
 	int ret;
 
+	if (!net_eq(par->net, &init_net))
+		return -EOPNOTSUPP;
+
 	ret = idletimer_tg_helper(info);
 	if(ret < 0)
 		return -EINVAL;
@@ -341,6 +345,9 @@ static int idletimer_tg_checkentry_v1(co
 	struct idletimer_tg_info_v1 *info = par->targinfo;
 	int ret;
 
+	if (!net_eq(par->net, &init_net))
+		return -EOPNOTSUPP;
+
 	if (info->send_nl_msg)
 		return -EOPNOTSUPP;
 


