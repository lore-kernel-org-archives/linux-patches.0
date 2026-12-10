Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796915191;
	b=r4JhiMKq0/E+7rWUFn63+mPaQqDV1PEcgRR1ENOSrFTUztlLSPNG5rDUSH7PShoKjSZJ
	 eeUeIfcbJxWiwC5/Pr5583wXtfI+bUKm3Dge9cEZQq14J/bFKKeYRNvLi+I+0te0Qs+qv
	 CXajvrIS8weKXcNqugluORg/POGM3KwL3BEi5oE/Av9bvizt2SFIRmR7RHnYNPFWtTR6n
	 jYFStTwRWXhnE/eWnsNen/SE8UEFF50LAd1xuOcxWq9nXwAWJGwB1jhCf79n1hglAo6zl
	 4BT+xJiFpKerFKhKe7wMb5JQBBM3xx2W1raXJIu1Kuv7M7fbAYcaWk+Pq0Vrzil9QaQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796915191;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Zysu4KREdN7AwodViZ5a6dZ9qD41fHqT4f+KNPvgU9E=;
	b=m0g1v/mAxk+w0g5lG4flSsJWtahce+7WtH3DMftu3cTuUSNx0e5W//AxIe7xgX0q9QMY
	 MD/BMcrEXmldBjkgPtwb4MkJjA5IkjQHUCryM7iDB8K0Qb79lj88Ug7ErTRi9ejy8yjUh
	 4O/Taynm63qEGg74UkU8PZGF/9oRN508WIlRkG5JrL5lz/9pG/qFdwjadZUZKen4DGSbp
	 Ymrr8mUkaBiV/lA5JoPjWqs3HHPqMhG6MXJVaLayD6XfVq4pRRNEpvhWGzGNPD53BeWP+
	 P0uoHFpo4FRD7mvCcjBGJBjvCcw5verBVuCUyJsHOhZ1v+wlrNvZunY5BIEQcKgSLQg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=n92u7am7;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2EDF7606A31A;
	Thu, 10 Dec 2026 15:06:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=n92u7am7
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7F0AC1F0092B;
	Thu, 10 Dec 2026 15:06:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796915191;
	bh=Zysu4KREdN7AwodViZ5a6dZ9qD41fHqT4f+KNPvgU9E=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=n92u7am7OV7p/1DHcOgGLQvIgxuc6cmeRWi+/7f9N1Wx/mjYPVM68hrdfPyZjZAk+
	 oK0M1XkSbqx+pFmCX5o96lTSMa2zotG3e+dxlud2aIaxrv17SWv23RNDBFCPN/8jvt
	 Cxm7tJzcV1WyEQxQhWxnPzKNkst6KTZ1TgRAeTic=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Vega <vega@nebusec.ai>,
	Zhiling Zou <zhilinz@nebusec.ai>,
	Pablo Neira Ayuso <pablo@netfilter.org>
Subject: [PATCH 6.12 535/592] netfilter: xt_IDLETIMER: restrict to init_net
Date: Thu, 10 Dec 2026 14:40:06 +0100
Message-ID: <20261210134045.765871757@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134032.263532301@linuxfoundation.org>
References: <20261210134032.263532301@linuxfoundation.org>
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
@@ -310,6 +311,9 @@ static int idletimer_tg_checkentry(const
 
 	pr_debug("checkentry targinfo%s\n", info->label);
 
+	if (!net_eq(par->net, &init_net))
+		return -EOPNOTSUPP;
+
 	ret = idletimer_tg_helper(info);
 	if(ret < 0)
 	{
@@ -352,6 +356,9 @@ static int idletimer_tg_checkentry_v1(co
 
 	pr_debug("checkentry targinfo%s\n", info->label);
 
+	if (!net_eq(par->net, &init_net))
+		return -EOPNOTSUPP;
+
 	if (info->send_nl_msg)
 		return -EOPNOTSUPP;
 


